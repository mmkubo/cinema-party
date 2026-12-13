# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end


# 旧テストデータの整理
Movie.find_by(title: "テスト映画")&.destroy!

User.where(
  email_address: [
    "cinema-user-a@example.com",
    "cinema-user-b@example.com",
    "cinema-inactive@example.com"
  ]
).find_each(&:destroy!)


# Movies
movies = [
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
  },
  {
    title: "上海交響楽団",
    director: "リン・ジャオシュン",
    release_date: Date.new(1999, 6, 20),
    plot_summary: "上海を拠点とする二つのマフィア組織。警察の捜査から逃れるため、楽団員に扮して海外公演に参加することになった男たち。慣れない楽器の練習に悪戦苦闘する中、よりによって演奏会当日に抗争が勃発する。"
  },
  {
    title: "羆たちの喧騒",
    director: "ダリオ・ウェルクレイン",
    release_date: Date.new(1992, 10, 17),
    plot_summary: "北の小さな町でレストランを営む女性のもとに、毎晩決まった時間に無口な男が食事にやって来る。町では相次ぐ羆の目撃情報に住民たちが大騒ぎ。そんな騒がしい日常の中で、不器用な二人の距離は少しずつ縮まっていく。"
  },
  {
    title: "ホワイト・クロウの地図",
    director: "ダリオ・ウェルクレイン",
    release_date: Date.new(2005, 8, 1),
    plot_summary: "夏休み、祖父の家で古い地図を見つけた少年は、白いカラスを見た者は大切なものを見つけられるという町の言い伝えを知る。ある日、空から舞い落ちてきた一枚の白い羽根をきっかけに、少年の小さな冒険が始まる。"
  },
  {
    title: "サイドシート",
    director: "ミレイア・ベルコット",
    release_date: Date.new(2026, 7, 17),
    plot_summary: "母親の再婚をきっかけに、祖母の暮らす島で夏休みを過ごすことになった年の離れた兄弟。普段はほとんど会話を交わさない二人だったが、数時間の船旅を通して、それぞれが抱えていた家族への思いを少しずつ打ち明けていく。"
  },
  {
    title: "ミッションX：引退後",
    director: "リン・ジャオシュン",
    release_date: Date.new(1965, 5, 1),
    plot_summary: "かつて数々の極秘任務を成功させてきた元エージェント。引退後は穏やかな老後を送るはずだったが、妻から突然離婚を切り出される。長年培った特殊技能を駆使して、夫婦関係の修復という人生最大の難題に挑む。"
  },
  {
    title: "バグズヘル",
    director: "テオル・ブランヴェック",
    release_date: Date.new(2012, 4, 1),
    plot_summary: "郊外の大型ショッピングモールで、突如として大量の昆虫が発生する。建物に取り残された客と従業員たちは、協力して脱出を試みる。人々の運命を託されたのは、害虫駆除会社で働く冴えない男。しかも彼は大の虫嫌いだった。"
  },
  {
    title: "N.Y. パブリック",
    director: "クリスヴァン・モルデック",
    release_date: Date.new(1977, 10, 1),
    plot_summary: "ニューヨークの公共図書館で働く司書が、返却された本の間から政府の機密文書を発見する。翌日、文書を探す男たちが図書館に現れる。巨大な書庫を舞台に、平凡な市民を巻き込んだ緊迫の情報戦が繰り広げられる。"
  }
]

movies.each do |movie|
  Movie.find_or_create_by!(title: movie[:title]) do |record|
    record.director = movie[:director]
    record.release_date = movie[:release_date]
    record.plot_summary = movie[:plot_summary]
  end
end



# Users
seed_password = ENV.fetch("SEED_USER_PASSWORD")

user_data = {
  sato: {
    name: "佐藤テスト",
    email_address: "seed-sato@example.com",
    avatar: "avatar_1.png"
  },
  yamada: {
    name: "山田テスト",
    email_address: "seed-yamada@example.com",
    avatar: "avatar_2.png"
  },
  tanaka: {
    name: "田中テスト",
    email_address: "seed-tanaka@example.com",
    avatar: "avatar_3.png"
  },
  memo: {
    name: "movie_memo",
    email_address: "seed-movie-memo@example.com",
    avatar: "avatar_4.png"
  },
  weekend: {
    name: "週末シネマ",
    email_address: "seed-weekend@example.com",
    avatar: "avatar_1.png"
  },
  coffee: {
    name: "film_and_coffee",
    email_address: "seed-film-coffee@example.com",
    avatar: "avatar_2.png"
  },
  midnight: {
    name: "夜更かし映画部",
    email_address: "seed-midnight@example.com",
    avatar: "avatar_3.png"
  },
  kino: {
    name: "kino_note",
    email_address: "seed-kino@example.com",
    avatar: "avatar_4.png"
  }
}

