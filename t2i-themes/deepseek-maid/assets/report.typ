// Shift book: a dark ink banner over the native report's pale sea-glass cards.
#let report-page(brand, subtitle, badge, card-tone, body) = [
  #show block.where(fill: card-tone): card => rect(
    width: 100%, inset: card.inset,
    fill: card-tone, stroke: (left: 1.6pt + rgb("#589d90")), radius: (top-right: 7pt, bottom-right: 7pt),
    card.body,
  )
  #block(width: 100%, fill: rgb("#174551"), clip: true, inset: (x: 13pt, y: 9pt))[
    #let heading = stack(dir: ttb, spacing: 5pt,
      [#text("潮汐交班簿", size: 17pt, weight: "bold", fill: white)],
      [#text(if subtitle == "" { brand } else { brand + " · " + subtitle }, size: 8.8pt, fill: rgb("#c3ecdf"))],
    )
    #let flourish = image("motif.svg", width: 100%)
    #if badge != none {
      grid(columns: (38pt, 1fr, 55pt), column-gutter: 8pt, align: horizon, badge, heading, flourish)
    } else {
      grid(columns: (1fr, 55pt), column-gutter: 8pt, align: horizon, heading, flourish)
    }
  ]
  #block(height: 2pt, width: 100%, fill: rgb("#77bcad"))
  #block(width: 100%, inset: (x: 13pt, top: 11pt, bottom: 12pt))[#body]
]
