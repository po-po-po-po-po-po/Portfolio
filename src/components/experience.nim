include karax / prelude
import ../data/models

proc renderExperience*(experiences: seq[Experience]): VNode =
  result = buildHtml(section(class="section experience-section")):
    h2(class="section-title"): text "Experience"
    tdiv(class="timeline"):
      for exp in experiences:
        tdiv(class="timeline-item"):
          tdiv(class="timeline-period"): text exp.period
          tdiv(class="timeline-content"):
            h3(class="timeline-role"): text exp.role
            h4(class="timeline-company"): text exp.company
            p(class="timeline-desc"): text exp.description