users = {}

user_data.each do |key, data|
  user = User.find_or_initialize_by(email_address: data[:email_address])

  user.assign_attributes(
    name: data[:name],
    avatar: data[:avatar],
    password: seed_password,
    password_confirmation: seed_password,
    is_active: true
  )

  user.save!
  users[key] = user
end



# 投稿日時をバラバラの日にする
seed_with_time = lambda do |model, find_by:, attrs:, created_at:|
  record = model.find_or_initialize_by(find_by)
  record.assign_attributes(attrs)
  record.save!
  record.update_columns(
    created_at: created_at,
    updated_at: created_at
  )
  record
end

movie = ->(title) { Movie.find_by!(title: title) }



# Shouts
shouts = {}

shouts[:side_1] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:memo],
    movie: movie.call("サイドシート"),
    body: "船のシーン、ずっと見ていたかった。"
  },
  attrs: {},
  created_at: 2.hours.ago
)

shouts[:side_2] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:coffee],
    movie: movie.call("サイドシート"),
    body: "兄弟の距離感がすごく好き。"
  },
  attrs: {},
  created_at: 6.hours.ago
)

shouts[:shanghai_1] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:weekend],
    movie: movie.call("上海交響楽団"),
    body: "真面目に楽器練習してるのに全員マフィアなの最高。"
  },
  attrs: {},
  created_at: 1.day.ago
)

shouts[:shanghai_2] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:tanaka],
    movie: movie.call("上海交響楽団"),
    body: "後半の勢いがすごい。もう一回観たい。"
  },
  attrs: {},
  created_at: 2.days.ago
)

shouts[:bear_1] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:midnight],
    movie: movie.call("白熊だけが知っている"),
    body: "シロクマの目線だけで怖くなる。"
  },
  attrs: {},
  created_at: 3.days.ago
)

shouts[:bear_2] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:yamada],
    movie: movie.call("白熊だけが知っている"),
    body: "静かな映画なのにずっと緊張してた。"
  },
  attrs: {},
  created_at: 5.days.ago
)

shouts[:bug_1] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:kino],
    movie: movie.call("バグズヘル"),
    body: "虫嫌いの主人公に全部任せるな笑"
  },
  attrs: {},
  created_at: 1.day.ago + 3.hours
)

shouts[:bug_2] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:sato],
    movie: movie.call("バグズヘル"),
    body: "絶対映画館で観たくないのに映画館で観たい。"
  },
  attrs: {},
  created_at: 4.days.ago
)

shouts[:andalusia_1] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:coffee],
    movie: movie.call("アンダルシアの蟻"),
    body: "観終わったあとタイトルの意味をずっと考えてる。"
  },
  attrs: {},
  created_at: 2.days.ago + 2.hours
)

shouts[:andalusia_old] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:weekend],
    movie: movie.call("アンダルシアの蟻"),
    body: "こういう映画をたまに無性に観たくなる。"
  },
  attrs: {},
  created_at: 9.days.ago
)

shouts[:mission_1] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:memo],
    movie: movie.call("ミッションX：引退後"),
    body: "世界は救えても夫婦関係は救えない。"
  },
  attrs: {},
  created_at: 12.hours.ago
)

shouts[:mission_2] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:tanaka],
    movie: movie.call("ミッションX：引退後"),
    body: "アクション映画だと思って観たら夫婦映画だった。"
  },
  attrs: {},
  created_at: 6.days.ago
)

shouts[:ny_1] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:midnight],
    movie: movie.call("N.Y. パブリック"),
    body: "図書館という舞台だけでこんなに緊張できるのすごい。"
  },
  attrs: {},
  created_at: 3.days.ago + 4.hours
)

shouts[:ny_2] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:yamada],
    movie: movie.call("N.Y. パブリック"),
    body: "書庫を走るシーンが好きすぎる。"
  },
  attrs: {},
  created_at: 5.days.ago + 3.hours
)

shouts[:crow_1] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:kino],
    movie: movie.call("ホワイト・クロウの地図"),
    body: "夏休みに観たかった映画。"
  },
  attrs: {},
  created_at: 20.hours.ago
)

shouts[:crow_2] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:sato],
    movie: movie.call("ホワイト・クロウの地図"),
    body: "白い羽根のシーン、きれいだった。"
  },
  attrs: {},
  created_at: 7.days.ago + 1.hour
)

shouts[:higuma_1] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:weekend],
    movie: movie.call("羆たちの喧騒"),
    body: "羆より二人の会話の方が気になる映画。"
  },
  attrs: {},
  created_at: 8.hours.ago
)

