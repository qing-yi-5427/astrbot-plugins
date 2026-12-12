// Mobile reading edition / genshin
// Self-contained AstrBot theme for astrbot-t2i-lite. All visible text stays live.
#let paper = rgb("#FFFEF9")
#let soft = rgb("#F3F6EF")
#let ink = rgb("#223B38")
#let muted = rgb("#526D66")
#let linecolor = rgb("#D7E3D9")
#let accent = rgb("#268375")
#let accentdeep = rgb("#08695C")
#let accentsoft = rgb("#DFF1E9")
#let asidebg = rgb("#E6F5EF")
#let asideink = rgb("#204941")
#let asideaccent = rgb("#007366")
#let quotebg = rgb("#F1F7EF")
#let quoteink = rgb("#335C50")
#let quoteline = rgb("#6AAB91")
#let codebg = rgb("#152F2D")
#let codehead = rgb("#214541")
#let codeink = rgb("#E0F3EB")
#let tableheadbg = rgb("#E3F2E9")
#let field = rgb("#F5F3E3")
#let titlecolor = rgb("#144E46")
#let glint = rgb("#B98A46")
#let motif = rgb("#107664")
#let inksoft = muted
#let asidelabel = asideaccent
#let canvas = paper
#let curv = 9pt
#let edition = "genshin"
#let sans = ("Source Han Sans SC", "Noto Sans CJK SC", "Noto Color Emoji")
#let mono = ("DejaVu Sans Mono", "Source Han Sans SC", "Noto Color Emoji")
#let report-mode = footer.starts-with("群聊分析报告")
#let stock-name = brand == "派蒙" and subtitle == "原神"
#let gutter = 26pt
#set page(width:480pt,height:auto,margin:0pt,fill:paper)
#set text(font:sans,size:21.3pt,fill:ink,lang:"zh",region:"CN",top-edge:0.86em,bottom-edge:-0.14em)
#set par(leading:0.63em, spacing:0pt, justify:false, first-line-indent:0pt, linebreaks:"optimized")
#let doc = [{{CONTENT}}]
#let parts(node) = if node.func() == [].func() { node.children } else { (node,) }
#let blocks(node) = parts(node).filter(it=>it.func()==block)
#let flow = blocks(doc)
#let small = not report-mode and flow.len()==1 and flow.first().above==8pt and repr(flow.first().body).len() < 145
#let cuts(s,n:10)=s.clusters().chunks(n).map(q=>q.join()).join("\u{200b}")
#let icon-check-dark = bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 20 20' width='20' height='20'><path stroke='#E6F5EF' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round' fill='none' d='m4.2 10.2 3.8 3.9 7.9-8.4'/></svg>")
#let icon-check = bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 20 20' width='20' height='20'><path stroke='#FFFEF9' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round' fill='none' d='m4.2 10.2 3.8 3.9 7.9-8.4'/></svg>")
#let icon-divider = bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 150 22' width='150' height='22'><path fill='#AF8239' d='M0 11 48 10 54 6 61 11 54 16 48 12ZM150 11l-48-1-6-4-7 5 7 5 6-4Z'/><path fill='none' stroke='#AF8239' stroke-width='1.3' d='m57 11 9-5 9 5 9-5 9 5-9 5-9-5-9 5Z'/><path fill='#AE8038' d='m75 0 4 8 7 3-7 3-4 8-4-8-7-3 7-3Z'/></svg>")
#let icon-quotes = bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 28' width='32' height='28'><path fill='#C59A52' d='M14 1C4 4 0 11 0 18a7.3 7.3 0 1 0 7-7c.7-3.5 3-6 8-8ZM31 1C21 4 17 11 17 18a7.3 7.3 0 1 0 7-7c.7-3.5 3-6 8-8Z'/></svg>")
#let icon-sign = bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 40 40' width='40' height='40'><path fill='#107664' d='M20 0Q23 16 39 20Q24 23 20 40Q16 24 1 20Q17 16 20 0Z'/><path fill='#FFFEF9' d='M20 11 25 20 20 29 15 20Z'/><path stroke='#107664' stroke-width='2' fill='none' d='M9 14 7 7 14 9M26 31 33 33 31 26M26 9 33 7 31 14M9 26 7 33 14 31'/></svg>")
#let icon-stamp = bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 40 40' width='40' height='40'><path fill='#B98A46' d='M20 0Q23 16 39 20Q24 23 20 40Q16 24 1 20Q17 16 20 0Z'/><path fill='#F5F3E3' d='M20 11 25 20 20 29 15 20Z'/><path stroke='#B98A46' stroke-width='2' fill='none' d='M9 14 7 7 14 9M26 31 33 33 31 26M26 9 33 7 31 14M9 26 7 33 14 31'/></svg>")
#let sign(s) = image(icon-sign,format:"svg",width:s)
#let stamp(s) = image(icon-stamp,format:"svg",width:s)

