// Evening edition: a printed masthead, bookplate portrait and double editorial rule.
#let report-page(brand, subtitle, badge, card-tone, body) = [
  #show block.where(fill: card-tone): card => rect(
    width: 100%, inset: card.inset,
    fill: rgb("#fbf5e9"), stroke: (top: 1.05pt + rgb("#823f2d"), bottom: 0.45pt + rgb("#cbb08b")), radius: 0pt,
    card.body,
  )
  #block(width: 100%, inset: (x: 13pt, top: 7pt, bottom: 7pt))[
    #block(width: 100%, height: 2.1pt, fill: rgb("#783c2c"))
    #v(6pt)
    #let heading = align(center)[#stack(dir: ttb, spacing: 4.5pt,
      [#text("会客厅夜刊", size: 18pt, weight: "bold", fill: rgb("#542e25"), tracking: 0.08em)],
      [#text(if subtitle == "" { brand } else { brand + " · " + subtitle }, size: 8.8pt, fill: rgb("#77523e"))],
    )]
    #if badge != none {
      grid(columns: (38pt, 1fr, 38pt), column-gutter: 5pt, align: horizon,
        badge, heading, image("motif.svg", width: 38pt))
    } else { heading }
    #v(6pt)
    #block(width: 100%, height: 0.9pt, fill: rgb("#664434"))
    #v(1.5pt)
    #block(width: 100%, height: 0.45pt, fill: rgb("#b69475"))
  ]
  #block(width: 100%, inset: (x: 14pt, top: 2pt, bottom: 12pt))[#body]
]