shouts[:higuma_2] = seed_with_time.call(
  Shout,
  find_by: {
    user: users[:coffee],
    movie: movie.call("羆たちの喧騒"),
    body: "レストランの空気感がとてもよかった。"
  },
  attrs: {},
  created_at: 4.days.ago + 2.hours
)



# Notes
notes = {}

notes[:side] = seed_with_time.call(
  Note,
  find_by: {
    user: users[:sato],
    movie: movie.call("サイドシート"),
    title: "二人でいるのに遠い"
  },
  attrs: {
    body: "大きな出来事が起こるわけではないのに、船の中で少しずつ兄弟の距離が変わっていくところが印象に残った。静かな時間をちゃんと描いている映画だった。"
  },
  created_at: 1.day.ago
)

notes[:bear] = seed_with_time.call(
  Note,
  find_by: {
    user: users[:memo],
    movie: movie.call("白熊だけが知っている"),
    title: "視線が怖い"
  },
  attrs: {
    body: "事件そのものより、何も話さないシロクマを人間たちがどう解釈するかが面白かった。観る側まで勝手に意味を探してしまう。"
  },
  created_at: 3.days.ago
)

notes[:andalusia] = seed_with_time.call(
  Note,
  find_by: {
    user: users[:kino],
    movie: movie.call("アンダルシアの蟻"),
    title: "蟻を描き続けた理由"
  },
  attrs: {
    body: "画家の人生を追っているうちに、作品を見る目が少しずつ変わっていく構成がよかった。最後にもう一度最初の絵を見たくなる。"
  },
  created_at: 5.days.ago
)

notes[:mission] = seed_with_time.call(
  Note,
  find_by: {
    user: users[:weekend],
    movie: movie.call("ミッションX：引退後"),
    title: "最大のミッション"
  },
  attrs: {
    body: "派手な能力を持つ主人公が、いちばん身近な相手との会話には苦戦する。その落差が最後まで効いていた。"
  },
  created_at: 2.days.ago
)

notes[:ny] = seed_with_time.call(
  Note,
  find_by: {
    user: users[:midnight],
    movie: movie.call("N.Y. パブリック"),
    title: "図書館サスペンス"
  },
  attrs: {
    body: "巨大な書庫という場所をここまで活かしたサスペンスは珍しい。静かな空間だからこそ、小さな物音まで怖く感じた。"
  },
  created_at: 6.days.ago
)

notes[:bug] = seed_with_time.call(
  Note,
  find_by: {
    user: users[:yamada],
    movie: movie.call("バグズヘル"),
    title: "虫嫌いにはつらい"
  },
  attrs: {
    body: "かなり苦手な映像も多かったけれど、主人公がいちばん虫を怖がっているおかげで妙に応援したくなった。"
  },
  created_at: 4.days.ago
)


# Note Comments
seed_with_time.call(
  NoteComment,
  find_by: {
    note: notes[:side],
    user: users[:coffee],
    body: "わかります。船の時間がすごくよかったです。"
  },
  attrs: {},
  created_at: 12.hours.ago
)

seed_with_time.call(
  NoteComment,
  find_by: {
    note: notes[:bear],
    user: users[:tanaka],
    body: "何も言わないからこそ怖かったですよね。"
  },
  attrs: {},
  created_at: 2.days.ago
)

seed_with_time.call(
  NoteComment,
  find_by: {
    note: notes[:ny],
    user: users[:memo],
    body: "書庫の使い方、本当に良かったです。"
  },
  attrs: {},
  created_at: 3.days.ago
)


# Follow
follow_pairs = [
  [:sato, :memo],
  [:sato, :weekend],
  [:sato, :coffee],
  [:yamada, :memo],
  [:yamada, :midnight],
  [:tanaka, :weekend],
  [:memo, :coffee],
  [:coffee, :kino],
  [:weekend, :midnight],
  [:kino, :sato]
]

follow_pairs.each do |follower_key, followed_key|
  Relationship.find_or_create_by!(
    follower: users[follower_key],
    followed: users[followed_key]
  )
end



# Shout Likes
like_data = {
  side_1: [:sato, :yamada, :tanaka, :weekend, :kino],
  shanghai_1: [:sato, :memo, :coffee, :midnight],
  bear_1: [:sato, :tanaka, :memo],
  mission_1: [:yamada, :coffee, :kino],
  bug_1: [:sato, :yamada],
  ny_1: [:memo, :weekend],
  higuma_1: [:sato],
  andalusia_old: [:sato, :yamada, :tanaka, :memo, :coffee, :kino]
}

like_data.each do |shout_key, user_keys|
  user_keys.each do |user_key|
    ShoutLike.find_or_create_by!(
      user: users[user_key],
      shout: shouts[shout_key]
    )
  end
end


# Watch Plans
users.values.each do |user|
  user.watch_plans.destroy_all
