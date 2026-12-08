// Proyecto Integrador Intermedio II — UNIFRANZ El Alto
// Formato alineado a Norma APA 7.ª edición y Guía Oficial UNIFRANZ

#import "config/apa-setup.typ": *
#import "config/formato.typ": *

#show: doc => apa-config(doc)

// ============================================================================
// PÁGINAS PRELIMINARES
// ============================================================================

// Portada (sin número de página)
#set page(numbering: none)
#include "preliminares/portada.typ"

// Numeración romana superior derecha según norma APA 7 / UNIFRANZ
#set page(numbering: "i", number-align: right + top)
#counter(page).update(1)

// Declaración Jurada de Autenticidad y Responsabilidad
#include "preliminares/declaracionJurada.typ"
#pagebreak()

// Dedicatoria
#include "preliminares/dedicatoria.typ"
#pagebreak()

// Agradecimientos
#include "preliminares/agradecimientos.typ"
#pagebreak()

// Resumen y Palabras Clave
#include "preliminares/resumen.typ"
#pagebreak()
#include "preliminares/palabras_clave.typ"
#pagebreak()

// Abstract y Keywords
#include "preliminares/abstract.typ"
#pagebreak()
#include "preliminares/keywords.typ"
#pagebreak()

// Índice General
#outline(title: [ÍNDICE GENERAL], indent: 1.5em, depth: 3)
#pagebreak()

// Índice de Figuras
#outline(title: [ÍNDICE DE FIGURAS], target: figure.where(kind: image))
#pagebreak()

// Índice de Tablas
#outline(title: [ÍNDICE DE TABLAS], target: figure.where(kind: table))
#pagebreak()

// ============================================================================
// CUERPO DEL DOCUMENTO (Numeración arábiga superior derecha desde 1)
// ============================================================================
#set page(numbering: "1", number-align: right + top)
#counter(page).update(1)

// CAPÍTULO I: GENERALIDADES
#include "capitulo1/capitulo1.typ"
#pagebreak()

// CAPÍTULO II: MARCO TEÓRICO
#include "capitulo4/capitulo4.typ"
#pagebreak()

// CAPÍTULO III: MARCO PRÁCTICO
#include "capitulo7/capitulo7.typ"
#pagebreak()

// CAPÍTULO IV: FACTIBILIDAD TÉCNICA, ECONÓMICA Y SOCIAL
#include "capitulo6/capitulo6.typ"
#pagebreak()

// CAPÍTULO V: CONCLUSIONES Y RECOMENDACIONES
#include "capitulo8/capitulo8.typ"
#pagebreak()

// ============================================================================
// REFERENCIAS BIBLIOGRÁFICAS (APA 7.ª EDICIÓN)
// ============================================================================
#include "referencias/bibliografia.typ"
#pagebreak()

// ============================================================================
// ANEXOS
// ============================================================================
#include "anexos/anexos.typ"
