// Claude 大小姐 · 橘园藏书室
#import "assets/report.typ": report-page

// The report renderer sets this field independently of footer visibility.
#let report-mode = footer.starts-with("群聊分析报告  ·  ")
#let tone(report, chat) = rgb(if report-mode { report } else { chat })
#let canvas = tone("#eee5d8", "#dcd0b8")
#let paper = tone("#fffaf0", "#fcf6e8")
#let soft = tone("#f8efdf", "#f6eedc")
#let ink = tone("#3b2e2b", "#402e2b")
#let inksoft = tone("#6a554c", "#6e584b")
#let muted = tone("#6f5d51", "#705b4f")
#let linecolor = tone("#deccaf", "#e0ceb1")
#let accent = tone("#b86b45", "#bc7747")
#let accentsoft = tone("#f8e2cd", "#f4e3c8")
#let accentdeep = tone("#84402a", "#85432d")
#let asidebg = tone("#4a282b", "#633832")
#let asideink = tone("#fff6e8", "#fff7e9")
#let asideaccent = tone("#ffbe99", "#ffc498")
#let asidelabel = tone("#f0db9a", "#f1d38e")
#let quotebg = tone("#f0f1e5", "#efefdf")
#let quoteink = tone("#414b39", "#4a5540")
#let quoteline = tone("#8c9a70", "#91a07b")
#let codebg = tone("#282b37", "#2e2b30")
#let codehead = tone("#434451", "#453e43")
#let codeink = tone("#f7f2ec", "#f6eddf")
#let tableheadbg = tone("#efe0c7", "#ecdfc4")

#set page(width: 360pt, height: auto, fill: canvas,
  margin: if report-mode { (x: 9pt, y: 9pt) } else { (x: 12pt, y: 13pt) })
#set text(font: ("Source Han Sans SC", "Noto Sans CJK SC", "Noto Color Emoji"),
  size: 12pt, fill: ink, lang: "zh")
#set par(leading: if report-mode { 0.72em } else { 0.75em }, spacing: 0pt, first-line-indent: 0pt)
#set block(spacing: 0pt)

#let portrait(size, corners) = box(width: size, height: size, radius: corners, clip: true,
  image("avatar.webp", width: size, height: size, fit: "cover", alt: brand))

#let title = if brand == "Claude 大小姐" { "大小姐" } else { brand }
#let wrap-field(value) = value.replace(regex("[a-zA-Z0-9_./-]{10,}"), m => m.text.clusters().join("\u{200b}"))
#let name-length = title.clusters().len()
#let title-size = if name-length <= 4 { 26pt } else if name-length <= 8 { 18pt } else if name-length <= 16 { 15pt } else { 12pt }
#let extended = name-length > 6 or subtitle.clusters().len() > 15
#let model-credit = if footer.starts-with("回复模型：") { footer } else { "回复模型未标注" }

// Measure the actual fields before painting, so custom names and subtitles can wrap.
#let illustrated-head(backdrop, minimum, content) = layout(bounds => {
  let row = block(width: bounds.width, content)
  let tall = calc.max(minimum, measure(row).height)
  block(width: bounds.width, height: tall, fill: backdrop, clip: true)[
    #let plate = image("assets/masthead.webp", width: bounds.width, height: tall, fit: "cover")
    #if extended [
      #place(top + right)[#box(width: bounds.width * 0.2, height: tall, clip: true)[#place(right + horizon)[#plate]]]
    ] else [
      #place(top + left)[#plate]
    ]
    #place(left + horizon)[#row]
  ]
})

#let book-cameo() = box(width: 75pt, height: 78pt)[
  #place(center + horizon)[#image("assets/frame.svg", width: 75pt, height: 78pt)]
  #place(center + horizon)[#portrait(51.9pt, 50%)]
]

#let chat-head() = [
  #let burgundy = rgb("#64322d")
  #let brass = rgb("#8c6543")
  #let nameplate = align(center, stack(dir: ttb, spacing: 6.4pt,
    [#grid(columns: (12pt, auto, 12pt), align: horizon, column-gutter: 4pt,
      [#block(width: 100%, height: 0.5pt, fill: brass)],
      [#text("CLAUDE", size: 8.5pt, weight: "bold", tracking: 0.19em, fill: brass)],
      [#block(width: 100%, height: 0.5pt, fill: brass)])],
    [#text(wrap-field(title), size: title-size, weight: "bold", tracking: if extended { 0em } else { 0.08em }, fill: burgundy)],
    ..if subtitle != "" { ([#text(wrap-field(subtitle), size: 8pt, weight: "bold", tracking: 0.07em, fill: burgundy)],) } else { () },
    ..if version != "" { ([#text(version, size: 6.8pt, fill: rgb("#735944"))],) } else { () },
  ))
  #illustrated-head(rgb("#f8edd5"), 91pt, block(width: 100%, inset: (left: 19pt, right: 11pt, y: 5pt))[
    #grid(columns: (if av { 75pt } else { 10pt }, if extended { 1fr } else { 130pt }, if extended { 59pt } else { 1fr }),
      align: horizon, column-gutter: 3pt, if av { book-cameo() }, nameplate, [])
  ])
  #block(width: 100%, height: 0.7pt, fill: rgb("#ae8e57"))
  #block(width: 100%, height: 1.5pt, fill: rgb("#763d34"))
]

#let chat-page(body) = block(width: 100%, fill: paper, radius: 2pt,
  clip: true, stroke: 0.8pt + linecolor)[
  #chat-head()
  #block(width: 100%, inset: (x: 17pt, top: 13pt, bottom: 12pt))[
    #show (brand + " / 个人旁白"): it => wrap-field(brand) + " / 个人旁白"
    #show block.where(fill: asidebg): item => rect(width: 100%, inset: (x: 12pt, y: 9pt), fill: asidebg, radius: 1pt,
      stroke: (left: 2pt + rgb("#d7aa74"), bottom: 0.6pt + rgb("#ae7758")), item.body)
    #show table: item => block(width: 100%, stroke: (top: 0.8pt + rgb("#ad8464")), item)
    #body
  ]
  #if ft [
    #block(width: 100%, inset: (x: 18pt, bottom: 11pt))[
      #grid(columns: (1fr, 12pt, 1fr), align: horizon, column-gutter: 7pt,
        [#block(width: 100%, height: 0.55pt, fill: linecolor)],
        [#image("assets/seal.svg", width: 12pt)],
        [#block(width: 100%, height: 0.55pt, fill: linecolor)],
      )
      #v(3.5pt)
      #align(center)[#text(model-credit, size: 8pt, fill: inksoft)]
    ]
  ]
]

#let body = [
{{CONTENT}}
]
#if report-mode [
  #block(width: 100%, fill: paper, radius: 2pt, clip: true, stroke: 0.6pt + linecolor)[
    #let badge = if av { portrait(38pt, 5pt) }
    #report-page(brand, subtitle, badge, soft, body)
    #if ft [
      #block(width: 100%, inset: (x: 15pt, bottom: 10pt))[
        #block(width: 100%, height: 0.45pt, fill: linecolor)
        #v(4pt)
        #grid(columns: (1fr, auto), column-gutter: 8pt, align: horizon,
          [#text(footer, size: 8pt, fill: inksoft)], [],
        )
      ]
    ]
  ]
] else { chat-page(body) }
