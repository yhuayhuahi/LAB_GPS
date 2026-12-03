// ==============================================================================
// COMPONENTES VISUALES PARA INFORME DE LABORATORIO (TYPST)
// Estilo Catppuccin Latte + Tipografía DaddyTimeMono Nerd Font
// ==============================================================================

#import "palette.typ": *

// Variable de estado para evitar anidación de ventanas de código
#let inCodeBlockState = state("in-code-block", false)

// ------------------------------------------------------------------------------
// CAJAS SEMÁNTICAS (CALLOUTS)
// ------------------------------------------------------------------------------
#let callout(
  title: none,
  icon: none,
  fill: latte.mantle,
  stroke: latte.lavender,
  text-color: latte.text,
  body,
) = {
  block(
    width: 100%,
    fill: fill,
    stroke: (left: 3.5pt + stroke, rest: 0.8pt + latte.surface0),
    radius: (right: 5pt),
    inset: (x: 11pt, y: 8pt),
    breakable: false,
    [
      #if title != none [
        #block(below: 5pt)[
          #if icon != none [
            #text(fill: stroke, size: 10.5pt)[#icon]
            #h(5pt)
          ]
          #text(fill: stroke, size: 10.5pt)[#upper(title)]
        ]
      ]
      #set text(fill: text-color, size: 9.5pt)
      #body
    ]
  )
}

#let info-box(title: "INFORMACIÓN", icon: "󰋽", body) = callout(
  title: title,
  icon: icon,
  fill: rgb("#f0f6fe"),
  stroke: latte.blue,
  body
)

#let tip-box(title: "CONSEJO / BUENA PRÁCTICA", icon: "󰌠", body) = callout(
  title: title,
  icon: icon,
  fill: rgb("#f0f8f4"),
  stroke: latte.green,
  body
)

#let note-box(title: "NOTA TÉCNICA", icon: "󰈙", body) = callout(
  title: title,
  icon: icon,
  fill: latte.mantle,
  stroke: latte.mauve,
  body
)

// ------------------------------------------------------------------------------
// TARJETA DE PROCESO / PASOS SECUENCIALES (STEP CARD)
// ------------------------------------------------------------------------------
#let step-card(
  number: 1,
  title: "Paso",
  desc: none,
  color: latte.lavender,
) = {
  block(
    width: 100%,
    fill: latte.mantle,
    stroke: 0.8pt + latte.surface0,
    radius: 6pt,
    inset: 10pt,
    [
      #grid(
        columns: (auto, 1fr),
        gutter: 8pt,
        align: horizon,
        box(
          fill: color,
          radius: 4pt,
          inset: (x: 7pt, y: 3pt),
          text(fill: white, size: 10pt)[#number]
        ),
        [
          #text(size: 10.5pt, fill: latte.text)[#title]
        ]
      )
      #if desc != none [
        #v(4pt)
        #text(size: 9.5pt, fill: latte.subtext0)[#desc]
      ]
    ]
  )
}

// ------------------------------------------------------------------------------
// BLOQUE DE CÓDIGO CON CABECERA DE VENTANA (CODE BLOCK CON NOMBRE DE ARCHIVO)
// ------------------------------------------------------------------------------
#let code-block(
  code,
  lang: none,
  filename: none,
) = {
  let detected-lang = if lang != none {
    lang
  } else if type(code) == content and code.has("lang") {
    code.lang
  } else {
    none
  }

  block(
    width: 100%,
    stroke: 0.8pt + latte.surface0,
    radius: 6pt,
    fill: latte.mantle,
    clip: true,
    breakable: false,
    [
      #block(
        width: 100%,
        fill: latte.crust,
        inset: (x: 8pt, y: 4.5pt),
        stroke: (bottom: 0.8pt + latte.surface0),
        [
          #grid(
            columns: (auto, 1fr, auto),
            align: (horizon, center + horizon, horizon),
            gutter: 8pt,
            box(grid(
              columns: (auto, auto, auto),
              gutter: 3pt,
              circle(radius: 3pt, fill: latte.red),
              circle(radius: 3pt, fill: latte.yellow),
              circle(radius: 3pt, fill: latte.green),
            )),
            if filename != none {
              text(size: 8.5pt, fill: latte.subtext1)[#filename]
            } else { none },
            if detected-lang != none {
              box(
                fill: white,
                radius: 3pt,
                inset: (x: 5pt, y: 1.5pt),
                stroke: 0.5pt + latte.surface0,
                text(size: 7.5pt, fill: latte.blue)[#detected-lang]
              )
            } else { none }
          )
        ]
      )
      #pad(top: 2.5pt, bottom: 4.5pt, left: 8pt, right: 8pt)[
        #set text(size: 9.5pt)
        #inCodeBlockState.update(true)
        #code
        #inCodeBlockState.update(false)
      ]
    ]
  )
}

// ------------------------------------------------------------------------------
// TABLA ESTILIZADA EN FORMATO CATPPUCCIN LATTE
// ------------------------------------------------------------------------------
#let latte-table(
  columns: (1fr, 1fr),
  headers: (),
  rows: (),
) = {
  table(
    columns: columns,
    stroke: 0.6pt + latte.surface1,
    fill: (col, row) => if row == 0 {
      latte.crust
    } else {
      white
    },
    inset: (x: 8pt, y: 6pt),
    align: (col, row) => if row == 0 {
      center + horizon
    } else {
      left + horizon
    },
    ..headers.map(h => text(fill: latte.mauve, size: 9.5pt)[#h]),
    ..rows.flatten().map(cell => text(size: 9pt, fill: latte.text)[#cell]),
  )
}

// ------------------------------------------------------------------------------
// DISTRIBUCIÓN EN 2 Y 3 COLUMNAS
// ------------------------------------------------------------------------------
#let columns-2(left, right, ratio: (1fr, 1fr), gutter: 12pt) = {
  grid(
    columns: ratio,
    gutter: gutter,
    left,
    right,
  )
}

#let columns-3(col1, col2, col3, gutter: 10pt) = {
  grid(
    columns: (1fr, 1fr, 1fr),
    gutter: gutter,
    col1,
    col2,
    col3,
  )
}

// ------------------------------------------------------------------------------
// COMPARATIVA PROS Y CONTRAS
// ------------------------------------------------------------------------------
#let pro-con(pros: (), cons: ()) = {
  columns-2(
    block(
      width: 100%,
      fill: rgb("#f0f8f4"),
      stroke: (left: 3.5pt + latte.green, rest: 0.8pt + latte.surface0),
      radius: (right: 5pt),
      inset: 10pt,
      [
        #text(fill: latte.green, size: 10pt)[󰄳 VENTAJAS]
        #v(4pt)
        #list(..pros.map(p => text(size: 9.5pt, fill: latte.text)[#p]))
      ]
    ),
    block(
      width: 100%,
      fill: rgb("#fef3f4"),
      stroke: (left: 3.5pt + latte.red, rest: 0.8pt + latte.surface0),
      radius: (right: 5pt),
      inset: 10pt,
      [
        #text(fill: latte.red, size: 10pt)[󰅚 DESVENTAJAS]
        #v(4pt)
        #list(..cons.map(c => text(size: 9.5pt, fill: latte.text)[#c]))
      ]
    ),
  )
}
