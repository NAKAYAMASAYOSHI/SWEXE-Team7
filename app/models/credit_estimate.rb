# 単位の見込みを計算するクラス（DBには保存せず、見るたびに計算する）
#
# 考え方：
#  ・成績の項目の割合（%）を、その項目の課題の数で等分する（1課題あたりの配点）
#  ・返却済みの課題は「配点 × 得点 ÷ 満点」が取れた点
#  ・まだ返却されていない課題は、これから取れる分（配点いっぱい）
class CreditEstimate
  def initialize(course)
    @course = course
  end

  # 今までに取れた点
  def earned
    items.sum { |item| item_earned(item) }
  end

  # 残りを全部満点で取ったときの、最大の点
  def max_possible
    earned + items.sum { |item| item_remaining(item) }
  end

  # 合格点まで、あと何点か（もう超えていたら0）
  def needed
    [@course.pass_score - earned, 0].max
  end

  # 合格できる可能性があるか
  def possible?
    max_possible >= @course.pass_score
  end

  private

  # 科目の成績の項目と、その課題をまとめて取り出す
  def items
    @items ||= @course.grade_items.includes(:tasks).to_a
  end

  # 1課題あたりの配点（項目の割合を、課題の数で等分する）
  def weight(item)
    item.percent.to_f / item.tasks.size
  end

  # この項目で、今までに取れた点
  def item_earned(item)
    item.tasks.sum { |task| returned?(task) ? weight(item) * task.score / task.max_score : 0 }
  end

  # この項目で、これから取れる最大の点（課題がまだ1つもなければ、項目の割合ぜんぶ）
  def item_remaining(item)
    return item.percent.to_f if item.tasks.empty?

    item.tasks.sum { |task| returned?(task) ? 0 : weight(item) }
  end

  # 返却済みで、得点と満点が入っている課題か
  def returned?(task)
    task.status == "返却済み" && task.score && task.max_score
  end
end
