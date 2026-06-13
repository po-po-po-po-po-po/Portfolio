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
    LinkItem(title: "GitHub", url: "https://github.com/")
  ],
  hobbies: @["趣味A", "趣味B"],
  description: "ここに自己紹介文"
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
            body: """月面探査機SLIMやはやぶさ2をイメージした競技です。宇宙に見立てた進入禁止エリアを飛び越えて複数のエリア間を移動する必要があります。
                    そして目標位置にピンポイントに着地しオブジェクトを回収して持ち帰る競技でした。"""
          ),
          ContentSection(
            title: "工夫した点",
            body: """ロボットを飛ばす必要があったので、小型・軽量化に力を入れました。汎用的な基板ではなく、Fusion360とCNC加工機を使用して専用の切削基板を作成することで回路の小型化を実現しました。
                    バッテリーも小型軽量なものを選定し着地の衝撃に耐えるようケースを工夫しました。"""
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
            body: """操縦者が直感的に操作できるように、動作をパターン化して半自動的に行うようにしてシンプルな操縦で完結するようにしました。
                    また、本番では使用しませんでしたが、自動移動の機能も開発していました。"""
          ),
          ContentSection(
            title: "自動移動",
            body: "ポテンシャル法を用いた経路生成と、動的Lookaheadを用いたPurePursuitの経路追従を実装しました。GUIアプリの作成にはOpenSiv3Dを使用しました。"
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
            body: """一つの機構で複数種類の段ボールに対応する必要がありました。操縦者が段ボールの種類によって操作を変える必要がないように、トルクセンサとエンコーダを用いて半自動的に段ボールの種類を識別して自動てきにパターンを選択し動作するようにしました。
                    重量のある段ボールや人を運ぶ必要があり、またロボット自身が高重心でもありました。足回りの加速度を適切に制限してモータへの負荷を軽減しつつ、操縦体験を損なわないように工夫しました。"""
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
            title: "概要",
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
        id: "personal1",
        title: "個人製作1",
        sections: @[
          ContentSection(
            title: "概要",
            body: "個人製作1の概要説明。"
          ),
          ContentSection(
            title: "成果",
            body: "個人製作1での成果や経験。"
          )
        ],
        media: getMediaFiles("images/personal")
      )
    ]
  )
]