#let signature() = align(center)[
  #text(size:16.5pt, tracking:0.22em, weight:650, fill:titlecolor)[#subtitle]
  #v(5pt)
  #image(icon-divider,format:"svg",width:137pt)
  #v(5pt)
  #text(size:42pt, tracking:0.095em, weight:800, fill:titlecolor)[#brand]
]
#let left-offset = 18pt
#let logo-width = 150pt

// A full-width illustration, a lower short-reply cut, and a fluid custom header.
#let mast() = context {
  let wide = av and measure(image("avatar.webp",height:10pt)).width > 24pt
  let art = if wide {
    let ratio = measure(image("avatar.webp",height:85pt)).width
    if calc.abs(ratio - 256pt) < 0.05pt {"assets/scene.webp"} else {"avatar.webp"}
  } else {none}
  if stock-name and wide and not small {
    block(width:100%,height:145pt,clip:true,fill:field,spacing:0pt)[
      #place(top+left,image(art,width:480pt,height:145pt,fit:"cover"))
      #place(left+horizon,dx:left-offset,block(width:logo-width,signature()))
    ]
  } else if stock-name and wide {
    block(width:100%,height:83pt,clip:true,fill:field,spacing:0pt)[
      #place(top+right,image(art,width:285pt,height:83pt,fit:"cover"))
      #place(top+left,block(width:303pt,height:83pt,fill:gradient.linear((field,0%),(field,65%),(rgb(field.to-hex()+"00"),100%),angle:0deg)))
      #place(left+horizon,dx:gutter)[
        #if subtitle=="" {
          let script = edition=="claude"
          box(baseline:12%,stamp(26pt))
          h(10pt)
          text(weight:if script {600} else {750}, size:if edition=="deepseek" {29pt} else if script {39pt} else {33pt}, font:if script {"Libertinus Serif"} else {sans}, style:if script {"italic"} else {"normal"}, fill:titlecolor,brand)
        } else [
          #box(baseline:12%)[#stamp(24pt)]#h(9pt)#text(weight:800,size:30pt,fill:titlecolor)[#brand]
          #v(6pt)
          #text(weight:600,size:15.5pt,fill:titlecolor,tracking:0.06em)[#subtitle]
        ]
      ]
    ]
  } else {
    block(width:100%,spacing:0pt,fill:field,inset:(x:gutter,y:17pt))[
      #grid(columns:(1fr, if av {85pt} else {46pt}),column-gutter:15pt,align:left+horizon,[
        #text(size:if brand.clusters().len()>14 {22pt} else {30pt},weight:750,fill:titlecolor)[#cuts(brand)]
        #if subtitle!="" { v(7pt); text(size:16pt,weight:550,fill:titlecolor,cuts(subtitle)) }
      ],align(right,if av {
        if wide { block(width:85pt,height:61pt,radius:curv,clip:true)[#place(right+horizon,image(art,height:61pt))] } else {
          block(radius:curv+5pt,clip:true, image("avatar.webp",width:67pt,height:67pt,fit:"cover"))
        }
      } else { stamp(40pt) }))
    ]
  }
}
// Pull quotes preserve all nested content. Their ornament is separate from the live text.
#let pull(body,nested)={
  set text(size:if nested {18.5pt} else {20pt},fill:quoteink)
  set par(leading:0.6em)
  if nested {
    block(width:100%,inset:(left:12pt,y:6pt),stroke:(left:2pt+quoteline),spacing:9pt,body)
  } else {
    block(width:100%,inset:(x:16pt,y:16pt),spacing:20pt,fill:quotebg,radius:(top-right:13pt,bottom-left:13pt))[
      #grid(columns:(20pt,1fr),column-gutter:10pt,image(icon-quotes,format:"svg",width:20pt),body)
    ]
  }
}
// Map the current renderer's structural blocks. Unrecognized nodes pass through.
// Short comments keep the same type size. A slight change in measure avoids very short final lines.
#let aside-copy(body) = layout(space => {
  show text: t=>context {
    if text.fill==asideaccent and t.text.clusters().len() in (2,3,4,5,6) {box(t)} else {t}
  }
  let w=space.width
  let h=measure(body,width:w).height
  let compact=measure(text(size:19.6pt,body),width:w).height
  if h > 25pt and h < 183pt and compact < h - 14pt {
    text(size:19.6pt,body)
  } else if h > 30pt and h < 155pt {
    let widths=if h < 65pt {(0.80,0.87,0.94)} else {(0.87,0.92,0.96)}
    let fraction=widths.find(q=>measure(body,width:q*w).height<=h + 1pt)
    if fraction!=none {block(width:w*fraction,spacing:0pt,body)} else {body}
  } else {body}
})
#let handle(it,depth:0,aside:false) = {
  let a = it.above
  let b = it.below
  let el = it.body
  let kind = el.func()
  let label = if aside {asideaccent} else if depth>0 {quoteink} else {accentdeep}
  let lower = depth>0 or aside
  if b==8pt and a in (4pt,15pt,12pt) and el!=none {
    let title = parts(el).last()
    let body = if title.has("child") {title.child} else {title}
    let first = a==4pt
    let second = a==15pt
    let size = if lower {1.07em} else if first {30.5pt} else if second {24.5pt} else {22pt}
    block(width:100%,above:if first {26pt} else if second {30pt} else {22pt},below:if first {18pt} else {15pt})[
      #set par(leading:0.43em)
      #set text(size:size,weight:if first {800} else {700},tracking:if first {0.015em} else {0em})
      #if second and not lower {
        let head-color = if edition=="starrail" {accentdeep} else if edition=="claude" {titlecolor} else {ink}
        let styled = text(fill:head-color,body)
        if edition in ("starrail","genshin","gpt","claude") {
          context {
            let span = measure(styled).width
            if span < 310pt and span>0pt {
              grid(columns:(22pt,auto,1fr),column-gutter:10pt,align:horizon,sign(22pt),styled,
                line(length:100%,stroke:0.9pt+linecolor))
            } else {
              grid(columns:(22pt,1fr),column-gutter:10pt,[#v(1.3pt)#sign(22pt)],styled)
            }
          }
        } else {
          grid(columns:(22pt,1fr),column-gutter:10pt,[#v(1.3pt)#sign(22pt)],styled)
        }
      } else if first and edition=="claude" and not lower {
        align(center,text(fill:titlecolor,body))
      } else if first and edition=="zzz" and not lower {
        highlight(fill:field,top-edge:0.18em,bottom-edge:-0.13em,extent:1pt,body)
      } else if not first and not lower {text(fill:label,body)} else {body}
    ]
  } else if a==b and a in (6pt,8pt) {
    block(width:100%,spacing:if lower {16pt} else {22pt},el)
  } else if a==7pt and b==7pt and blocks(el).len()>0 {
    let entries=blocks(el)
    block(width:100%,spacing:15pt)[
      #for entry in entries {
        let e=entry.body
        if e.func()!=grid or e.children.len()!=2 { entry; continue }
        let mk=e.children.first().body
        let data=e.children.last().body
        let bullet=mk.has("child") and mk.child==[•]
        let task=mk.func()==box and mk.has("body") and mk.body.func()==image
        let width=if bullet {21pt} else if task {29pt} else {32pt}
        let marker=if bullet {
          block(width:12pt, inset:(top:0.32em))[
            #if edition in ("zzz","starrail","genshin","gpt") {
              rotate(45deg,square(size:7.3pt,fill:label,radius:if edition=="zzz" {0pt} else {1pt}))
            } else {circle(radius:4pt,fill:label)}
          ]
        } else if task {
          let on=mk.body.alt=="已完成"
          let bg=if on {label} else {none}
          let stroke=if on {label} else if lower {label} else {muted}
          block(width:19pt,height:19pt,radius:4pt,stroke:1.5pt+stroke,fill:bg)[
            #if on {
              place(center+horizon,image(if aside {icon-check-dark} else {icon-check},format:"svg",width:19pt))
            }
          ]
        } else {mk}
        block(width:100%,spacing:13pt,grid(columns:(width,1fr),marker,data))
      }
    ]
  } else if a==b and a==10pt and el.has("child") and el.child.func()==table {
    let src=el.child
    let n=src.columns.len()
    let sz=if n>=5 {15.5pt} else if n==4 {16.75pt} else {18.25pt}
    let cells=src.children.map(cc=>{
      let body=cc.body
      if body.has("child") {body.child} else {body}
    })
    block(width:100%,spacing:16pt,radius:curv,clip:true,fill:soft,stroke:0.75pt+linecolor)[
      #set text(size:sz, fill:ink)
      #set par(leading:0.44em)
      #table(columns:src.columns,stroke:(y:0.7pt+linecolor,x:none),inset:(x:if n>3 {6pt} else {10pt},y:10pt),align:left+horizon,
        fill:(x,y)=>if y==0 {tableheadbg} else if calc.even(y){soft} else {paper},..cells)
    ]
  } else if kind==block and el.has("fill") and el.fill in (asidebg,quotebg) {
    let personal=el.fill==asidebg
    let main=parts(el.body).last()
    let content=if main.has("child") {main.child} else {main}
    let raw=blocks(content)
    let body=if raw.len()>0 {
      for node in raw {
        if node.above==0pt and node.below in (6pt,8pt) {continue}
        handle(node,depth:depth+1,aside:personal)
      }
    } else {content}
    if personal {
      block(width:100%,above:0pt,below:6pt,outset:(x:gutter),inset:(top:17pt,bottom:30pt),fill:asidebg)[
        #set text(size:20pt,fill:asideink,weight:450)
        #set par(leading:0.61em)
        #if av and stock-name {place(top+left,dx:-gutter,dy:-25pt,image(bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 480 11' width='480' height='11'><path d='M0 3C77 1 140 15 223 5S378 12 480 4V11H0Z' fill='#F9F6E5'/><path d='M0 5C84 3 130 16 223 7S382 13 480 5V11H0Z' fill='#E6F5EF'/><path d='M0 6C48-1 137 14 183 7M356 8Q430 12 480 3' stroke='#FEFFF9' stroke-width='1.4' fill='none' stroke-linecap='round' stroke-linejoin='round' /></svg>"),format:"svg",width:480pt))}
        #place(bottom+left,dx:-gutter,dy:30.3pt,image(bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 480 25' width='480' height='25'><path d='M0 8C79 1 122 23 219 14C285 8 342 27 480 4V25H0Z' fill='#CEEAE2'/><path d='M0 12C80 4 140 30 224 16C304 4 358 27 480 10V25H0Z' fill='#FFFEF9'/><path d='M0 8Q39 2 109 12T242 10M297 12Q364 22 430 8' stroke='#FFFDF5' stroke-width='1.4' fill='none' stroke-linecap='round' stroke-linejoin='round' /><path d='M321 16Q367 23 396 12C407 8 398 3 395 11Q393 21 410 14L424 10M439 9Q460 5 481 6' stroke='#C69B55' stroke-width='0.95' fill='none' stroke-linecap='round' stroke-linejoin='round' /><path fill='#B8883D' transform='translate(431 9) scale(0.570)' d='M0-10Q1.5-1.5 9 0Q1.5 1.5 0 10Q-1.5 1.5-9 0Q-1.5-1.5 0-10Z'/><path fill='#74AE91' transform='translate(419 16) scale(0.265)' d='M0-10Q1.5-1.5 9 0Q1.5 1.5 0 10Q-1.5 1.5-9 0Q-1.5-1.5 0-10Z'/></svg>"),format:"svg",width:480pt))
        #grid(columns:(24pt,1fr),column-gutter:10pt,[#v(0.5pt)#image(bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 34 27' width='34' height='27'><path d='M0 11C8 4 19 18 22 8C23 4 18 2 16 5Q15 7 17 8C10 9 11 0 18 0C27 0 29 13 20 15S7 8 0 11Z' fill='#0B8977'/><path d='M0 16C9 10 14 21 30 14C27 18 15 18 20 24C22 26 26 23 23 21C28 20 28 27 22 27C13 27 20 17 0 16Z' fill='#299E89'/><path fill='#B27C2F' transform='translate(30 7) scale(0.430)' d='M0-10Q1.5-1.5 9 0Q1.5 1.5 0 10Q-1.5 1.5-9 0Q-1.5-1.5 0-10Z'/></svg>"),format:"svg",width:24pt)],aside-copy(body))
      ]
    } else {
      pull(body,depth>0)
    }
  } else if kind==block and el.has("fill") and el.fill==codebg and blocks(el.body).len()==2 {
    let pair=blocks(el.body)
    let lang=pair.first().body.children.last().body.body.child
    let rawcode=pair.last().body.child.text
    block(width:100%,radius:curv,clip:true,spacing:17pt,fill:codebg)[
      #block(width:100%,fill:codehead,inset:(x:15pt,y:7pt),spacing:0pt)[
        #text(size:15pt,weight:600,font:mono,fill:codeink)[#lang]
      ]
      #block(width:100%,spacing:0pt,inset:(x:15pt,y:13pt))[
        #set text(size:16.6pt,fill:codeink,font:mono)
        #set par(leading:0.55em)
        #layout(area=>{
          let code = text(rawcode,font:mono,ligatures:false)
          let w = measure(code,width:auto).width
          if w > area.width {text(size:(16.6pt * (area.width / w)),code)} else {code}
        })
      ]
    ]
  } else if a==b and a==15pt {
    block(width:100%,spacing:22pt)[
      #grid(columns:(1fr,17pt,1fr),align:horizon,column-gutter:12pt,
        line(length:100%,stroke:1pt+linecolor),sign(17pt),line(length:100%,stroke:1pt+linecolor))
    ]
  } else {it}
}
// Sections and prose are still supplied by the service, including its nickname highlights.
// Keep the original content for unknown report structures.
#let native-report(body) = scale(x:151%,y:151%,origin:top+left,reflow:true)[
  #set text(size:12pt,top-edge:0.84em,bottom-edge:-0.13em)
  #set par(leading:0.72em)
  #show text: it => context {
    let fs = text.size
    if fs >= 8pt and fs < 14pt { text(size:1.1em,it) } else {it}
  }
  #show regex("[a-zA-Z0-9_/-]{14,}"): part=>text(cuts(part.text,n:6))
  #block(width:100%,spacing:0pt)[#body]
]
#let clean-items(it)=parts(it).filter(c=>c.func()!=[ ].func() and c.func()!=parbreak)
#let plain(it)=if it.has("child"){it.child}else{it}
#let is-stats(row)=row.func()==grid and row.children.len()==4 and row.children.all(cell=>{
  let box=cell.body
  box.func()==block and box.has("body") and clean-items(box.body).len()==3
})
#let is-activity(it)={
  if it.func()!=block or not it.has("body"){return false}
  let items=clean-items(it.body)
  if items.len()!=5 or items.last().func()!=grid or items.last().children.len()!=24{return false}
  items.last().children.all(entry=>{
    let col=entry.body
    col.func()==stack and col.children.len()==3 and col.children.first().func()==box and col.children.at(1).func()==box and col.children.at(1).body.func()==align and col.children.at(1).body.body.func()==block
  })
}
#let report-head(title,date,row) = {
  let date=plain(date)
  let title=text(size:30pt,weight:780,fill:ink,plain(title))
  block(width:100%,spacing:0pt)[
    #context {
      let day=text(size:16pt,weight:550,fill:muted,date)
      if measure(day).width > 177pt {
        title; v(8pt); day
      } else {
        grid(columns:(1fr,auto),align:horizon,title,day)
      }
    }
    #v(20pt)
    #grid(columns:(1fr,)*4,column-gutter:7pt,..row.children.map(cell=>{
      let fields=clean-items(cell.body.body)
      let val=plain(fields.first())
      let lab=plain(fields.last())
      block(width:100%,fill:soft,radius:curv,inset:(x:5pt,y:14pt))[
        #align(center)[
          #context {
            let n=text(size:27pt,weight:750,fill:accentdeep,val)
            let span=measure(n).width
            if span > 89pt {text(size:27pt * (89pt/span),weight:750,fill:accentdeep,val)} else {n}
          }
          #v(8pt)
          #text(size:16pt,fill:muted,weight:500,lab)
        ]
      ]
    }))
  ]
}
#let activity(it)={
  let a=clean-items(it.body)
  let cols=a.last().children
  let maxcol=cols.find(c=>c.body.children.at(1).body.body.height==52pt)
  let peak=if maxcol!=none {plain(maxcol.body.children.first().body)} else {none}
  let bars=cols.enumerate().map(((i,cell))=>{
    let pieces=cell.body.children
    let rect=pieces.at(1).body.body
    let tall=rect.height * 1.52
    let key=calc.rem(i,4)==0 or i==23
    let val=plain(pieces.first().body)
    let tick=if key {plain(pieces.last())} else {[]}
    stack(dir:ttb,spacing:5pt,
      box(width:100%,height:13pt,align(center+horizon,context {
        let num=text(size:11.2pt,fill:muted,val)
        let span=measure(num).width
        if span > 16pt {text(size:11.2pt*(16pt/span),fill:muted,val)} else {num}
      })),
      box(height:82pt,width:100%,align(bottom+center,
        block(width:76%,height:tall,fill:if rect.height>=51pt {accentdeep} else {accent.transparentize(18%)},radius:(top:3pt)))),
      box(height:15pt,width:100%,align(center,text(size:12pt,fill:muted,tick))))
  })
  block(width:100%,above:20pt,below:6pt,inset:(x:1pt,y:5pt))[
    #grid(columns:(1fr,auto),align:horizon,
      text(size:20.5pt,weight:680,fill:ink,plain(a.first())),
      text(size:15pt,fill:muted)[#plain(a.at(2))#if peak!=none [ · #text(weight:650,fill:accentdeep,peak) 条]])
    #v(11pt)
    #grid(columns:(1fr,)*24,gutter:0pt,..bars)
  ]
}
#let report-cards(items)={
  let first=items.position(item=>item.func()!=v)
  if first!=none {
    let last=items.rev().position(item=>item.func()!=v)
    native-report(items.slice(first,items.len()-last).join())
  }
}
#let group-report(doc)={
  let seq=clean-items(doc)
  if seq.len() < 5 or not is-stats(seq.at(4)) or not seq.first().has("child") or not seq.at(2).has("child") {
    return native-report(doc)
  }
  report-head(seq.first(),seq.at(2),seq.at(4))
  let chart=seq.len()>6 and seq.at(5).func()==v and is-activity(seq.at(6))
  if chart {activity(seq.at(6))}
  let pending=()
  for node in seq.slice(if chart {7} else {5}){
    if node.func()==grid and node.children.len()==3 and node.children.first().body.func()==box {
      report-cards(pending)
      pending=()
      let cells=node.children
      block(width:100%,above:26pt,below:14pt)[
        #grid(columns:(24pt,auto,1fr,auto),column-gutter:10pt,align:horizon,
          sign(23pt),text(size:24.5pt,fill:ink,weight:740,plain(cells.at(1).body)),
          line(length:100%,stroke:0.85pt+linecolor),text(size:16pt,fill:muted,plain(cells.last().body)))
      ]
    } else if node.has("child") and node.child.func()==text and node.child.text.starts-with("分析消耗 ") {
      report-cards(pending)
      pending=()
      block(width:100%,above:18pt,below:0pt,
        text(size:14pt,fill:muted,node.child.text.replace(regex(" +· *$"),"")))
    } else {pending.push(node)}
  }
  report-cards(pending)
}

