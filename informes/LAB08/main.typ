// ==============================================================================
// PLANTILLA DE INFORME DE LABORATORIO (TYPST) - EPIS UNSA
// Configuración global del documento, estética Catppuccin Latte y tipografía
// ==============================================================================

#import "palette.typ": *
#import "components.typ": *

// ------------------------------------------------------------------------------
// VARIABLES DE CONFIGURACIÓN DEL INFORME
// ------------------------------------------------------------------------------
#let itemCourse = "Gestión de Proyectos de Software"
#let itemTheme = "Plan de Gestión de la Calidad"
#let itemPracticeNumber = "08"
#let itemAcademic = "2026 - B"
#let itemSemester = "VIII"
#let itemDate = "02 / 12 / 2026"
#let itemHour = "23:59 PM"

#let itemStudents = (
  "Alvarez Choque Miguel Angel",
  "Arce Mayhua Leonardo Ruben",
  "Huayhua Hillpa Yourdyy Yossimar",
  "Mollo Chuquicaña Dolly Yadhira",
)

#let itemTeachers = (
  "Mg. Diego Iquira Becerra",
)

// Datos institucionales
#let itemUniversity = "Universidad Nacional de San Agustín de Arequipa"
#let itemFaculty = "Facultad de Ingeniería de Producción y Servicios"
#let itemSchool = "Escuela Profesional de Ingeniería de Sistemas"
#let itemCode = "GUIA-PRLD-001"
#let itemApproval = "2022/03/01"
#let itemFormat = "Guía de Práctica de Laboratorio / Talleres / Centros de Simulación"

// ------------------------------------------------------------------------------
// DEFINICIÓN DE COLORES INSTITUCIONALES Y BASE
// ------------------------------------------------------------------------------
#let tableBackground = rgb(204, 0, 0)       // Rojo institucional UNSA
#let grayA = rgb(247, 247, 247)             // Gris claro para celdas institucionales
#let codeBackground = latte.mantle          // Fondo suave Catppuccin Latte para código

// ------------------------------------------------------------------------------
// FUENTES TIPOGRÁFICAS
// ------------------------------------------------------------------------------
#let fontInstitutional = "DaddyTimeMono Nerd Font"//"Yusei Magic"
#let fontMain = (
  "DaddyTimeMono Nerd Font",
  "DaddyTimeMono Nerd Font Propo",
  "DaddyTimeMono Nerd Font Mono",
)

// ------------------------------------------------------------------------------
// ENCABEZADO INSTITUCIONAL (MEMBRETE SUPERIOR) - YUSEI MAGIC
// ------------------------------------------------------------------------------
#let docHeader = context {
  set text(size: 7.5pt, font: fontInstitutional, fill: black)
  show strong: it => text(fill: black, weight: "bold")[#it.body]
  table(
    columns: (3.9cm, 1fr, 3.9cm),
    stroke: 0.5pt + black,
    align: center + horizon,
    inset: (x: 4pt, y: 3.5pt),

    // Fila 1: Logo EPIS | Institución | Logo ABET
    image("img/logo_episunsa.png", height: 1.15cm),
    table.cell(fill: grayA)[
      #strong(itemUniversity) \
      #strong(itemFaculty) \
      #strong(itemSchool)
    ],
    image("img/logo_abet.png", height: 1.05cm),

    // Fila 2: Formato
    table.cell(colspan: 3)[
      #strong("Formato: ") #itemFormat
    ],

    // Fila 3: Aprobación | Código | Página
    table.cell(fill: grayA)[
      #strong("Aprobación: ") #itemApproval
    ],
    [
      #strong("Código: ") #itemCode
    ],
    table.cell(fill: grayA)[
      #strong("Página: ") #counter(page).display("1")
    ],
  )
}

// ------------------------------------------------------------------------------
// CONFIGURACIÓN DE PÁGINA Y TIPOGRAFÍA
// ------------------------------------------------------------------------------
#set page(
  paper: "a4",
  fill: white,
  margin: (top: 4.6cm, bottom: 2.5cm, left: 2.3cm, right: 2.3cm),
  header-ascent: 18%,
  header: docHeader,
)

