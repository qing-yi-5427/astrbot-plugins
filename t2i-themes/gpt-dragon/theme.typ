// GPT 白龙娘 · 白龙制图室
#import "assets/report.typ": report-page

// The report renderer sets this field independently of footer visibility.
#let report-mode = footer.starts-with("群聊分析报告  ·  ")
#let tone(report, chat) = rgb(if report-mode { report } else { chat })
#let canvas = tone("#e8e5ed", "#2f2a38")
#let paper = tone("#fefcf9", "#faf7ef")
#let soft = tone("#f2eff7", "#f1ece5")
#let ink = tone("#332e40", "#322d3c")
#let inksoft = tone("#5e5467", "#655b64")
#let muted = tone("#655969", "#6a606b")
#let linecolor = tone("#d4cadf", "#dcd3c7")
#let accent = tone("#97835b", "#ad986c")
#let accentsoft = tone("#e8e0f3", "#eae3ef")
#let accentdeep = tone("#594276", "#604576")
#let asidebg = tone("#463657", "#40374e")
#let asideink = tone("#fff9fa", "#fcf9f0")
#let asideaccent = tone("#e3c7fa", "#e4c9ff")
#let asidelabel = tone("#f2d391", "#f2d698")
#let quotebg = tone("#faf1de", "#f4eedc")
#let quoteink = tone("#5d4b35", "#655239")
#let quoteline = tone("#b99b68", "#b49b68")
#let codebg = tone("#282937", "#262735")
#let codehead = tone("#3d3d50", "#424150")
#let codeink = tone("#f5f0fc", "#f6f1fc")
#let tableheadbg = tone("#e9e3ef", "#e7dfdb")

#set page(width: 360pt, height: auto, fill: canvas,
  margin: if report-mode { (x: 9pt, y: 9pt) } else { (x: 12pt, y: 13pt) })
#set text(font: ("Source Han Sans SC", "Noto Sans CJK SC", "Noto Color Emoji"),
  size: 12pt, fill: ink, lang: "zh")
#set par(leading: if report-mode { 0.72em } else { 0.75em }, spacing: 0pt, first-line-indent: 0pt)
#set block(spacing: 0pt)

#let portrait(size, corners) = box(width: size, height: size, radius: corners, clip: true,
  image("avatar.webp", width: size, height: size, fit: "cover", alt: brand))

#let title = if brand == "GPT 白龙娘" { "白龙娘" } else { brand }
#let wrap-field(value) = value.replace(regex("[a-zA-Z0-9_./-]{10,}"), m => m.text.clusters().join("\u{200b}"))
#let name-length = title.clusters().len()
#let title-size = if name-length <= 4 { 24pt } else if name-length <= 8 { 18pt } else if name-length <= 16 { 15pt } else { 12pt }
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
    ] else if bounds.width > tall * 3 [
      // Keep the wingtip and pencil in frame. Only the unmarked left page expands.
      #let art-width = tall * 3
      #let tool-width = 70% * art-width
      #let margin-width = bounds.width - tool-width
      #place(top + left)[#box(width: margin-width, height: tall, clip: true)[
        #place(top + left)[#image("assets/masthead.webp", width: margin-width / 0.3, height: tall, fit: "stretch")]
      ]]
      #place(top + right)[#box(width: tool-width, height: tall, clip: true)[
        #place(top + right)[#image("assets/masthead.webp", width: art-width, height: tall)]
      ]]
    ] else [
      #place(top + left)[#plate]
    ]
    #place(left + horizon)[#row]
  ]
})

#let astrolabe() = box(width: 74pt, height: 74pt)[
  #place(center + horizon)[#image("assets/frame.svg", width: 74pt)]
  #place(center + horizon)[#portrait(53.2pt, 50%)]
]

#let chat-head() = [
  #let gold = rgb("#6f567b")
  #let nameplate = stack(dir: ttb, spacing: 6.3pt,
    [#grid(columns: (auto, 22pt), column-gutter: 4pt, align: horizon,
      [#text("GPT", size: 10pt, weight: "bold", tracking: 0.19em, fill: gold)],
      [#block(width: 100%, height: 0.65pt, fill: rgb("#b59a6c"))])],
    [#text(wrap-field(title), size: title-size, weight: "bold", fill: rgb("#403249"))],
    ..if subtitle != "" { ([#text(wrap-field(subtitle), size: 8.1pt, weight: "bold", tracking: 0.05em, fill: rgb("#5f4f69"))],) } else { () },
    ..if version != "" { ([#text(version, size: 6.8pt, fill: rgb("#675c70"))],) } else { () },
  )
  #illustrated-head(rgb("#f0edf5"), 91pt, block(width: 100%, inset: (left: 8pt, right: 11pt, y: 5pt))[
    #grid(columns: (if av { 74pt } else { 0pt }, if av { 6pt } else { 8pt }, if extended { 1fr } else { 116pt }, if extended { 59pt } else { 1fr }),
      align: horizon, column-gutter: 0pt, if av { astrolabe() }, [], nameplate, [])
  ])
  #block(width: 100%, height: 1.3pt, fill: rgb("#ad9c84"))
]

#let chat-page(body) = block(width: 100%, fill: paper, radius: (top-left: 9pt, bottom-right: 9pt),
  clip: true, stroke: 0.8pt + linecolor)[
  #chat-head()
  #block(width: 100%, inset: (x: 17pt, top: 13pt, bottom: 12pt))[
    #show (brand + " / 个人旁白"): it => wrap-field(brand) + " / 个人旁白"
    #show block.where(fill: asidebg): item => rect(width: 100%, inset: (x: 12pt, y: 9pt), fill: asidebg, radius: (top-left: 7pt, bottom-right: 7pt),
      stroke: (top: 0.9pt + rgb("#bfaa7b"), bottom: 0.5pt + rgb("#998b91")), item.body)
    #show table: item => block(width: 100%, stroke: (top: 0.85pt + rgb("#b49b68")), item)
    #body
  ]
  #if ft [
    #block(width: 100%, fill: soft, stroke: (top: 0.65pt + linecolor), inset: (x: 18pt, y: 7pt))[
      #grid(columns: (12pt, 1fr, 29pt), column-gutter: 6pt, align: horizon,
        [#box(width: 12pt, height: 12pt, fill: rgb("#30273f"), radius: 2pt)[#image("assets/seal.svg", width: 12pt)]],
        [#text(model-credit, size: 8pt, fill: inksoft)],
        [#image("assets/station-rule.svg", width: 29pt)],
      )
    ]
  ]
]

#let body = [
{{CONTENT}}
]
#if report-mode [
  #block(width: 100%, fill: paper, radius: (top-left: 10pt, bottom-right: 10pt), clip: true, stroke: 0.6pt + linecolor)[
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
