// Archivo principal del proyecto
// Formato alineado a la Estructura Oficial de Proyecto de Grado - UNIFRANZ

#import "config/apa-setup.typ": *
#import "config/formato.typ": *

#set page(paper: "us-letter", numbering: none)

// PORTADA
#include "preliminares/portada.typ"

#set page(
  paper: "us-letter",
  numbering: "i",
  number-align: center + bottom,
)
#counter(page).update(1)

#show: apa-config

#include "preliminares/declaracionJurada.typ"
#pagebreak()

// Páginas preliminares
#include "preliminares/dedicatoria.typ"
#pagebreak()
#include "preliminares/agradecimientos.typ"
#pagebreak()
#include "preliminares/resumen.typ"
#pagebreak()
#include "preliminares/palabras_clave.typ"
#pagebreak()
#include "preliminares/abstract.typ"
#pagebreak()
#include "preliminares/keywords.typ"
#pagebreak()

// ÍNDICE GENERAL
#outline(
  title: [Índice General],
  indent: auto,
)
#pagebreak()

// ÍNDICE DE FIGURAS
#outline(
  title: [Índice de Figuras],
  target: figure.where(kind: image),
)
#pagebreak()

// ÍNDICE DE TABLAS
#outline(
  title: [Índice de Tablas],
  target: figure.where(kind: table),
)
#pagebreak()

#set page(
  paper: "us-letter",
  numbering: "1",
  number-align: right + top,
)
#counter(page).update(1)
#counter(heading).update(0)

// I. CAPÍTULO I: GENERALIDADES
#include "capitulo1/capitulo1.typ"
#pagebreak()

// II. CAPÍTULO II: MARCO TEÓRICO
#include "capitulo4/capitulo4.typ"
#pagebreak()

// III. CAPÍTULO III: MARCO PRÁCTICO
#include "capitulo7/capitulo7.typ"
#pagebreak()

// IV. CAPÍTULO IV: FACTIBILIDAD TÉCNICA, ECONÓMICA Y SOCIAL
#include "capitulo6/capitulo6.typ"
#pagebreak()

// V. CAPÍTULO V: CONCLUSIONES Y RECOMENDACIONES
#include "capitulo8/capitulo8.typ"
#pagebreak()

// BIBLIOGRAFÍA (FORMATO APA 7.ª EDICIÓN)
#include "referencias/bibliografia.typ"
#pagebreak()

// ANEXOS (A AL I)
#include "anexos/anexos.typ"
