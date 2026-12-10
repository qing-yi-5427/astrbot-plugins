// An observation notebook: a split-spectrum rail and a dark viewfinder masthead.
#let report-page(brand, subtitle, badge, card-tone, body) = [
  #show block.where(fill: card-tone): card => rect(
    width: 100%, inset: card.inset,
    fill: gradient.linear(rgb("#e7f2f7"), card-tone, angle: 12deg), stroke: 0.5pt + rgb("#d3cde7"), radius: (top-left: 8pt, bottom-right: 8pt),
    card.body,
  )
  #block(width: 100%, fill: rgb("#293257"), clip: true, inset: (x: 13pt, y: 9pt))[
    #let flourish = image("motif.svg", width: 100%)
    #let heading = stack(dir: ttb, spacing: 5pt,
      [#text("双星观测日志", size: 17pt, weight: "bold", fill: white)],
      [#text(if subtitle == "" { brand } else { brand + " · " + subtitle }, size: 8.8pt, fill: rgb("#c3e5ef"))],
    )
    #if badge != none {
      grid(columns: (38pt, 1fr, 55pt), column-gutter: 8pt, align: horizon, badge, heading, flourish)
    } else {
      grid(columns: (1fr, 55pt), column-gutter: 8pt, align: horizon, heading, flourish)
    }
  ]
  #grid(columns: (1fr,1fr),
    [#block(width: 100%, height: 3pt, fill: rgb("#68adb9"))],
    [#block(width: 100%, height: 3pt, fill: rgb("#ad83bf"))])
  #block(width: 100%, inset: (x: 12pt, top: 10pt, bottom: 12pt))[#body]
]
