# 発表用のサンプルデータ。データベースを最初に作ったときだけ入る。
# すでに科目があるときは、何もしない（二重に入れない）
return if Course.exists?
  # 科目と、成績の項目（合計100%）
  course = Course.new(name: "ソフトウェア開発演習", pass_score: 60, total_classes: 15, absences: 2)
  course.grade_items.build(name: "課題", percent: 40)
  course.grade_items.build(name: "小テスト", percent: 20)
  course.grade_items.build(name: "期末試験", percent: 40)
  course.save!

  assignment = course.grade_items.find_by(name: "課題")
  quiz = course.grade_items.find_by(name: "小テスト")

  # 課題：返却済み・提出済み・期限切れ（赤く出る）・これから
  assignment.tasks.create!(number: 1, due_on: Date.current - 21, status: "返却済み", max_score: 100, score: 80)
  assignment.tasks.create!(number: 2, due_on: Date.current - 7, status: "提出済み")
  assignment.tasks.create!(number: 3, due_on: Date.current - 1, status: "未着手")
  assignment.tasks.create!(number: 4, due_on: Date.current + 7, status: "未着手")

  # 小テスト
  quiz.tasks.create!(number: 1, due_on: Date.current - 14, status: "返却済み", max_score: 10, score: 7)

  
end
