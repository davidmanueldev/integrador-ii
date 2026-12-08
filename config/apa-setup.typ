// Configuración estricta APA 7.ª Edición para Typst
// Alineada al formato oficial UNIFRANZ El Alto (Arial/Liberation Sans, doble espacio, sin partición)

#let apa-config(doc) = {
  // 1. Página tamaño carta, márgenes APA 7 / UNIFRANZ (3 cm izq. para empaste, 2.54 cm resto)
  set page(
    paper: "us-letter",
    margin: (
      top: 2.54cm,
      bottom: 2.54cm,
      left: 3cm,
      right: 2.54cm,
    ),
  )

  // 2. Tipografía APA 7: Arial (Liberation Sans), 11 pt, negro, SIN partición de palabras (Sec. 2.23)
  set text(
    font: "Liberation Sans",
    size: 11pt,
    fill: black,
    lang: "es",
    region: "BO",
    hyphenate: false,
  )

  // 3. Doble espacio real APA 7 (leading 1.45em ≈ doble espacio Word) y sangría 1.27 cm en TODOS los párrafos
  set par(
    leading: 1.45em,
    spacing: 1.75em,
    justify: true,
    first-line-indent: (amount: 1.27cm, all: true),
  )

  // Listas con espaciado limpio coherente con APA 7
  set list(indent: 1.27cm, spacing: 1.1em)
  set enum(indent: 1.27cm, spacing: 1.1em)

  // 4. Reglas APA 7 para Tablas y Figuras: título ARRIBA a la izquierda, interlineado sencillo en celdas
  set figure(supplement: "Figura", gap: 0.7em)
  show figure: set figure.caption(position: top)
  show figure.where(kind: table): set figure(supplement: "Tabla")
  show figure.where(kind: table): set block(breakable: true)

  show table: set par(justify: false, first-line-indent: 0pt, leading: 0.75em, spacing: 0.75em)
  show table: set text(size: 9pt, fill: black, hyphenate: false)

  show figure.caption: it => {
    set par(first-line-indent: 0pt, justify: false, leading: 0.85em, spacing: 0.85em)
    set text(size: 10.5pt, fill: black, hyphenate: false)
    block(sticky: true, width: 100%, above: 1.2em, below: 0.6em)[
      #align(left)[
        *#it.supplement #context it.counter.display(it.numbering)*\
        #emph(it.body)
      ]
    ]
  }

  // 5. Numeración decimal jerárquica UNIFRANZ (1.1, 1.2, 1.2.1, 1.2.1.1...)
  set heading(numbering: (..nums) => {
    let n = nums.pos()
    if n.len() == 1 {
      return none
    } else if n.len() == 2 {
      return numbering("1.1", n.at(0), n.at(1))
    } else if n.len() == 3 {
      return numbering("1.1.1", n.at(0), n.at(1), n.at(2))
    } else {
      return numbering("1.1.1.1", ..n)
    }
  })

  // Encabezados APA 7 exactos con aire generoso arriba y abajo
  show heading: set par(first-line-indent: 0pt, justify: false, leading: 1.1em)
  show heading: set text(fill: black, hyphenate: false)

  // Nivel 1: Centrado, Negrita, 12 pt
  show heading.where(level: 1): it => {
    set align(center)
    set text(weight: "bold", size: 12pt)
    block(sticky: true, above: 2.4em, below: 2.0em)[#it.body]
  }

  // Nivel 2 (ej. 1.2 Antecedentes): Izquierda, Negrita, 11.5 pt
  show heading.where(level: 2): it => {
    set text(weight: "bold", size: 11.5pt)
    block(sticky: true, above: 2.4em, below: 1.8em)[
      #if it.numbering != none {
        counter(heading).display()
        h(0.8em)
      }
      #it.body
    ]
  }

  // Nivel 3 (ej. 1.2.1 Antecedentes Institucionales): Izquierda, Negrita y Cursiva, 11 pt
  show heading.where(level: 3): it => {
    set text(weight: "bold", style: "italic", size: 11pt)
    block(sticky: true, above: 2.2em, below: 1.6em)[
      #if it.numbering != none {
        counter(heading).display()
        h(0.8em)
      }
      #it.body
    ]
  }

  // Nivel 4 (ej. 1.2.2.1 Misión): Sangría 1.27 cm, Negrita, 11 pt (APA 7 Nivel 4)
  show heading.where(level: 4): it => {
    set text(weight: "bold", size: 11pt)
    block(sticky: true, above: 2.0em, below: 1.5em)[
      #h(1.27cm)
      #if it.numbering != none {
        counter(heading).display()
        h(0.6em)
      }
      #it.body
    ]
  }

  // Índices con interlineado compacto limpio (no doble espacio en TOC)
  show outline: it => {
    set par(leading: 0.75em, spacing: 0.75em, first-line-indent: 0pt)
    set text(size: 10.5pt)
    it
  }

  // Bibliografía APA 7 con sangría francesa (hanging indent 1.27 cm) y doble espacio
  show bibliography: it => {
    set par(leading: 1.35em, spacing: 1.35em, justify: false)
    it
  }

  doc
}

// Helpers para citas APA manuales si se requieren
#let cite-apa(author, year) = [(#author, #year)]
#let cite-apa-page(author, year, page) = [(#author, #year, p. #page)]
#let reference-apa(authors, year, title, source) = [#authors (#year). #emph[#title]. #source.]
