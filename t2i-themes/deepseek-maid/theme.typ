// DeepSeek 鲸鱼娘 · 潮汐茶房
#import "assets/report.typ": report-page

// The report renderer sets this field independently of footer visibility.
#let report-mode = footer.starts-with("群聊分析报告  ·  ")
#let tone(report, chat) = rgb(if report-mode { report } else { chat })
#let canvas = tone("#e1efe9", "#acc7e9")
#let paper = tone("#fcfefa", "#f3f7ff")
#let soft = tone("#edf6f2", "#e7f0fc")
#let ink = tone("#1b343a", "#203553")
#let inksoft = tone("#46645f", "#405c7e")
#let muted = tone("#46645f", "#4b6483")
#let linecolor = tone("#b9d7ce", "#b8cce6")
#let accent = tone("#438e86", "#3869a5")
#let accentsoft = tone("#d8eee6", "#dae9fc")
#let accentdeep = tone("#175e59", "#245397")
#let asidebg = tone("#103b49", "#203f70")
#let asideink = tone("#f4faf4", "#f4f8ff")
#let asideaccent = tone("#afe5d3", "#94e0ff")
#let asidelabel = tone("#ffd59c", "#d0d2ff")
#let quotebg = tone("#eaf3fc", "#dfecfc")
#let quoteink = tone("#29495f", "#2f4e76")
#let quoteline = tone("#7cabbf", "#6a93c7")
#let codebg = tone("#1d2d40", "#14243e")
#let codehead = tone("#354257", "#2b436a")
#let codeink = tone("#f3f6fd", "#edf5ff")
#let tableheadbg = tone("#d7ebe2", "#ccdef7")

#set page(width: 360pt, height: auto, fill: canvas,
  margin: if report-mode { (x: 9pt, y: 9pt) } else { (x: 12pt, y: 13pt) })
#set text(font: ("Source Han Sans SC", "Noto Sans CJK SC", "Noto Color Emoji"),
  size: 12pt, fill: ink, lang: "zh")
#set par(leading: if report-mode { 0.72em } else { 0.75em }, spacing: 0pt, first-line-indent: 0pt)
#set block(spacing: 0pt)

#let portrait(size, corners) = box(width: size, height: size, radius: corners, clip: true,
  image("avatar.webp", width: size, height: size, fit: "cover", alt: brand))

#let title = if brand == "DeepSeek 鲸鱼娘" { "鲸鱼娘" } else { brand }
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
      #place(top + right)[#box(width: bounds.width * 0.45, height: tall, clip: true)[#place(right + horizon)[#plate]]]
    ] else [
      #place(top + left)[#plate]
    ]
    #place(left + horizon)[#row]
  ]
})

#let postage() = box(width: 82pt, height: 78pt)[
  #place(center + horizon)[#rotate(6deg, origin: center + horizon)[#box(width: 70pt, height: 70.5pt)[
    #place(top + left)[#image("assets/frame.svg", width: 70pt)]
    #place(top + left, dx: 8.25pt, dy: 8.25pt)[#portrait(51.5pt, 0pt)]
  ]]]
  #place(left + bottom, dx: -5pt, dy: -2pt)[#image("assets/postmark.svg", width: 32pt)]
]

#let chat-head() = [
  #let ink-blue = rgb("#203d70")
  #let nameplate = stack(dir: ttb, spacing: 6pt,
    [#grid(columns: (10pt, auto), align: horizon, column-gutter: 4.5pt,
      [#image("assets/seal.svg", width: 10pt)],
      [#text("DEEPSEEK", size: 8.7pt, weight: "bold", tracking: 0.15em, fill: ink-blue)])],
    [#text(wrap-field(title), size: title-size, weight: "bold", fill: ink-blue)],
    ..if subtitle != "" or version != "" { ([
      #box(fill: rgb("#e0edff"), radius: 1pt, stroke: (left: 1.6pt + rgb("#497bb8")), inset: (x: 4.5pt, y: 2.4pt))[
        #if subtitle != "" [#text(wrap-field(subtitle), size: 8.2pt, weight: "bold", fill: ink-blue)]
        #if subtitle != "" and version != "" [#h(2pt)#text("·", size: 7pt, fill: ink-blue)#h(2pt)]
        #if version != "" [#text(version, size: 7pt, fill: ink-blue)]
      ]
    ],) } else { () },
  )
  #illustrated-head(rgb("#ecf4ff"), 91pt, block(inset: (left: 17pt, right: 12pt, y: 5pt), width: 100%)[
    #grid(columns: (if extended { 1.6fr } else { 132pt }, 1fr, if av { 82pt } else { 0pt }),
      align: horizon, column-gutter: 0pt, nameplate, [], if av { postage() })
  ])
  #block(width: 100%, height: 1.4pt, fill: rgb("#497bb8"))
]

#let chat-page(body) = block(width: 100%, fill: paper, radius: 6pt,
  clip: true, stroke: 0.8pt + linecolor)[
  #chat-head()
  #block(width: 100%, inset: (x: 17pt, top: 13pt, bottom: 12pt))[
    #show (brand + " / 个人旁白"): it => wrap-field(brand) + " / 个人旁白"
    #show block.where(fill: asidebg): item => rect(width: 100%, inset: (x: 12pt, y: 9pt), fill: asidebg, radius: (top-right: 8pt, bottom-left: 8pt),
      stroke: (left: 2.2pt + rgb("#82b4ef"), bottom: 0.7pt + rgb("#547daf")), item.body)
    #show table: item => block(width: 100%, stroke: (top: 0.8pt + quoteline), item)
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
  #block(width: 100%, fill: paper, radius: 8pt, clip: true, stroke: 0.6pt + linecolor)[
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
