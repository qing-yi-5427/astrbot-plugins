// Gemini 星猫 · 双星观测台
#import "assets/report.typ": report-page

// The report renderer sets this field independently of footer visibility.
#let report-mode = footer.starts-with("群聊分析报告  ·  ")
#let tone(report, chat) = rgb(if report-mode { report } else { chat })
#let canvas = tone("#e6eaf8", "#25273b")
#let paper = tone("#fbfcff", "#faf8f3")
#let soft = tone("#eff0fb", "#efedf3")
#let ink = tone("#2b3046", "#2a293e")
#let inksoft = tone("#555b72", "#59586b")
#let muted = tone("#555b72", "#625e70")
#let linecolor = tone("#cfd1e5", "#d9d4d9")
#let accent = tone("#697bd0", "#74aabb")
#let accentsoft = tone("#eae4fa", "#eae1f5")
#let accentdeep = tone("#534489", "#614982")
#let asidebg = tone("#252947", "#323048")
#let asideink = tone("#f7f4ff", "#f9f6ff")
#let asideaccent = tone("#b7e9f4", "#b5ecec")
#let asidelabel = tone("#ffbdde", "#f6bce3")
#let quotebg = tone("#e6f3f5", "#e7f0ee")
#let quoteink = tone("#2b535d", "#345862")
#let quoteline = tone("#66a9b5", "#80b3bc")
#let codebg = tone("#242c3b", "#242735")
#let codehead = tone("#394458", "#3c4052")
#let codeink = tone("#f3f6ff", "#f5f1fc")
#let tableheadbg = tone("#e5e7f8", "#e6e1ef")

#set page(width: 360pt, height: auto, fill: canvas,
  margin: if report-mode { (x: 9pt, y: 9pt) } else { (x: 12pt, y: 13pt) })
#set text(font: ("Source Han Sans SC", "Noto Sans CJK SC", "Noto Color Emoji"),
  size: 12pt, fill: ink, lang: "zh")
#set par(leading: if report-mode { 0.72em } else { 0.75em }, spacing: 0pt, first-line-indent: 0pt)
#set block(spacing: 0pt)

#let portrait(size, corners) = box(width: size, height: size, radius: corners, clip: true,
  image("avatar.webp", width: size, height: size, fit: "cover", alt: brand))

#let title = if brand == "Gemini 星猫" { "星猫" } else { brand }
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
      #place(top + right)[#box(width: bounds.width * 0.43, height: tall, clip: true)[#place(right + horizon)[#plate]]]
    ] else [
      #place(top + left)[#plate]
    ]
    #place(left + horizon)[#row]
  ]
})

#let receiver() = box(width: 86pt, height: 77.1pt)[
  #place(top + left)[#image("assets/frame.svg", width: 86pt)]
  #place(top + left, dx: 10.5pt, dy: 10.25pt)[
    #box(width: 53.7pt, height: 46.9pt, radius: 6.8pt, clip: true,
      image("avatar.webp", width: 53.7pt, height: 46.9pt, fit: "cover", alt: brand))
  ]
]

#let chat-head() = [
  #let mint = rgb("#a6f2e8")
  #let lettering = text(wrap-field(title), size: title-size, weight: "bold", fill: rgb("#fffae8"))
  #let nameplate = stack(dir: ttb, spacing: 6pt,
    [#grid(columns: (11pt, auto), align: horizon, column-gutter: 4pt,
      [#image("assets/seal.svg", width: 11pt)],
      [#text("GEMINI", size: 9.5pt, weight: "bold", tracking: 0.13em, fill: mint)])],
    if extended { lettering } else { box[
      #place(top + left, dx: 1.1pt, dy: 1.2pt)[#text(wrap-field(title), size: title-size, weight: "bold", fill: rgb("#b3609e"))]
      #lettering
    ] },
    ..if subtitle != "" or version != "" { ([
      #box(fill: rgb("#b7efea"), radius: (top-left: 3pt, bottom-right: 3pt), inset: (x: 4.7pt, y: 2.3pt))[
        #if subtitle != "" [#text(wrap-field(subtitle), size: 8pt, weight: "bold", fill: rgb("#282341"))]
        #if subtitle != "" and version != "" [#h(2pt)#text("/", size: 7pt, fill: rgb("#55506d"))#h(2pt)]
        #if version != "" [#text(version, size: 7pt, fill: rgb("#38334f"))]
      ]
    ],) } else { () },
  )
  #illustrated-head(rgb("#202039"), 91pt, block(width: 100%, inset: (left: 17pt, right: 12pt, y: 5pt))[
    #grid(columns: (if extended { 1.8fr } else { 126pt }, 1fr, if av { 86pt } else { 0pt }), column-gutter: 0pt,
      align: horizon, nameplate, [], if av { receiver() })
  ])
  #block(width: 100%, height: 1.6pt, fill: rgb("#9ddce2"))
]

#let chat-page(body) = block(width: 100%, fill: paper, radius: (top-right: 8pt, bottom-left: 8pt),
  clip: true, stroke: 0.8pt + linecolor)[
  #chat-head()
  #block(width: 100%, inset: (x: 17pt, top: 13pt, bottom: 12pt))[
    #show (brand + " / 个人旁白"): it => wrap-field(brand) + " / 个人旁白"
    #show block.where(fill: asidebg): item => rect(width: 100%, inset: (x: 12pt, y: 9pt), fill: asidebg, radius: (top-right: 7pt, bottom-left: 7pt),
      stroke: (left: 2pt + rgb("#b5dce7"), bottom: 0.7pt + rgb("#d4a8d0")), item.body)
    #show table: item => block(width: 100%, stroke: (top: 1pt + rgb("#a399bd")), item)
    #body
  ]
  #if ft [
    #block(width: 100%, fill: soft, stroke: (top: 0.65pt + linecolor), inset: (x: 18pt, y: 7pt))[
      #grid(columns: (12pt, 1fr, 29pt), column-gutter: 6pt, align: horizon,
        [#box(width: 12pt, height: 12pt, fill: rgb("#202238"), radius: 2pt)[#image("assets/seal.svg", width: 12pt)]],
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
  #block(width: 100%, fill: paper, radius: (top-left: 4pt, top-right: 12pt, bottom-left: 12pt, bottom-right: 4pt), clip: true, stroke: 0.6pt + linecolor)[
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
