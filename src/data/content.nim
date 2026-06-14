import models
import std/[os, macros, strutils]

macro getMediaFiles*(dir: static string): untyped =
  var files: seq[string] = @[]
  try:
    for file in walkDirRec(dir):
      files.add(file)
  except:
    discard
  
  let bracket = newNimNode(nnkBracket)
  for f in files:
    let item = nnkObjConstr.newTree(
      newIdentNode("MediaItem"),
      nnkExprColonExpr.newTree(newIdentNode("url"), newLit(f.replace("\\", "/"))),
      nnkExprColonExpr.newTree(newIdentNode("alt"), newLit("Media"))
    )
    bracket.add(item)
  
  result = nnkPrefix.newTree(newIdentNode("@"), bracket)

const profileData* = Profile(
  name: "髙畑利玖",
  affiliation: "香川高等専門学校高松キャンパス電気情報工学科",
  links: @[
    LinkItem(title: "GitHub", url: "https://github.com/po-po-po-po-po-po")
  ],
  hobbies: @["音楽鑑賞", "読書"],
  description: """高専ロボコンを中心に、ロボット製作やソフトウェア開発に取り組んできました。
                  この活動を通じて、実践的な電子回路の制作、組み込みソフトウェア開発を経験しました。現在はROS2を用いたより高レイヤで汎用的なロボット制御や、制御理論の勉強に取り組んでいます。
                  おもに組み込みソフトウェアの開発に関心があります。ソフトウェアを通じて、実際に物理的なものに干渉できるということに魅力を感じています。"""
)


const activityData* = @[
  ActivityGroup(
    groupType: Club,
    title: "部活動",
    items: @[
      ActivityItem(
        id: "kosen_robocon_2024",
        title: "高専ロボコン2024 / ロボたちの帰還",
        sections: @[
          ContentSection(
            title: "競技内容",
            body: """月面探査機SLIMやはやぶさ2をイメージした競技でした。宇宙に見立てた進入禁止エリアを飛び越えて複数のエリア間を移動する必要がありました。
                    そして目標位置にピンポイントに着地しオブジェクトを回収して持ち帰る競技でした。"""
          ),
          ContentSection(
            title: "工夫した点",
            body: """ロボットを飛ばす必要があったので、小型・軽量化に力を入れました。汎用的な基板ではなく、Fusion360とCNC加工機を使用して専用の切削基板を作成することで回路の小型化を実現しました。
                    バッテリーも小型軽量なものを選定し、着地の衝撃に耐えるようケースを工夫しました。"""
          ),
          ContentSection(
            title: "成果",
            body: "四国地区大会で優勝、全国大会2回戦進出を果たしました。"
          )
        ],
        media: getMediaFiles("images/kosen_robocon_2024")
      ),
      ActivityItem(
        id: "haru_robocon_2025",
        title: "関西春ロボコン2025 / 竜宮物語",
        sections: @[
          ContentSection(
            title: "競技内容",
            body: "かごに得点オブジェクトを入れて玉手箱を完成させる速度を競いました。妨害用のボールを投げることもでき、戦略性も求められる競技でした。"
          ),
          ContentSection(
            title: "工夫した点",
            body: """操縦者が直感的に操作できるように、動作をパターン化して半自動化し、シンプルな操縦で完結するようにしました。
                    また、本番では使用しませんでしたが、自動移動の機能も開発していました。"""
          ),
          ContentSection(
            title: "自動移動",
            body: "Hybrid A*法とポテンシャル法を組み合わせた経路生成と、動的Lookaheadを用いたPure Pursuitの経路追従を実装しました。GUIアプリの作成にはOpenSiv3Dを使用しました。"
          ),
          ContentSection(
            title: "成果",
            body: "主に関西地区の高専・大学を含む全28チームの中で優勝を果たしました。"
          )
        ],
        media: getMediaFiles("images/haru_robocon_2025")
      ),
      ActivityItem(
        id: "kosen_robocon_2025",
        title: "高専ロボコン2025 / Great High Gate",
        sections: @[
          ContentSection(
            title: "競技内容",
            body: "10個以上の段ボールを積み上げて高さ2.8mや3.2mの巨大な門を作成し、ロボットが台車に人を乗せて門をくぐる競技でした。"
          ),
          ContentSection(
            title: "工夫した点",
            body: """一つの機構で複数種類の段ボールに対応する必要がありました。操縦者が段ボールの種類によって操作を変える必要がないように、モータートルクとエンコーダを用いて半自動的に段ボールの種類を識別してパターンを選択して動作するようにしました。
                    重量のある段ボールや人を運ぶ必要があり、ロボット自身が高重心でした。足回りの加速度を適切に制限してモータへの負荷を軽減しつつ、転倒のリスクを減らすようにしました。そのうえで操縦体験も損なわないようにしました。"""
          ),
          ContentSection(
            title: "成果",
            body: "四国地区大会で優勝、全国大会進出を果たしました。"
          )
        ],
        media: getMediaFiles("images/kosen_robocon_2025")
      ),
      ActivityItem(
        id: "kosen_robocon_2026",
        title: "高専ロボコン2026 / 高専杯 雑巾投擲選手権",
        sections: @[
          ContentSection(
            title: "競技内容",
            body: "不安定な形状である雑巾を目標位置に投げることで得点を獲得します。相手ロボットに搭載されたバケツに雑巾を投げ入れることもでき、戦略性も求められる競技です。"
          ),
          ContentSection(
            title: "",
            body: "10月中旬の四国地区大会に向けて現在開発中です。"
          )
        ],
        media: getMediaFiles("images/kosen_robocon_2026")
      )
    ]
  ),
  ActivityGroup(
    groupType: Personal,
    title: "個人製作",
    items: @[
      ActivityItem(
        id: "CopyPreview",
        title: "CopyPreview",
        sections: @[
          ContentSection(
            title: "概要",
            body: "コピー動作の際にクリップボードの内容をプレビュー表示するWindows用のソフトウェアです。C++/Win32 APIを用いて開発し、軽量で高速な動作を実現しています。"
          ),
          ContentSection(
            title: "工夫した点",
            body: """生のWin32 APIを使用しているため、GDIオブジェクトやクリップボードのロック解除漏れなどリークが発生しやすい箇所に注意しました。RAIIパターンを適用してリソース管理を行い、安全かつ簡潔なメモリ管理を行っています。
                    また、DPIスケーリングに対応し、高解像度ディスプレイでも適切に表示されるように工夫しました。"""
          )
        ],
        media: getMediaFiles("images/CopyPreview")
      ),
      ActivityItem(
        id: "SerialMonitor",
        title: "SerialMonitor",
        sections: @[
          ContentSection(
            title: "概要",
            body: "シリアル通信の内容をモニタリングするためのソフトウェアです。シリアル送受信、リアルタイムのグラフ描画、ログ保存などの機能を備えています。.NET8 / C#12 / WinUI3を用いて開発しました。"
          ),
          ContentSection(
            title: "工夫した点",
            body: """依存性の注入を用いて、シリアル通信の処理とUIのロジックを分離することでコードの見通しを向上させ、開発の効率を上げました。単一の信頼できる情報源による、シンプルで予測が容易な状態管理を実現しています。
                    スレッドの分離を用いて、受信ループ・グラフ描画・UIスレッドを分けることで、シリアル通信の処理がUIの応答性に影響を与えないように工夫しました。"""
          )
        ],
        media: getMediaFiles("images/SerialMonitor")
      )
    ]
  )
]