#set text(
  font: fontMain,
  size: 10pt,
  fill: latte.text,
  lang: "es",
  region: "PE",
)

#set par(
  justify: false,
  leading: 0.42em,
  spacing: 0.75em,
)

// ------------------------------------------------------------------------------
// ADAPTACIONES PARA DADDYTIMEMONO (SIN BOLD NI ITALIC) Y ESTILO CATPPUCCIN
// ------------------------------------------------------------------------------

// Sustitución de negrita con latte.mauve y tamaño destacado
#show strong: it => text(fill: latte.mauve, size: 1.04em)[#it.body]

// Sustitución de cursiva con tono sapphire distintivo
#show emph: it => text(fill: latte.sapphire)[#it.body]

// Enlaces con acento Blue y subrayado
#show link: it => underline(stroke: 0.8pt + latte.blue)[#text(fill: latte.blue)[#it]]

// Marcadores de listas con acento Catppuccin Lavender y glifo Nerd Font
#set list(
  marker: text(fill: latte.lavender, size: 8pt)[],
  spacing: 0.9em,
)

// Enumeraciones con numeración en Mauve
#set enum(
  numbering: n => text(fill: latte.mauve)[#n.],
  spacing: 0.9em,
)

// Líneas divisorias horizontales tenues con surface0
#show line: set line(stroke: 0.8pt + latte.surface0)

// Formato de código en línea (inline raw)
#show raw.where(block: false): it => box(
  fill: latte.mantle,
  inset: (x: 4pt, y: 1.5pt),
  outset: (y: 1.5pt),
  radius: 3pt,
  stroke: 0.5pt + latte.surface0,
  text(fill: latte.maroon, size: 0.9em, it)
)

// Formato de código fuente en bloque estilo ventana terminal macOS
#show raw.where(block: true): it => context {
  let isNested = inCodeBlockState.get()
  let innerTable = table(
    columns: (auto, 1fr),
    stroke: none,
    inset: (x: 4pt, y: 1.5pt),
    align: (right, left),
    ..it.lines.enumerate().map(((i, line)) => (
      text(fill: latte.overlay1, size: 7.5pt)[#(i + 1)],
      line
    )).flatten()
  )

  if isNested {
    // Si ya estamos dentro de un code-block con ventana personalizada, solo mostramos las líneas
    innerTable
  } else {
    // Si es un bloque raw normal en Markdown, creamos la ventana terminal completa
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
              align: (horizon, left + horizon, horizon),
              gutter: 8pt,
              box(grid(
                columns: (auto, auto, auto),
                gutter: 3pt,
                circle(radius: 3pt, fill: latte.red),
                circle(radius: 3pt, fill: latte.yellow),
                circle(radius: 3pt, fill: latte.green),
              )),
              if it.lang != none {
                box(
                  fill: white,
                  radius: 3pt,
                  inset: (x: 5pt, y: 1.5pt),
                  stroke: 0.5pt + latte.surface0,
                  text(size: 7.5pt, fill: latte.blue)[#it.lang]
                )
              } else { none },
              none
            )
          ]
        )
        #pad(top: 2.5pt, bottom: 4.5pt, left: 8pt, right: 8pt)[
          #innerTable
        ]
      ]
    )
  }
}

// ------------------------------------------------------------------------------
// ENCABEZADOS (JERARQUÍA Y SERIEDAD INSTITUCIONAL)
// ------------------------------------------------------------------------------

// Encabezados nivel 1: Cajas rojas institucionales formales (SOLUCIÓN Y RESULTADOS, etc.)
#show heading.where(level: 1): it => {
  v(0.1em)
  block(
    width: 100%,
    stroke: 0.5pt + black,
    fill: tableBackground,
    radius: 0pt,
    inset: (y: 5pt, x: 8pt),
    align(center)[
      #text(fill: white, size: 13pt)[#it.body]
    ]
  )
  v(0.01em)
}

