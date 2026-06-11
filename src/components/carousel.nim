include karax / prelude
import karax/vstyles
import ../data/models
import std/tables
import std/strutils
import dom

var carouselStates* = initTable[string, int]()
var carouselLengths* = initTable[string, int]()

proc nextSlide*(id: string) =
  let length = carouselLengths.getOrDefault(id, 1)
  if length > 0:
    let curr = carouselStates.getOrDefault(id, 0)
    carouselStates[id] = (curr + 1) mod length
    redraw()

proc prevSlide*(id: string) =
  let length = carouselLengths.getOrDefault(id, 1)
  if length > 0:
    let curr = carouselStates.getOrDefault(id, 0)
    carouselStates[id] = (curr - 1 + length) mod length
    redraw()

proc setSlide*(id: string, index: int) =
  carouselStates[id] = index
  redraw()

var isTimerStarted = false
proc initCarousels*(groups: seq[ActivityGroup]) =
  for g in groups:
    for item in g.items:
      carouselLengths[item.id] = item.media.len
  
  if not isTimerStarted:
    isTimerStarted = true
    discard window.setInterval(proc() =
      for g in groups:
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
    , 5000)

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