end

watch_plan_data = [
  # TODAY
  [:sato, "上海交響楽団", Date.current],
  [:yamada, "上海交響楽団", Date.current],
  [:tanaka, "上海交響楽団", Date.current],
  [:memo, "上海交響楽団", Date.current],

  [:weekend, "サイドシート", Date.current],
  [:coffee, "サイドシート", Date.current],

  [:kino, "バグズヘル", Date.current],

  # UPCOMING
  [:sato, "白熊だけが知っている", Date.tomorrow],
  [:yamada, "白熊だけが知っている", Date.tomorrow],
  [:tanaka, "白熊だけが知っている", Date.current + 2.days],
  [:memo, "白熊だけが知っている", Date.current + 3.days],
  [:coffee, "白熊だけが知っている", Date.current + 4.days],

  [:weekend, "アンダルシアの蟻", Date.current + 2.days],
  [:midnight, "アンダルシアの蟻", Date.current + 3.days],
  [:kino, "アンダルシアの蟻", Date.current + 5.days],

  [:sato, "ミッションX：引退後", Date.current + 6.days],
  [:yamada, "ミッションX：引退後", Date.current + 7.days],

  [:tanaka, "N.Y. パブリック", Date.current + 4.days],
  [:memo, "ホワイト・クロウの地図", Date.current + 5.days]
]

watch_plan_data.each do |user_key, movie_title, watch_date|
  WatchPlan.find_or_create_by!(
    user: users[user_key],
    movie: movie.call(movie_title),
    watch_date: watch_date
  )
end


# Q&A
questions = {}

questions[:title_search] = seed_with_time.call(
  Question,
  find_by: {
    user: users[:sato],
    title: "昔テレビで観た映画を探しています"
  },
  attrs: {
    body: "少年が古い地図を持って森を歩く映画だったと思います。白い鳥が出てきた記憶があります。",
    urgent: true,
    resolved: false,
    question_type: "title_search"
  },
  created_at: 3.hours.ago
)

questions[:recommendation] = seed_with_time.call(
  Question,
  find_by: {
    user: users[:coffee],
    title: "静かなサスペンス映画のおすすめ"
  },
  attrs: {
    body: "派手なアクションより、会話や空気感で緊張する映画を探しています。",
    urgent: false,
    resolved: false,
    question_type: "recommendation"
  },
  created_at: 1.day.ago
)

questions[:comedy] = seed_with_time.call(
  Question,
  find_by: {
    user: users[:yamada],
    title: "少し変わったコメディが観たい"
  },
  attrs: {
    body: "設定は変だけど最後はちょっと温かい気持ちになる作品があれば教えてください。",
    urgent: false,
    resolved: false,
    question_type: "recommendation"
  },
  created_at: 3.days.ago
)

questions[:resolved] = seed_with_time.call(
  Question,
  find_by: {
    user: users[:kino],
    title: "図書館が舞台の映画を探しています"
  },
  attrs: {
    body: "海外映画で、図書館の書庫を逃げ回る場面があった作品名を思い出せません。",
    urgent: false,
    resolved: true,
    question_type: "title_search"
  },
  created_at: 6.days.ago
)


# Answers
seed_with_time.call(
  Answer,
  find_by: {
    question: questions[:title_search],
    user: users[:memo],
    body: "『ホワイト・クロウの地図』ではないでしょうか？白い羽根が重要なモチーフです。"
  },
  attrs: {},
  created_at: 2.hours.ago
)

seed_with_time.call(
  Answer,
  find_by: {
    question: questions[:recommendation],
    user: users[:midnight],
    body: "『白熊だけが知っている』はかなり近いと思います。静かなのにずっと緊張感があります。"
  },
  attrs: {},
  created_at: 18.hours.ago
)

seed_with_time.call(
  Answer,
  find_by: {
    question: questions[:comedy],
    user: users[:weekend],
    body: "『ミッションX：引退後』がおすすめです。設定は派手ですが、かなり夫婦コメディ寄りです。"
  },
  attrs: {},
  created_at: 2.days.ago
)

seed_with_time.call(
  Answer,
  find_by: {
    question: questions[:resolved],
    user: users[:tanaka],
    body: "『N.Y. パブリック』だと思います。図書館の巨大な書庫が舞台になっています。"
  },
  attrs: {},
  created_at: 5.days.ago
)


# Admin
admin = Admin.find_or_initialize_by(email_address: "admin@example.com")
admin.password = ENV.fetch("ADMIN_PASSWORD")
admin.save!

puts "Seed completed."
puts "Movies: #{Movie.count}"
puts "Users: #{User.count}"
puts "Shouts: #{Shout.count}"
puts "Notes: #{Note.count}"
puts "Questions: #{Question.count}"
