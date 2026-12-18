# すでに科目があるときは、何もしない（二重に入れない）
return if Course.exists?

# 科目と、成績の項目（割合の合計は100）
course = Course.create!(
  name: "ソフトウェア開発演習",
  pass_score: 60,
  total_classes: 15,
  absences: 2,
  grade_items_attributes: [
    { name: "課題", percent: 40 },
    { name: "小テスト", percent: 20 },
    { name: "期末試験", percent: 40 }
  ]
)

kadai = course.grade_items.find_by!(name: "課題")
quiz = course.grade_items.find_by!(name: "小テスト")
today = Date.current # 今日の日付から数える（期限切れの赤が、いつでも出る）

# 課題：返却済み・提出済み・期限切れ・これから
kadai.tasks.create!(number: 1, due_on: today - 14, status: "返却済み", max_score: 100, score: 80)
kadai.tasks.create!(number: 2, due_on: today - 3, status: "提出済み")
kadai.tasks.create!(number: 3, due_on: today - 1, status: "未着手")
kadai.tasks.create!(number: 4, due_on: today + 7, status: "進行中")

# 小テスト：返却済み
quiz.tasks.create!(number: 2, due_on: today - 7, status: "返却済み", max_score: 10, score: 7)
