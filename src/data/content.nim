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

const experienceData* = @[
  Experience(
    period: "2023.04 - 現在",
    role: "学生",
    company: "香川高等専門学校高松キャンパス",
    description: "入学しました。"
  )
]

const activityData* = @[
  ActivityGroup(
    groupType: Club,
    title: "部活動",
    items: @[
      ActivityItem(
        id: "club1",
        title: "部活動1",
        sections: @[
          ContentSection(
            title: "概要",
            body: "部活動1の概要説明。"
          ),
          ContentSection(
            title: "成果",
            body: "部活動1での成果や経験。"
          )
        ],
        media: getMediaFiles("images/club")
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