// Encabezados nivel 2: Numeración romana (I. EJERCICIOS RESUELTOS, II. CUESTIONARIO, III. CONCLUSIONES)
#set heading(numbering: (..nums) => {
  let pos = nums.pos()
  if pos.len() == 2 {
    numbering("I.", pos.at(1))
  } else if pos.len() > 2 {
    numbering("I.1", ..pos.slice(1))
  }
})

#show heading.where(level: 2): it => {
  v(0.1em)
  [
    #if it.numbering != none {
      text(fill: latte.mauve, size: 11pt)[#counter(heading).display(it.numbering)]
      h(0.5em)
    }
    #text(fill: latte.text, size: 11pt)[#it.body]
  ]
  v(0.2em)
}

// Encabezados nivel 3
#show heading.where(level: 3): it => {
  v(0.5em)
  [
    #if it.numbering != none {
      text(fill: latte.sapphire, size: 10.5pt)[#counter(heading).display(it.numbering)]
      h(0.4em)
    }
    #text(fill: latte.text, size: 10.5pt)[#it.body]
  ]
  v(0.2em)
}

// ------------------------------------------------------------------------------
// TABLA DE INFORMACIÓN BÁSICA (PRIMERA PÁGINA) - YUSEI MAGIC
// ------------------------------------------------------------------------------
#align(center)[
  #v(0.1cm)
  #text(font: fontInstitutional, size: 15pt, fill: black, weight: "bold")[INFORME DE LABORATORIO]
  #v(0.2cm)
]

#let basicInfoTable = {
  set text(size: 9pt, font: fontInstitutional, fill: black, hyphenate: false)
  show strong: it => text(fill: black, weight: "bold")[#it.body]
  table(
    columns: (2.9cm, 1fr, 2.8cm, 1fr, 2.6cm, 1fr),
    stroke: 0.5pt + black,
    inset: (x: 5pt, y: 4.5pt),
    align: horizon,

    // Banner
    table.cell(colspan: 6, fill: tableBackground, align: center + horizon)[
      #text(fill: white, weight: "bold", size: 10pt)[INFORMACION BASICA]
    ],

    // Asignatura
    table.cell(fill: grayA)[#strong("ASIGNATURA:")],
    table.cell(colspan: 5)[#itemCourse],

    // Titulo de la practica
    table.cell(fill: grayA)[#strong("TITULO DE LA\nPRACTICA:")],
    table.cell(colspan: 5)[#itemTheme],

    // Numero practica | Año | Semestre
    table.cell(fill: grayA)[#strong("NUMERO DE LA\nPRACTICA:")],
    [#itemPracticeNumber],
    table.cell(fill: grayA)[#strong("AÑO LECTIVO:")],
    [#itemAcademic],
    table.cell(fill: grayA)[#strong("N° SEMESTRE:")],
    [#itemSemester],

    // Fecha presentacion | Hora presentacion
    table.cell(fill: grayA)[#strong("FECHA DE\nPRESENTACION:")],
    [#itemDate],
    table.cell(fill: grayA)[#strong("HORA DE\nPRESENTACION:")],
    table.cell(colspan: 3)[#itemHour],

    // Integrantes | Nota
    table.cell(colspan: 4, align: top + left)[
      #v(2pt)
      #text(weight: "bold")[INTEGRANTE (s):]
      #list(
        marker: [▪],
        tight: true,
        ..itemStudents
      )
      #v(2pt)
    ],
    table.cell(fill: grayA, align: center + horizon)[#strong("NOTA:")],
    table.cell(align: center + horizon)[],

    // Docentes
    table.cell(colspan: 6, align: top + left)[
      #v(2pt)
      #text(weight: "bold")[DOCENTE (s):]
      #list(
        marker: [▪],
        tight: true,
        ..itemTeachers
      )
      #v(2pt)
    ],
  )
}

#basicInfoTable

// ------------------------------------------------------------------------------
// IMPORTACIÓN DEL CUERPO DEL INFORME
// ------------------------------------------------------------------------------
#include "content.typ"
