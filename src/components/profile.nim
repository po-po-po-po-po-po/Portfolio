include karax / prelude
import ../data/models

proc renderProfile*(profile: Profile): VNode =
  result = buildHtml(section(class="section profile-section")):
    h2(class="section-title"): text "Profile"
    tdiv(class="profile-card card"):
      h3(class="profile-name"): text profile.name
      p(class="profile-affiliation"): text profile.affiliation
      
      tdiv(class="profile-details"):
        tdiv(class="profile-links"):
          h4(class="detail-title"): text "SNS・リンク"
          ul:
            for link in profile.links:
              li:
                a(href=link.url, target="_blank", rel="noopener noreferrer"): text link.title
                
        tdiv(class="profile-hobbies"):
          h4(class="detail-title"): text "趣味"
          ul:
            for hobby in profile.hobbies:
              li: text hobby

      tdiv(class="profile-desc-container"):
        h4(class="detail-title"): text "自己紹介"
        p(class="profile-desc"): text profile.description
