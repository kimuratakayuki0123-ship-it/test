puts "シードデータを作成中..."

Child.destroy_all

children_data = [
  { name: "田中 太郎", name_kana: "タナカ タロウ", birthdate: "2015-04-10", gender: "男", postal_code: "160-0022", address: "東京都新宿区新宿1-1-1", status: "在籍", notes: "活発で友達が多い" },
  { name: "鈴木 花子", name_kana: "スズキ ハナコ", birthdate: "2016-07-22", gender: "女", postal_code: "150-0001", address: "東京都渋谷区神宮前1-2-3", status: "在籍", notes: "絵を描くのが得意" },
  { name: "佐藤 健太", name_kana: "サトウ ケンタ", birthdate: "2014-01-15", gender: "男", postal_code: "130-0001", address: "東京都墨田区吾妻橋1-3-5", status: "在籍", notes: "算数が得意" },
  { name: "山田 さくら", name_kana: "ヤマダ サクラ", birthdate: "2017-03-05", gender: "女", postal_code: "170-0001", address: "東京都豊島区西池袋1-4-2", status: "在籍", notes: "音楽が好き" },
  { name: "中村 大輝", name_kana: "ナカムラ ダイキ", birthdate: "2013-09-30", gender: "男", postal_code: "110-0001", address: "東京都台東区谷中1-5-3", status: "休籍", notes: "スポーツ万能" },
  { name: "小林 美咲", name_kana: "コバヤシ ミサキ", birthdate: "2015-12-18", gender: "女", postal_code: "140-0001", address: "東京都品川区北品川1-6-7", status: "退籍", notes: "" },
]

children = children_data.map { |data| Child.create!(data) }

puts "#{children.count}件の子どもデータを作成しました"

guardians_data = [
  { child: children[0], name: "田中 一郎", name_kana: "タナカ イチロウ", relationship: "父", phone: "090-1111-2222", email: "tanaka@example.com", address: "東京都新宿区新宿1-1-1" },
  { child: children[0], name: "田中 幸子", name_kana: "タナカ サチコ", relationship: "母", phone: "090-2222-3333", email: "tanaka-m@example.com", address: "東京都新宿区新宿1-1-1" },
  { child: children[1], name: "鈴木 次郎", name_kana: "スズキ ジロウ", relationship: "父", phone: "090-3333-4444", email: "suzuki@example.com", address: "東京都渋谷区神宮前1-2-3" },
  { child: children[2], name: "佐藤 三郎", name_kana: "サトウ サブロウ", relationship: "父", phone: "090-4444-5555", email: "sato@example.com", address: "東京都墨田区吾妻橋1-3-5" },
  { child: children[3], name: "山田 四郎", name_kana: "ヤマダ シロウ", relationship: "父", phone: "090-5555-6666", email: "yamada@example.com", address: "東京都豊島区西池袋1-4-2" },
  { child: children[4], name: "中村 五郎", name_kana: "ナカムラ ゴロウ", relationship: "父", phone: "090-6666-7777", email: "nakamura@example.com", address: "東京都台東区谷中1-5-3" },
]

guardians_data.each { |data| Guardian.create!(data) }
puts "#{Guardian.count}件の保護者データを作成しました"

support_records_data = [
  { child: children[0], staff_name: "佐々木 先生", support_date: "2026-04-01", category: "学習支援", content: "算数の宿題サポートを実施。掛け算の九九を練習した。理解度は良好。", result: "九九の2段から5段まで正確に言えるようになった。", next_action: "6段以降の練習を継続する。" },
  { child: children[0], staff_name: "田村 先生", support_date: "2026-04-10", category: "生活支援", content: "朝のルーティン確立のため、起床から登校までの流れを一緒に確認した。", result: "時間を意識して行動できるようになってきた。", next_action: "引き続き声かけを継続する。" },
  { child: children[1], staff_name: "佐々木 先生", support_date: "2026-04-05", category: "心理支援", content: "友人関係のトラブルについてカウンセリングを実施。気持ちを言語化する練習。", result: "自分の気持ちを少しずつ話せるようになってきた。", next_action: "週1回の面談を継続する。" },
  { child: children[2], staff_name: "山口 先生", support_date: "2026-04-08", category: "学習支援", content: "国語の読み書きサポート。漢字の練習を中心に実施。", result: "3年生の漢字50字中40字を正確に書けるようになった。", next_action: "残り10字を重点的に練習する。" },
  { child: children[3], staff_name: "田村 先生", support_date: "2026-04-15", category: "家族支援", content: "保護者との面談を実施。家庭での様子を確認。", result: "家庭でも安定して過ごせていることを確認。", next_action: "来月も面談予定。" },
]

support_records_data.each { |data| SupportRecord.create!(data) }
puts "#{SupportRecord.count}件の支援記録を作成しました"

health_records_data = [
  { child: children[0], record_date: "2026-04-01", height: 122.5, weight: 23.1, temperature: 36.4, condition: "良好", notes: "" },
  { child: children[0], record_date: "2026-04-10", height: 122.5, weight: 23.3, temperature: 36.6, condition: "良好", notes: "" },
  { child: children[1], record_date: "2026-04-01", height: 116.0, weight: 20.5, temperature: 36.8, condition: "普通", notes: "少し疲れ気味" },
  { child: children[1], record_date: "2026-04-08", height: 116.0, weight: 20.4, temperature: 37.1, condition: "要観察", notes: "微熱あり。保護者に連絡済み。" },
  { child: children[2], record_date: "2026-04-05", height: 130.2, weight: 28.0, temperature: 36.3, condition: "良好", notes: "" },
  { child: children[3], record_date: "2026-04-01", height: 108.5, weight: 18.2, temperature: 36.5, condition: "良好", notes: "" },
  { child: children[4], record_date: "2026-03-15", height: 138.0, weight: 32.5, temperature: 36.7, condition: "良好", notes: "元気" },
]

health_records_data.each { |data| HealthRecord.create!(data) }
puts "#{HealthRecord.count}件の健康記録を作成しました"

puts "シードデータの作成が完了しました！"
