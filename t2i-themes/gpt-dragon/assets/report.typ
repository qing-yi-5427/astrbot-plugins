// Folded field map: the report sits in a white map well with a gold left keyline.
#let report-page(brand, subtitle, badge, card-tone, body) = [
  #show block.where(fill: card-tone): card => rect(
    width: 100%, inset: card.inset,
    fill: card-tone, stroke: (top: 1.2pt + rgb("#a89360"), bottom: 0.4pt + rgb("#c8bad5")), radius: 0pt,
    card.body,
  )
  #block(width: 100%, fill: rgb("#42354f"), clip: true, inset: (x: 15pt, y: 10pt))[
    #let flourish = image("motif.svg", width: 100%)
    #let heading = stack(dir: ttb, spacing: 5pt,
      [#text("霜鳞战术图", size: 17pt, weight: "bold", fill: rgb("#fffaf2"))],
      [#text(if subtitle == "" { brand } else { brand + " · " + subtitle }, size: 8.8pt, fill: rgb("#ecdcbc"))],
    )
    #if badge != none {
      grid(columns: (1fr, 48pt, 38pt), column-gutter: 8pt, align: horizon, heading, flourish, badge)
    } else {
      grid(columns: (1fr, 48pt), column-gutter: 8pt, align: horizon, heading, flourish)
    }
  ]
  #block(width: 100%, inset: (left: 13pt, right: 12pt, top: 11pt, bottom: 12pt),
    stroke: (left: 2pt + rgb("#b8a06b")))[#body]
]
