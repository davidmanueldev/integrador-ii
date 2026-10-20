// Cronograma de Actividades del Proyecto
// Formato estandarizado según GUIA_PROYECTO_INTEGRADOR_UNIFRANZ.md
// Sistema Web de Gestión de Reservaciones, Pedidos y Punto de Venta
// con Integración de Red Enlace, IA Generativa y Analítica de Demanda - Restaurante Bambú

= CRONOGRAMA DE ACTIVIDADES

El cronograma para la implementación del *Sistema Web de Gestión de Reservaciones, Pedidos y Punto de Venta con Integración de Red Enlace, IA Generativa y Analítica de Demanda para el Restaurante Bambú* comprende un horizonte temporal de *14 semanas (99 días calendario)*, del *01/09/2025 al 08/12/2025*. Se ejecuta bajo metodología ágil *Scrum* con iteraciones quincenales, bajo la responsabilidad del postulante *David Manuel Mamani Huanca* y la supervisión del tutor *Ing. Juan Gabriel Lazcano Balanza*.

#v(0.3em)

== Plan de Actividades y Asignación de Responsabilidades

#figure(
  table(
    columns: (0.7cm, 1fr, 1.75cm, 1.45cm, 1.45cm, 1.35cm, 1.9cm),
    inset: (x: 3pt, y: 2.8pt),
    stroke: (x, y) => if y == 0 { 0.8pt + rgb("#1a237e") } else { 0.3pt + rgb("#cfd8dc") },
    align: (col, row) => {
      if row == 0 { center + horizon }
      else if col == 0 { center + horizon }
      else if col == 1 { left + horizon }
      else if col == 2 { left + horizon }
      else { center + horizon }
    },
    table.header(
      table.cell(fill: rgb("#1a237e"))[#text(fill: white, weight: "bold", size: 6.8pt)[N.º]],
      table.cell(fill: rgb("#1a237e"))[#text(fill: white, weight: "bold", size: 6.8pt)[Fase / Actividad]],
      table.cell(fill: rgb("#1a237e"))[#text(fill: white, weight: "bold", size: 6.8pt)[Responsable]],
      table.cell(fill: rgb("#1a237e"))[#text(fill: white, weight: "bold", size: 6.8pt)[Inicio]],
      table.cell(fill: rgb("#1a237e"))[#text(fill: white, weight: "bold", size: 6.8pt)[Fin]],
      table.cell(fill: rgb("#1a237e"))[#text(fill: white, weight: "bold", size: 6.8pt)[Duración]],
      table.cell(fill: rgb("#1a237e"))[#text(fill: white, weight: "bold", size: 6.8pt)[Estado]],
    ),

    // FASE 1
    table.cell(colspan: 7, fill: rgb("#e3f2fd"), align: left + horizon)[
      #text(weight: "bold", size: 7pt, fill: rgb("#0d47a1"))[FASE 1: Planificación, Requisitos y Diseño Arquitectónico (Semanas 1 - 3)]
    ],
    [1], [#text(size: 6.8pt)[Levantamiento de requisitos y análisis de situación actual (E-P-S, DFD)]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[01/09/2025]], [#text(size: 6.8pt)[07/09/2025]], [#text(size: 6.8pt)[7 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [2], [#text(size: 6.8pt)[Estudio tecnológico y diseño de arquitectura de software]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[08/09/2025]], [#text(size: 6.8pt)[11/09/2025]], [#text(size: 6.8pt)[4 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [3], [#text(size: 6.8pt)[Modelado y normalización de Base de Datos relacional y vectorial en 3FN]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[12/09/2025]], [#text(size: 6.8pt)[16/09/2025]], [#text(size: 6.8pt)[5 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [4], [#text(size: 6.8pt)[Diseño de prototipos de interfaz de usuario UI/UX (Figma)]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[17/09/2025]], [#text(size: 6.8pt)[21/09/2025]], [#text(size: 6.8pt)[5 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],

    // FASE 2
    table.cell(colspan: 7, fill: rgb("#e8f5e9"), align: left + horizon)[
      #text(weight: "bold", size: 7pt, fill: rgb("#1b5e20"))[FASE 2: Implementación Transaccional, Reservas y Punto de Venta (Semanas 4 - 8)]
    ],
    [5], [#text(size: 6.8pt)[Configuración de entorno base, Prisma ORM y Supabase Auth (RBAC)]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[22/09/2025]], [#text(size: 6.8pt)[28/09/2025]], [#text(size: 6.8pt)[7 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [6], [#text(size: 6.8pt)[Desarrollo del módulo de Reservaciones y gestión de mesas en tiempo real]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[29/09/2025]], [#text(size: 6.8pt)[08/10/2025]], [#text(size: 6.8pt)[10 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [7], [#text(size: 6.8pt)[Desarrollo del módulo de Punto de Venta (POS) y comanda digital de pedidos]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[09/10/2025]], [#text(size: 6.8pt)[19/10/2025]], [#text(size: 6.8pt)[11 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [8], [#text(size: 6.8pt)[Integración de pagos electrónicos con Red Enlace / CyberSource (Tarjeta y QR)]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[20/10/2025]], [#text(size: 6.8pt)[28/10/2025]], [#text(size: 6.8pt)[9 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],

    // FASE 3
    table.cell(colspan: 7, fill: rgb("#f3e5f5"), align: left + horizon)[
      #text(weight: "bold", size: 7pt, fill: rgb("#4a148c"))[FASE 3: Inteligencia Artificial Generativa y Analítica de Demanda (Semanas 9 - 10)]
    ],
    [9], [#text(size: 6.8pt)[Pipeline de embeddings, almacenamiento vectorial con pgvector e ingesta RAG]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[29/10/2025]], [#text(size: 6.8pt)[04/11/2025]], [#text(size: 6.8pt)[7 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [10], [#text(size: 6.8pt)[Desarrollo del asistente conversacional generativo para atención de clientes]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[05/11/2025]], [#text(size: 6.8pt)[10/11/2025]], [#text(size: 6.8pt)[6 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [11], [#text(size: 6.8pt)[Implementación del módulo de analítica predictiva de demanda y dashboards]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[11/11/2025]], [#text(size: 6.8pt)[16/11/2025]], [#text(size: 6.8pt)[6 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],

    // FASE 4
    table.cell(colspan: 7, fill: rgb("#fff3e0"), align: left + horizon)[
      #text(weight: "bold", size: 7pt, fill: rgb("#e65100"))[FASE 4: Pruebas del Sistema, Seguridad y Control de Calidad (Semanas 11 - 12)]
    ],
    [12], [#text(size: 6.8pt)[Pruebas unitarias de componentes y de integración de APIs REST y Supabase]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[17/11/2025]], [#text(size: 6.8pt)[20/11/2025]], [#text(size: 6.8pt)[4 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [13], [#text(size: 6.8pt)[Pruebas de seguridad (OWASP Top 10), protección de endpoints y tokens JWT]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[21/11/2025]], [#text(size: 6.8pt)[23/11/2025]], [#text(size: 6.8pt)[3 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [14], [#text(size: 6.8pt)[Pruebas de rendimiento, estrés y concurrencia de pedidos en salón]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[24/11/2025]], [#text(size: 6.8pt)[26/11/2025]], [#text(size: 6.8pt)[3 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [15], [#text(size: 6.8pt)[Corrección de defectos identificados, optimización de queries y refactorización]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[27/11/2025]], [#text(size: 6.8pt)[29/11/2025]], [#text(size: 6.8pt)[3 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],

    // FASE 5
    table.cell(colspan: 7, fill: rgb("#e0f2f1"), align: left + horizon)[
      #text(weight: "bold", size: 7pt, fill: rgb("#004d40"))[FASE 5: Despliegue en Producción, Capacitación y Cierre (Semanas 13 - 14)]
    ],
    [16], [#text(size: 6.8pt)[Despliegue en producción (Vercel Serverless + Supabase Cloud)]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[30/11/2025]], [#text(size: 6.8pt)[01/12/2025]], [#text(size: 6.8pt)[2 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [17], [#text(size: 6.8pt)[Pruebas de aceptación con usuarios finales (UAT) en entorno real]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[02/12/2025]], [#text(size: 6.8pt)[03/12/2025]], [#text(size: 6.8pt)[2 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [18], [#text(size: 6.8pt)[Capacitación al personal operativo (cajeros, meseros) y administradores]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[04/12/2025]], [#text(size: 6.8pt)[04/12/2025]], [#text(size: 6.8pt)[1 día]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [19], [#text(size: 6.8pt)[Elaboración de manuales técnicos, de usuario y memoria final de grado]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[05/12/2025]], [#text(size: 6.8pt)[07/12/2025]], [#text(size: 6.8pt)[3 días]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
    [20], [#text(size: 6.8pt)[Presentación formal, entrega de solución y defensa de proyecto integrador]], [#text(size: 6.8pt)[D. M. Mamani]], [#text(size: 6.8pt)[08/12/2025]], [#text(size: 6.8pt)[08/12/2025]], [#text(size: 6.8pt)[1 día]], [#box(fill: rgb("#e8f5e9"), inset: (x: 2.5pt, y: 1.2pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.2pt)[Completado]]],
  ),
  caption: [Cronograma Maestro de Actividades del Proyecto (Formato UNIFRANZ)],
)

#pagebreak()

== Diagrama de Gantt del Proyecto

La siguiente representación ilustra la concurrencia temporal y secuencia de los 14 paquetes de trabajo a lo largo de las semanas lectivas del proyecto integrador:

#let gbar(span, color, label: "") = table.cell(
  colspan: span,
  align: center + horizon,
)[
  #box(
    width: 96%,
    height: 11pt,
    fill: color,
    radius: 2.5pt,
    align(center + horizon)[#text(fill: white, size: 6pt, weight: "bold")[#label]]
  )
]

#figure(
  table(
    columns: (4.8cm, ..(1fr,) * 14),
    inset: (x: 2pt, y: 2.5pt),
    stroke: (x, y) => if y <= 1 { 0.6pt + rgb("#1a237e") } else { 0.3pt + rgb("#cfd8dc") },
    align: (col, row) => if col == 0 { left + horizon } else { center + horizon },

    table.header(
      table.cell(rowspan: 2, fill: rgb("#1a237e"))[#text(fill: white, weight: "bold", size: 7pt)[Fase / Paquete de Trabajo]],
      table.cell(colspan: 4, fill: rgb("#283593"))[#text(fill: white, weight: "bold", size: 6.5pt)[Septiembre 2025]],
      table.cell(colspan: 4, fill: rgb("#303f9f"))[#text(fill: white, weight: "bold", size: 6.5pt)[Octubre 2025]],
      table.cell(colspan: 4, fill: rgb("#283593"))[#text(fill: white, weight: "bold", size: 6.5pt)[Noviembre 2025]],
      table.cell(colspan: 2, fill: rgb("#303f9f"))[#text(fill: white, weight: "bold", size: 6.5pt)[Diciembre 2025]],

      ..range(1, 15).map(n => table.cell(fill: rgb("#e8eaf6"))[#text(size: 6pt, weight: "bold")[S#n]])
    ),

    // FASE 1
    [#text(size: 6.8pt)[1. Análisis de Requisitos y E-P-S]], gbar(2, rgb("#1565c0"), label: "S1-S2"), ..range(12).map(_ => []),
    [#text(size: 6.8pt)[2. Modelado de BD 3FN y pgvector]], [], gbar(2, rgb("#1976d2"), label: "S2-S3"), ..range(11).map(_ => []),
    [#text(size: 6.8pt)[3. Arquitectura y Prototipado UI/UX]], [], gbar(2, rgb("#1976d2"), label: "S2-S3"), ..range(11).map(_ => []),

    // FASE 2
    [#text(size: 6.8pt)[4. Autenticación y Perfiles (RBAC)]], ..range(3).map(_ => []), gbar(2, rgb("#2e7d32"), label: "S4-S5"), ..range(9).map(_ => []),
    [#text(size: 6.8pt)[5. Gestión de Reservaciones y Mesas]], ..range(4).map(_ => []), gbar(2, rgb("#2e7d32"), label: "S5-S6"), ..range(8).map(_ => []),
    [#text(size: 6.8pt)[6. Punto de Venta (POS) y Comandas]], ..range(5).map(_ => []), gbar(3, rgb("#2e7d32"), label: "S6-S8"), ..range(6).map(_ => []),
    [#text(size: 6.8pt)[7. Pasarela Red Enlace / Pagos QR]], ..range(7).map(_ => []), gbar(2, rgb("#388e3c"), label: "S8-S9"), ..range(5).map(_ => []),

    // FASE 3
    [#text(size: 6.8pt)[8. Pipeline RAG y Asistente IA Generativa]], ..range(8).map(_ => []), gbar(2, rgb("#7b1fa2"), label: "S9-S10"), ..range(4).map(_ => []),
    [#text(size: 6.8pt)[9. Módulo Analítica de Demanda]], ..range(9).map(_ => []), gbar(2, rgb("#8e24aa"), label: "S10-S11"), ..range(3).map(_ => []),

    // FASE 4
    [#text(size: 6.8pt)[10. Pruebas Unitarias e Integración]], ..range(10).map(_ => []), gbar(2, rgb("#e65100"), label: "S11-S12"), ..range(2).map(_ => []),
    [#text(size: 6.8pt)[11. Pruebas de Seguridad y Rendimiento]], ..range(11).map(_ => []), gbar(2, rgb("#f57c00"), label: "S12-S13"), [],

    // FASE 5
    [#text(size: 6.8pt)[12. Despliegue Cloud (Vercel/Supabase)]], ..range(12).map(_ => []), gbar(1, rgb("#00838f"), label: "S13"), [],
    [#text(size: 6.8pt)[13. Capacitación al Personal Bambú]], ..range(13).map(_ => []), gbar(1, rgb("#00897b"), label: "S14"),
    [#text(size: 6.8pt)[14. Documentación Final y Cierre]], ..range(13).map(_ => []), gbar(1, rgb("#00695c"), label: "S14"),
  ),
  caption: [Diagrama de Gantt del Proyecto],
)

#v(0.2em)
#align(center)[
  #grid(
    columns: (auto, auto, auto, auto, auto),
    gutter: 8pt,
    [#box(width: 7pt, height: 7pt, fill: rgb("#1565c0"), radius: 1pt) #text(size: 6.5pt)[ Fase 1: Planificación]],
    [#box(width: 7pt, height: 7pt, fill: rgb("#2e7d32"), radius: 1pt) #text(size: 6.5pt)[ Fase 2: Implementación]],
    [#box(width: 7pt, height: 7pt, fill: rgb("#7b1fa2"), radius: 1pt) #text(size: 6.5pt)[ Fase 3: IA y Analítica]],
    [#box(width: 7pt, height: 7pt, fill: rgb("#e65100"), radius: 1pt) #text(size: 6.5pt)[ Fase 4: Pruebas y QA]],
    [#box(width: 7pt, height: 7pt, fill: rgb("#00838f"), radius: 1pt) #text(size: 6.5pt)[ Fase 5: Despliegue]],
  )
]

#v(0.5em)

== Resumen General por Fases

#figure(
  table(
    columns: (1fr, auto, auto, auto, auto, auto),
    stroke: 0.3pt + rgb("#b0bec5"),
    fill: (_, row) => {
      if row == 0 { rgb("#1a237e") }
      else if row == 6 { rgb("#eceff1") }
      else if calc.even(row) { rgb("#f8f9fa") }
      else { white }
    },
    align: (col, row) => {
      if row == 0 { center + horizon }
      else if col == 0 { left + horizon }
      else { center + horizon }
    },
    table.header(
      table.cell()[#text(fill: white, weight: "bold", size: 7pt)[Fase del Proyecto]],
      table.cell()[#text(fill: white, weight: "bold", size: 7pt)[Días]],
      table.cell()[#text(fill: white, weight: "bold", size: 7pt)[Semanas]],
      table.cell()[#text(fill: white, weight: "bold", size: 7pt)[Inicio]],
      table.cell()[#text(fill: white, weight: "bold", size: 7pt)[Fin]],
      table.cell()[#text(fill: white, weight: "bold", size: 7pt)[Participación (%)]],
    ),
    [#text(size: 7pt)[Fase 1: Planificación, Requisitos y Diseño Arquitectónico]], [#text(size: 7pt)[21]], [#text(size: 7pt)[Sem 1 - 3]], [#text(size: 7pt)[01/09/2025]], [#text(size: 7pt)[21/09/2025]], [#text(size: 7pt)[21.2%]],
    [#text(size: 7pt)[Fase 2: Implementación Transaccional, Reservas y POS]], [#text(size: 7pt)[37]], [#text(size: 7pt)[Sem 4 - 8]], [#text(size: 7pt)[22/09/2025]], [#text(size: 7pt)[28/10/2025]], [#text(size: 7pt)[37.4%]],
    [#text(size: 7pt)[Fase 3: Inteligencia Artificial Generativa y Analítica]], [#text(size: 7pt)[19]], [#text(size: 7pt)[Sem 9 - 10]], [#text(size: 7pt)[29/10/2025]], [#text(size: 7pt)[16/11/2025]], [#text(size: 7pt)[19.2%]],
    [#text(size: 7pt)[Fase 4: Pruebas del Sistema, Seguridad y Control de Calidad]], [#text(size: 7pt)[13]], [#text(size: 7pt)[Sem 11 - 12]], [#text(size: 7pt)[17/11/2025]], [#text(size: 7pt)[29/11/2025]], [#text(size: 7pt)[13.1%]],
    [#text(size: 7pt)[Fase 5: Despliegue en Producción, Capacitación y Cierre]], [#text(size: 7pt)[9]], [#text(size: 7pt)[Sem 13 - 14]], [#text(size: 7pt)[30/11/2025]], [#text(size: 7pt)[08/12/2025]], [#text(size: 7pt)[9.1%]],
    [*#text(size: 7.5pt)[TOTAL DEL PROYECTO]*], [*#text(size: 7.5pt)[99]*], [*#text(size: 7.5pt)[14 Sem]*], [*#text(size: 7.5pt)[01/09/2025]*], [*#text(size: 7.5pt)[08/12/2025]*], [*#text(size: 7.5pt)[100.0%]*],
  ),
  caption: [Resumen General del Cronograma por Fases],
)

#pagebreak()

== Hitos Principales del Proyecto

La siguiente tabla especifica los puntos de control clave (*Milestones*) y criterios de verificación que acreditan el progreso formal del proyecto integrador:

#figure(
  table(
    columns: (0.9cm, 1.8cm, 1.6cm, 1fr, 1.9cm),
    inset: (x: 4pt, y: 3.2pt),
    stroke: 0.3pt + rgb("#b0bec5"),
    fill: (_, row) => {
      if row == 0 { rgb("#004d40") }
      else if calc.even(row) { rgb("#f1f8f6") }
      else { white }
    },
    align: (col, row) => {
      if row == 0 { center + horizon }
      else if col == 0 { center + horizon }
      else if col == 1 { center + horizon }
      else if col == 2 { center + horizon }
      else if col == 3 { left + horizon }
      else { center + horizon }
    },
    table.header(
      table.cell()[#text(fill: white, weight: "bold", size: 7.5pt)[Hito]],
      table.cell()[#text(fill: white, weight: "bold", size: 7.5pt)[Fecha]],
      table.cell()[#text(fill: white, weight: "bold", size: 7.5pt)[Fase]],
      table.cell()[#text(fill: white, weight: "bold", size: 7.5pt)[Entregable Clave / Criterio de Verificación]],
      table.cell()[#text(fill: white, weight: "bold", size: 7.5pt)[Estado]],
    ),
    [H1], [#text(size: 7pt)[21/09/2025]], [#text(size: 7pt)[Fase 1]], [#text(size: 7pt)[Documento de requisitos (E-P-S, DFD), modelo en 3FN y prototipos UI aprobados]], [#box(fill: rgb("#e8f5e9"), inset: (x: 3pt, y: 1.5pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.5pt)[Completado]]],
    [H2], [#text(size: 7pt)[28/09/2025]], [#text(size: 7pt)[Fase 2]], [#text(size: 7pt)[Entorno base desplegado y autenticación RBAC con Supabase Auth operativa]], [#box(fill: rgb("#e8f5e9"), inset: (x: 3pt, y: 1.5pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.5pt)[Completado]]],
    [H3], [#text(size: 7pt)[19/10/2025]], [#text(size: 7pt)[Fase 2]], [#text(size: 7pt)[Módulos de reservaciones con asignación de mesas y POS con comandas en tiempo real]], [#box(fill: rgb("#e8f5e9"), inset: (x: 3pt, y: 1.5pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.5pt)[Completado]]],
    [H4], [#text(size: 7pt)[28/10/2025]], [#text(size: 7pt)[Fase 2]], [#text(size: 7pt)[Procesamiento de pagos electrónicos mediante Red Enlace (Tarjeta y QR) verificado]], [#box(fill: rgb("#e8f5e9"), inset: (x: 3pt, y: 1.5pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.5pt)[Completado]]],
    [H5], [#text(size: 7pt)[10/11/2025]], [#text(size: 7pt)[Fase 3]], [#text(size: 7pt)[Asistente conversacional con IA generativa (RAG + pgvector) integrado y funcional]], [#box(fill: rgb("#e8f5e9"), inset: (x: 3pt, y: 1.5pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.5pt)[Completado]]],
    [H6], [#text(size: 7pt)[16/11/2025]], [#text(size: 7pt)[Fase 3]], [#text(size: 7pt)[Tableros interactivos de analítica predictiva de demanda validados con datos históricos]], [#box(fill: rgb("#e8f5e9"), inset: (x: 3pt, y: 1.5pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.5pt)[Completado]]],
    [H7], [#text(size: 7pt)[29/11/2025]], [#text(size: 7pt)[Fase 4]], [#text(size: 7pt)[Batería de pruebas unitarias, de integración y OWASP aprobadas sin fallos críticos]], [#box(fill: rgb("#e8f5e9"), inset: (x: 3pt, y: 1.5pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.5pt)[Completado]]],
    [H8], [#text(size: 7pt)[08/12/2025]], [#text(size: 7pt)[Fase 5]], [#text(size: 7pt)[Despliegue productivo en Vercel/Supabase, personal capacitado y defensa aprobada]], [#box(fill: rgb("#e8f5e9"), inset: (x: 3pt, y: 1.5pt), radius: 2pt)[#text(fill: rgb("#2e7d32"), weight: "bold", size: 6.5pt)[Completado]]],
  ),
  caption: [Hitos Principales del Proyecto Integrador],
)

#v(0.8em)

== Mecanismos de Control y Seguimiento del Cronograma

Para garantizar el cumplimiento riguroso de las fechas y entregables estipulados, se establecieron los siguientes mecanismos de aseguramiento operativo y metodológico:

+ *Gestión de Sprints y Control Visual:* Implementación de tableros Kanban en GitHub Projects para el seguimiento diario del ciclo de vida de cada tarea (_Product Backlog_, _Sprint Backlog_, _In Progress_, _Code Review_, _Done_), permitiendo detectar tempranamente desviaciones en el ritmo de desarrollo.
+ *Ruta Crítica y Amortiguamiento de Riesgos:* Se identificó la integración con la pasarela de pagos de Red Enlace / CyberSource y la configuración del pipeline RAG con pgvector como las actividades de mayor sensibilidad técnica. Para mitigar contingencias, se asignó una holgura de 3 días previos al inicio de la fase de pruebas formales.
+ *Supervisión Académica y Validación Continua:* Sesiones periódicas de revisión técnica con el tutor asignado (*Ing. Juan Gabriel Lazcano Balanza*), evaluando avances ejecutables al cierre de cada hito, acompañadas de demostraciones funcionales al personal administrativo del Restaurante Bambú para asegurar la adecuación a sus necesidades reales.
