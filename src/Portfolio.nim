include karax/prelude
import data/models
import data/content
import components/profile
import components/experience
import components/activities
import components/carousel
import dom

proc renderHeader(): VNode =
  result = buildHtml(header(class="header")):
    tdiv(class="header-container"):
      h1(class="logo"): text "My Portfolio"

proc renderFooter(): VNode =
  result = buildHtml(footer(class="footer")):
    p: text "© 2024 My Portfolio"

proc createDOM(): VNode =
  result = buildHtml(tdiv(class="app-container")):
    renderHeader()
    main(class="main-content"):
      renderProfile(profileData)
      renderExperience(experienceData)
      renderActivities(activityData)
    renderFooter()

initCarousels(activityData)
setRenderer createDOM
