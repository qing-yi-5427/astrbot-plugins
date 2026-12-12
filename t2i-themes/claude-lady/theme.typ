// Mobile reading edition / claude
// Self-contained AstrBot theme for astrbot-t2i-lite. All visible text stays live.
#let paper = rgb("#FFF9EF")
#let soft = rgb("#F8EEDF")
#let ink = rgb("#3F2C26")
#let muted = rgb("#795F4F")
#let linecolor = rgb("#E6D6C2")
#let accent = rgb("#BC592D")
#let accentdeep = rgb("#A34122")
#let accentsoft = rgb("#F9E4D3")
#let asidebg = rgb("#FCE9D5")
#let asideink = rgb("#663223")
#let asideaccent = rgb("#A23817")
#let quotebg = rgb("#F9EDDD")
#let quoteink = rgb("#744332")
#let quoteline = rgb("#C48762")
#let codebg = rgb("#362721")
#let codehead = rgb("#54382B")
#let codeink = rgb("#FFEEDF")
#let tableheadbg = rgb("#F4DFC8")
#let field = rgb("#FFE9CD")
#let titlecolor = rgb("#6A2B1B")
#let glint = rgb("#B65E2D")
#let motif = rgb("#B1572D")
#let inksoft = muted
#let asidelabel = asideaccent
#let canvas = paper
#let curv = 4pt
#let edition = "claude"
#let sans = ("Source Han Sans SC", "Noto Sans CJK SC", "Noto Color Emoji")
#let mono = ("DejaVu Sans Mono", "Source Han Sans SC", "Noto Color Emoji")
#let report-mode = footer.starts-with("群聊分析报告")
#let stock-name = brand == "Claude" and subtitle == ""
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
#let icon-check-dark = bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 20 20' width='20' height='20'><path stroke='#FCE9D5' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round' fill='none' d='m4.2 10.2 3.8 3.9 7.9-8.4'/></svg>")
#let icon-check = bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 20 20' width='20' height='20'><path stroke='#FFF9EF' stroke-width='2.5' stroke-linecap='round' stroke-linejoin='round' fill='none' d='m4.2 10.2 3.8 3.9 7.9-8.4'/></svg>")
#let icon-divider = bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 150 22' width='150' height='22'><path d='M1 12Q20 2 59 12C85 18 103-3 88 2S70 23 94 15Q118 7 146 10M49 16C65 17 73 9 68 5C62 2 60 11 83 17' stroke-width='1.45' stroke='#AE582A' fill='none'/><path fill='#AE582A' d='M1 12Q20 1 47 9Q17 6 1 12ZM111 11Q134 6 148 10L136 12Z'/></svg>")
#let icon-quotes = bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 28' width='32' height='28'><path fill='#B86434' d='M14 1C4 4 0 11 0 18a7.3 7.3 0 1 0 7-7c.7-3.5 3-6 8-8ZM31 1C21 4 17 11 17 18a7.3 7.3 0 1 0 7-7c.7-3.5 3-6 8-8Z'/></svg>")
#let icon-sign = bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 40 40' width='40' height='40'><g fill='#B1572D'><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(0 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(36 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(72 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(108 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(144 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(180 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(216 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(252 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(288 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(324 20 20)'/></g><circle cx='20' cy='20' r='5.5' fill='#FFF9EF'/><circle cx='20' cy='20' r='3.3' fill='#B1572D'/></svg>")
#let icon-stamp = bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 40 40' width='40' height='40'><g fill='#B65E2D'><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(0 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(36 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(72 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(108 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(144 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(180 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(216 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(252 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(288 20 20)'/><ellipse cx='20' cy='9' rx='3.8' ry='8.4' transform='rotate(324 20 20)'/></g><circle cx='20' cy='20' r='5.5' fill='#FFE9CD'/><circle cx='20' cy='20' r='3.3' fill='#B65E2D'/></svg>")
#let sign(s) = image(icon-sign,format:"svg",width:s)
#let stamp(s) = image(icon-stamp,format:"svg",width:s)

