# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

movies = [
  {
    title: "テスト映画",
    plot_summary: "映画詳細画面の表示確認用データです。",
    release_date: Date.new(2026, 1, 1),
    director: "テスト監督"
  },
  {
    title: "白熊だけが知っている",
    release_date: Date.new(2011, 11, 20),
    director: "キム・ヘジン",
    plot_summary: "動物園で相次ぐ連続不審死。その事件の唯一の目撃者は、静かに檻の中で暮らす一頭のシロクマだった。人間の深層心理と隠された真相に静かに迫っていく心理サスペンス。"
  },
  {
    title: "アンダルシアの蟻",
    release_date: Date.new(1982, 4, 1),
    director: "クリストファー・スコット",
    plot_summary: "その画家は生涯蟻だけを描き続けた。なぜ蟻なのか、いつから蟻を描き始めたのか、そこにあったのはあまりにも切なく、そして悲しい理由があった。"
  }
]

movies.each do |movie|
  Movie.find_or_create_by!(title: movie[:title]) do |m|
    m.release_date = movie[:release_date]
    m.director = movie[:director]
    m.plot_summary = movie[:plot_summary]
  end
end

# テスト用ユーザー
seed_password = ENV.fetch("SEED_USER_PASSWORD")

user_a = User.find_or_create_by!(email_address: "cinema-user-a@example.com") do |user|
  user.name = "Cinema User A"
  user.password = seed_password
  user.password_confirmation = seed_password
  user.is_active = true
end

user_b = User.find_or_create_by!(email_address: "cinema-user-b@example.com") do |user|
  user.name = "Cinema User B"
  user.password = seed_password
  user.password_confirmation = seed_password
  user.is_active = true
end

inactive_user = User.find_or_create_by!(email_address: "cinema-inactive@example.com") do |user|
  user.name = "Inactive User"
  user.password = seed_password
  user.password_confirmation = seed_password
  user.is_active = false
end


# 投稿テストで使用する映画
test_movie = Movie.find_by!(title: "テスト映画")


# Note
Note.find_or_create_by!(
  user: user_a,
  movie: test_movie,
  title: "静かな余韻が残る映画"
) do |note|
  note.body = "観終わったあとも、しばらく考え続けたくなる作品でした。"
end

Note.find_or_create_by!(
  user: user_b,
  movie: test_movie,
  title: "もう一度観たい"
) do |note|
  note.body = "細かい部分まで見直したくなる映画でした。"
end


# Shout
Shout.find_or_create_by!(
  user: user_a,
  movie: test_movie,
  body: "ラストが忘れられない。"
)

Shout.find_or_create_by!(
  user: user_a,
  movie: test_movie,
  body: "静かなのにずっと緊張感がある。"
)

Shout.find_or_create_by!(
  user: user_b,
  movie: test_movie,
  body: "これはもう一回観たい。"
)

# 管理者テストデータ
admin = Admin.find_or_initialize_by(email_address: "admin@example.com")
admin.password = ENV.fetch("ADMIN_PASSWORD")
admin.save!
