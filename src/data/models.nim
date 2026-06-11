type
  LinkItem* = object
    title*: string
    url*: string

  Profile* = object
    name*: string
    affiliation*: string
    links*: seq[LinkItem]
    hobbies*: seq[string]
    description*: string

  Experience* = object
    period*: string
    role*: string
    company*: string
    description*: string

  ActivityType* = enum
    Club, Personal

  MediaItem* = object
    url*: string
    alt*: string

  ContentSection* = object
    title*: string
    body*: string

  ActivityItem* = object
    id*: string
    title*: string
    sections*: seq[ContentSection]
    media*: seq[MediaItem]

  ActivityGroup* = object
    groupType*: ActivityType
    title*: string
    items*: seq[ActivityItem]