#let signature() = align(center)[
  #image(icon-stamp,format:"svg",width:25pt)
  #v(3pt)
  #text(font:"Libertinus Serif",style:"italic",size:48pt,weight:600,tracking:-0.018em,fill:titlecolor)[#brand]
  #v(6pt)
  #image(icon-divider,format:"svg",width:132pt)
]
#let left-offset = 10pt
#let logo-width = 166pt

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
    block(width:100%,inset:(x:7pt,y:14pt),spacing:21pt,stroke:(y:0.95pt+rgb("#DABFA5")))[
      #grid(columns:(24pt,1fr),column-gutter:10pt,image(icon-quotes,format:"svg",width:24pt),body)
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
        #if av and stock-name {place(top+left,dx:-gutter,dy:-25pt,image(bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 480 11' width='480' height='11'><path d='M0 5Q50 6 116 5T243 6T382 5T480 6V11H0Z' fill='#F9DAAE'/><path d='M0 7H480V11H0Z' fill='#FCE9D5'/><path d='M0 5H480' stroke='#C58F55' stroke-width='0.75' fill='none' stroke-linecap='round' stroke-linejoin='round' /><path d='M0 7H480' stroke='#FFFAE6' stroke-width='1.1' fill='none' stroke-linecap='round' stroke-linejoin='round' /></svg>"),format:"svg",width:480pt))}
        #place(bottom+left,dx:-gutter,dy:30.3pt,image(bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 480 25' width='480' height='25'><path d='M0 10Q12 15 37 15H165Q188 15 211 12C225 10 227 19 240 19S255 10 269 12Q292 15 315 15H443Q468 15 480 10V25H0Z' fill='#FFF9EF'/><path d='M0 10Q12 15 37 15H165Q188 15 211 12C225 10 227 19 240 19S255 10 269 12Q292 15 315 15H443Q468 15 480 10' stroke='#C99056' stroke-width='0.95' fill='none' stroke-linecap='round' stroke-linejoin='round' /><path d='M180 14C206 13 218 5 229 12C222 4 218 10 229 12M300 14C274 13 262 5 251 12C258 4 262 10 251 12' stroke='#B66A3C' stroke-width='1.05' fill='none' stroke-linecap='round' stroke-linejoin='round' /><ellipse fill='#B56634' cx='240' cy='5.5' rx='1.55' ry='3.5' transform='rotate(0 240 10)'/><ellipse fill='#B56634' cx='240' cy='5.5' rx='1.55' ry='3.5' transform='rotate(45 240 10)'/><ellipse fill='#B56634' cx='240' cy='5.5' rx='1.55' ry='3.5' transform='rotate(90 240 10)'/><ellipse fill='#B56634' cx='240' cy='5.5' rx='1.55' ry='3.5' transform='rotate(135 240 10)'/><ellipse fill='#B56634' cx='240' cy='5.5' rx='1.55' ry='3.5' transform='rotate(180 240 10)'/><ellipse fill='#B56634' cx='240' cy='5.5' rx='1.55' ry='3.5' transform='rotate(225 240 10)'/><ellipse fill='#B56634' cx='240' cy='5.5' rx='1.55' ry='3.5' transform='rotate(270 240 10)'/><ellipse fill='#B56634' cx='240' cy='5.5' rx='1.55' ry='3.5' transform='rotate(315 240 10)'/><circle cx='240' cy='10' r='2.15' fill='#FFE5A4'/><path d='M34 12.65l2.35 2.35 -2.35 2.35 -2.35 -2.35Z' fill='#B9683B'/><path d='M446 12.65l2.35 2.35 -2.35 2.35 -2.35 -2.35Z' fill='#B9683B'/></svg>"),format:"svg",width:480pt))
        #grid(columns:(24pt,1fr),column-gutter:10pt,[#v(.2pt)#image(bytes("<svg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 32 27' width='32' height='27'><path d='M4 23L8 11Q13 10 19 4L25 10Q19 16 18 21L5 25L12.5 17.3A2.6 2.6 0 1 0 11 16Z' fill='#A34C25'/><path d='M20 2L23 0L29 6L27 9Z' fill='#D89948'/><path d='M2 25Q5 22 11 25T25 24' stroke='#984524' stroke-width='1.5' fill='none' stroke-linecap='round' stroke-linejoin='round' /><path fill='#C28437' transform='translate(5 6) scale(0.400)' d='M0-10Q1.5-1.5 9 0Q1.5 1.5 0 10Q-1.5 1.5-9 0Q-1.5-1.5 0-10Z'/></svg>"),format:"svg",width:24pt)],aside-copy(body))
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
