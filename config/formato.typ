// Formato y utilidades visuales sobrias (Norma APA 7 / UNIFRANZ)

// Portada de capítulo estilo oficial UNIFRANZ (grande, centrada, sin partición de palabras)
#let portada-capitulo(encabezado, titulo) = {
  set page(numbering: none)
  place(top, hide[= #encabezado #titulo])
  align(center + horizon)[
    #set par(justify: false, first-line-indent: 0pt, leading: 1.05em)
    #set text(fill: black, hyphenate: false)
    #text(size: 34pt, weight: "bold")[#encabezado]
    #v(1.2em)
    #text(size: 24pt, weight: "bold")[#titulo]
  ]
  pagebreak()
}

// Nota de fuente debajo de figuras y tablas (APA 7)
#let fuente(texto) = {
  v(-0.25em)
  par(first-line-indent: 0pt, justify: false, leading: 0.65em)[
    #text(size: 9.5pt, fill: black)[
      #emph[Fuente:] #texto
    ]
  ]
  v(0.75em)
}

// Regla horizontal APA 7 para tablas (solo líneas horizontales: superior, bajo encabezado, inferior)
#let apa-stroke(x, y) = (
  top: if y == 0 { 1pt + black } else if y == 1 { 0.6pt + black } else { 0.25pt + luma(215) },
  bottom: 0.8pt + black,
  left: none,
  right: none,
)

// Bloque de código técnico sobrio en escala de grises
#let codigo(contenido) = {
  block(
    fill: luma(248),
    stroke: (left: 1.5pt + luma(140), top: 0.4pt + luma(210), bottom: 0.4pt + luma(210), right: 0.4pt + luma(210)),
    inset: 8pt,
    width: 100%,
    breakable: true,
  )[
    #set par(first-line-indent: 0pt, justify: false, leading: 0.55em)
    #set text(font: "DejaVu Sans Mono", size: 8pt, fill: black, hyphenate: false)
    #contenido
  ]
}

// Nota al pie estilo APA 7
#let nota-pie(contenido) = {
  par(first-line-indent: 0pt, justify: false, leading: 0.65em)[
    #text(size: 9.5pt, fill: black)[
      #emph[Nota.] #contenido
    ]
  ]
}
