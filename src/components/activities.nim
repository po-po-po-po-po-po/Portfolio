include karax / prelude
import ../data/models
import carousel

proc renderActivities*(activityGroups: seq[ActivityGroup]): VNode =
  result = buildHtml(section(class="section activities-section")):
    h2(class="section-title"): text "Activities"
    tdiv(class="activities-container"):
      for group in activityGroups:
        tdiv(class="activity-group"):
          h3(class="group-title"): text group.title
          tdiv(class="activity-list"):
            for item in group.items:
              tdiv(class="activity-item card"):
                tdiv(class="activity-media"):
                  renderCarousel(item)
                tdiv(class="activity-content"):
                  h4(class="item-title"): text item.title
                  tdiv(class="item-sections"):
                    for sec in item.sections:
                      tdiv(class="item-section"):
                        h5(class="item-section-title"): text sec.title
                        p(class="item-section-body"): text sec.body