#let intro = (not report-mode and flow.len()>0 and flow.first().body.func()==block and flow.first().body.has("fill") and flow.first().body.fill==asidebg)
#mast()
#block(width:100%,spacing:0pt,inset:(x:gutter,top:if intro {0pt} else if small {20pt} else {26pt},bottom:if small {18pt} else {24pt}))[
  #if report-mode {
    group-report(doc)
  } else {
    show box.where(fill:accentsoft): bx=> {
      let code=bx.body
      highlight(fill:accentsoft,radius:3pt,extent:1.6pt,
        text(font:mono,fill:accentdeep,size:0.89em,if code.has("child") {code.child} else {code}))
    }
    show regex("[A-Za-z0-9_/-]{18,}"): part=>text(cuts(part.text,n:6))
    if flow.len()>0 and parts(doc).all(it=>it.func() in (block,[ ].func(),parbreak)) {
      for node in flow {handle(node)}
    } else {doc}
  }
]
#if not report-mode and ft and footer!="" and footer!=brand+"  ·  "+subtitle {
  block(width:100%,spacing:0pt,inset:(x:gutter,bottom:14pt))[
    #line(length:100%,stroke:0.85pt+linecolor)
    #v(12pt)
    #set text(size:15.5pt,fill:muted,weight:500)
    #set par(leading:0.4em)
    #show regex("[A-Za-z0-9_/-]{28,}"): part=>text(cuts(part.text))
    #if footer.starts-with("回复模型：") {
      grid(columns:(auto,1fr),column-gutter:10pt,align:(left+horizon,right+horizon),
        [#box(baseline:12%)[#sign(15pt)]#h(7pt)回复模型],
        text(weight:550,footer.trim("回复模型：",at:start)))
    } else {footer}
  ]
}
