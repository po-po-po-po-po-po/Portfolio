include karax / prelude
import karax/vstyles
import ../data/models
import std/tables
import std/strutils
import dom

var carouselStates* = initTable[string, int]()
var carouselLengths* = initTable[string, int]()
var currentGroups*: seq[ActivityGroup] = @[]
var timerId: Interval
var isTimerStarted = false

proc tickCarousel() =
  for g in currentGroups:
    for item in g.items:
      let id = item.id
      let length = item.media.len
      if length > 1:
        let curr = carouselStates.getOrDefault(id, 0)
        let m = item.media[curr]
        let isVideo = m.url.endsWith(".mp4") or m.url.endsWith(".webm")
        if not isVideo:
          carouselStates[id] = (curr + 1) mod length
  redraw()

proc resetTimer() =
  if isTimerStarted:
    window.clearInterval(timerId)
  timerId = window.setInterval(tickCarousel, 5000)
  isTimerStarted = true

proc nextSlide*(id: string) =
  let length = carouselLengths.getOrDefault(id, 1)
  if length > 0:
    let curr = carouselStates.getOrDefault(id, 0)
    carouselStates[id] = (curr + 1) mod length
    resetTimer()
    redraw()

proc prevSlide*(id: string) =
  let length = carouselLengths.getOrDefault(id, 1)
  if length > 0:
    let curr = carouselStates.getOrDefault(id, 0)
    carouselStates[id] = (curr - 1 + length) mod length
    resetTimer()
    redraw()

proc setSlide*(id: string, index: int) =
  carouselStates[id] = index
  resetTimer()
  redraw()

proc initCarousels*(groups: seq[ActivityGroup]) =
  currentGroups = groups
  for g in groups:
    for item in g.items:
      carouselLengths[item.id] = item.media.len
  
  if not isTimerStarted:
    resetTimer()

proc renderCarousel*(item: ActivityItem): VNode =
  let id = item.id
  let media = item.media
  let current = carouselStates.getOrDefault(id, 0)
  
  result = buildHtml(tdiv(class="carousel")):
    tdiv(class="carousel-viewport"):
      tdiv(class="carousel-track", style=style((StyleAttr.transform, cstring("translateX(-" & $(current * 100) & "%)")))):
        for m in media:
          tdiv(class="carousel-slide"):
            if m.url.endsWith(".mp4") or m.url.endsWith(".webm"):
              video(src=m.url, autoplay="true", loop="true", muted="true", playsinline="true", controls="true", class="carousel-image")
            else:
              img(src=m.url, alt=m.alt, class="carousel-image")
            
    if media.len > 1:
      button(class="carousel-btn prev-btn", onclick=proc(ev: Event, n: VNode) = prevSlide(id)):
        text "‹"
      button(class="carousel-btn next-btn", onclick=proc(ev: Event, n: VNode) = nextSlide(id)):
        text "›"
      tdiv(class="carousel-indicators"):
        for i in 0 ..< media.len:
          let activeClass = if i == current: " indicator-active" else: ""
          let idx = i
          button(class="carousel-indicator" & activeClass, onclick=proc(ev: Event, n: VNode) = setSlide(id, idx))
