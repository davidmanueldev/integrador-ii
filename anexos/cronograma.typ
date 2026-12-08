// Anexo I: Cronograma de Actividades del Proyecto (Estilo APA 7 sobrio)
#import "../config/formato.typ": *

== Anexo I: Cronograma de Actividades del Proyecto

El cronograma de ejecución del *Sistema Web para la Gestión de Reservaciones, Pedidos y Ventas con Asistente Conversacional basado en Inteligencia Artificial Generativa para el Restaurante Bambú* abarca 14 semanas (99 días calendario), del 01/09/2026 al 08/12/2026, bajo la metodología ágil *Shape Up* en cuatro ciclos de apetito fijo con fase de *Cooldown*.

=== Plan de Actividades y Asignación de Responsabilidades

#figure(
  table(
    columns: (0.7cm, 1fr, 1.9cm, 1.55cm, 1.55cm, 1.25cm, 1.65cm),
    inset: (x: 3.5pt, y: 3.2pt),
    stroke: apa-stroke,
    align: (col, row) => {
      if row == 0 { center + horizon }
      else if col == 1 or col == 2 { left + horizon }
      else { center + horizon }
    },
    table.header(
      [#text(weight: "bold", size: 7.5pt)[N.º]],
      [#text(weight: "bold", size: 7.5pt)[Fase / Actividad]],
      [#text(weight: "bold", size: 7.5pt)[Responsable]],
      [#text(weight: "bold", size: 7.5pt)[Inicio]],
      [#text(weight: "bold", size: 7.5pt)[Fin]],
      [#text(weight: "bold", size: 7.5pt)[Duración]],
      [#text(weight: "bold", size: 7.5pt)[Estado]],
    ),

    table.cell(colspan: 7, fill: luma(242), align: left + horizon)[#text(weight: "bold", size: 7.5pt)[FASE 1: Planificación, Requisitos y Diseño Arquitectónico (Semanas 1 – 3)]],
    [1], [#text(size: 7.3pt)[Levantamiento de requisitos y análisis de situación actual (E-P-S, DFD)]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[01/09/2026]], [#text(size: 7.3pt)[07/09/2026]], [#text(size: 7.3pt)[7 días]], [#text(size: 7.3pt)[Completado]],
    [2], [#text(size: 7.3pt)[Estudio tecnológico y diseño de arquitectura de software]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[08/09/2026]], [#text(size: 7.3pt)[11/09/2026]], [#text(size: 7.3pt)[4 días]], [#text(size: 7.3pt)[Completado]],
    [3], [#text(size: 7.3pt)[Modelado documental NoSQL y diseño de 8 colecciones Mongoose]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[12/09/2026]], [#text(size: 7.3pt)[16/09/2026]], [#text(size: 7.3pt)[5 días]], [#text(size: 7.3pt)[Completado]],
    [4], [#text(size: 7.3pt)[Diseño de prototipos de interfaz responsiva UI/UX]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[17/09/2026]], [#text(size: 7.3pt)[21/09/2026]], [#text(size: 7.3pt)[5 días]], [#text(size: 7.3pt)[Completado]],

    table.cell(colspan: 7, fill: luma(242), align: left + horizon)[#text(weight: "bold", size: 7.5pt)[FASE 2: Implementación Transaccional, Reservas, POS y KDS (Semanas 4 – 8)]],
    [5], [#text(size: 7.3pt)[Configuración Next.js 14, MongoDB Atlas, Mongoose y NextAuth (JWT)]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[22/09/2026]], [#text(size: 7.3pt)[28/09/2026]], [#text(size: 7.3pt)[7 días]], [#text(size: 7.3pt)[Completado]],
    [6], [#text(size: 7.3pt)[Desarrollo del módulo de reservaciones sobre 8 mesas en tiempo real]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[29/09/2026]], [#text(size: 7.3pt)[08/10/2026]], [#text(size: 7.3pt)[10 días]], [#text(size: 7.3pt)[Completado]],
    [7], [#text(size: 7.3pt)[Desarrollo del punto de venta (POS) y tablero de cocina (KDS)]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[09/10/2026]], [#text(size: 7.3pt)[19/10/2026]], [#text(size: 7.3pt)[11 días]], [#text(size: 7.3pt)[Completado]],
    [8], [#text(size: 7.3pt)[Integración de pagos con tarjeta, QR Simple (sandbox) y adelanto 30%]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[20/10/2026]], [#text(size: 7.3pt)[28/10/2026]], [#text(size: 7.3pt)[9 días]], [#text(size: 7.3pt)[Completado]],

    table.cell(colspan: 7, fill: luma(242), align: left + horizon)[#text(weight: "bold", size: 7.5pt)[FASE 3: Inteligencia Artificial Generativa, Rewards y Analítica (Semanas 9 – 10)]],
    [9], [#text(size: 7.3pt)[Integración de Google Gemini (`gemini-3.5-flash-lite`) con contexto cerrado]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[29/10/2026]], [#text(size: 7.3pt)[04/11/2026]], [#text(size: 7.3pt)[7 días]], [#text(size: 7.3pt)[Completado]],
    [10], [#text(size: 7.3pt)[Desarrollo del widget `/api/chat` y módulo Bambú Rewards]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[05/11/2026]], [#text(size: 7.3pt)[10/11/2026]], [#text(size: 7.3pt)[6 días]], [#text(size: 7.3pt)[Completado]],
    [11], [#text(size: 7.3pt)[Implementación del panel de analítica histórica de demanda (`/analytics`)]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[11/11/2026]], [#text(size: 7.3pt)[16/11/2026]], [#text(size: 7.3pt)[6 días]], [#text(size: 7.3pt)[Completado]],

    table.cell(colspan: 7, fill: luma(242), align: left + horizon)[#text(weight: "bold", size: 7.5pt)[FASE 4: Pruebas del Sistema, Seguridad ISO y Calidad (Semanas 11 – 12)]],
    [12], [#text(size: 7.3pt)[Pruebas de caja blanca (Vitest) y caja negra sobre las 13 rutas]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[17/11/2026]], [#text(size: 7.3pt)[20/11/2026]], [#text(size: 7.3pt)[4 días]], [#text(size: 7.3pt)[Completado]],
    [13], [#text(size: 7.3pt)[Auditoría ISO/IEC 27001, 27002, 25010 y controles OWASP Top 10]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[21/11/2026]], [#text(size: 7.3pt)[23/11/2026]], [#text(size: 7.3pt)[3 días]], [#text(size: 7.3pt)[Completado]],
    [14], [#text(size: 7.3pt)[Pruebas de rendimiento, carga (200 usuarios) y sincronización KDS]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[24/11/2026]], [#text(size: 7.3pt)[26/11/2026]], [#text(size: 7.3pt)[3 días]], [#text(size: 7.3pt)[Completado]],
    [15], [#text(size: 7.3pt)[Corrección de defectos y estabilización en fase Cooldown]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[27/11/2026]], [#text(size: 7.3pt)[29/11/2026]], [#text(size: 7.3pt)[3 días]], [#text(size: 7.3pt)[Completado]],

    table.cell(colspan: 7, fill: luma(242), align: left + horizon)[#text(weight: "bold", size: 7.5pt)[FASE 5: Despliegue, Capacitación y Cierre (Semanas 13 – 14)]],
    [16], [#text(size: 7.3pt)[Despliegue en la nube (Vercel Cloud + MongoDB Atlas)]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[30/11/2026]], [#text(size: 7.3pt)[01/12/2026]], [#text(size: 7.3pt)[2 días]], [#text(size: 7.3pt)[Completado]],
    [17], [#text(size: 7.3pt)[Pruebas de aceptación con usuarios finales (UAT — 90%)]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[02/12/2026]], [#text(size: 7.3pt)[03/12/2026]], [#text(size: 7.3pt)[2 días]], [#text(size: 7.3pt)[Completado]],
    [18], [#text(size: 7.3pt)[Capacitación al personal operativo del Restaurante Bambú]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[04/12/2026]], [#text(size: 7.3pt)[04/12/2026]], [#text(size: 7.3pt)[1 día]], [#text(size: 7.3pt)[Completado]],
    [19], [#text(size: 7.3pt)[Elaboración del informe final del Proyecto Integrador Intermedio III]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[05/12/2026]], [#text(size: 7.3pt)[07/12/2026]], [#text(size: 7.3pt)[3 días]], [#text(size: 7.3pt)[Completado]],
    [20], [#text(size: 7.3pt)[Presentación formal y defensa del proyecto integrador]], [#text(size: 7.3pt)[D. M. Mamani]], [#text(size: 7.3pt)[08/12/2026]], [#text(size: 7.3pt)[08/12/2026]], [#text(size: 7.3pt)[1 día]], [#text(size: 7.3pt)[Completado]],
  ),
  caption: [Cronograma Maestro de Actividades del Proyecto (Formato UNIFRANZ)],
  kind: table,
)
#fuente[Elaboración propia (2026).]

#pagebreak()

=== Diagrama de Gantt del Proyecto

La siguiente matriz temporal muestra la secuencia de los 14 paquetes de trabajo a lo largo de las semanas lectivas del proyecto:

#let gbar(span, label: "") = table.cell(
  colspan: span,
  align: center + horizon,
)[
  #box(
    width: 96%,
    height: 10.5pt,
    radius: 2pt,
    fill: rgb("#1B4332"),
    align(center + horizon)[#text(fill: white, size: 5.8pt, weight: "bold")[#label]]
  )
]

#figure(
  table(
    columns: (4.8cm, ..(1fr,) * 14),
    inset: (x: 2pt, y: 2.5pt),
    stroke: (x, y) => (
      top: if y == 0 { 1pt + black } else if y == 2 { 0.6pt + black } else { 0.25pt + luma(210) },
      bottom: 0.8pt + black,
      left: if x == 0 { none } else { 0.2pt + luma(225) },
      right: none,
    ),
    align: (col, row) => if col == 0 { left + horizon } else { center + horizon },

    table.header(
      table.cell(rowspan: 2, fill: luma(242))[#text(weight: "bold", size: 7pt)[Fase / Paquete de Trabajo]],
      table.cell(colspan: 4, fill: luma(242))[#text(weight: "bold", size: 6.5pt)[Septiembre 2026]],
      table.cell(colspan: 4, fill: luma(242))[#text(weight: "bold", size: 6.5pt)[Octubre 2026]],
      table.cell(colspan: 4, fill: luma(242))[#text(weight: "bold", size: 6.5pt)[Noviembre 2026]],
      table.cell(colspan: 2, fill: luma(242))[#text(weight: "bold", size: 6.5pt)[Dic. 2026]],

      ..range(1, 15).map(n => table.cell(fill: luma(248))[#text(size: 6pt, weight: "bold")[S#n]])
    ),

    [#text(size: 6.8pt)[1. Análisis de Requisitos y E-P-S]], gbar(2, label: "S1-S2"), ..range(12).map(_ => []),
    [#text(size: 6.8pt)[2. Modelado NoSQL y 8 Colecciones]], [], gbar(2, label: "S2-S3"), ..range(11).map(_ => []),
    [#text(size: 6.8pt)[3. Arquitectura y Prototipado UI/UX]], [], gbar(2, label: "S2-S3"), ..range(11).map(_ => []),
    [#text(size: 6.8pt)[4. Autenticación NextAuth (JWT)]], ..range(3).map(_ => []), gbar(2, label: "S4-S5"), ..range(9).map(_ => []),
    [#text(size: 6.8pt)[5. Reservaciones sobre 8 Mesas]], ..range(4).map(_ => []), gbar(2, label: "S5-S6"), ..range(8).map(_ => []),
    [#text(size: 6.8pt)[6. Punto de Venta (POS) y KDS]], ..range(5).map(_ => []), gbar(3, label: "S6-S8"), ..range(6).map(_ => []),
    [#text(size: 6.8pt)[7. Pagos Tarjeta y QR Simple]], ..range(7).map(_ => []), gbar(2, label: "S8-S9"), ..range(5).map(_ => []),
    [#text(size: 6.8pt)[8. Asistente Google Gemini y Rewards]], ..range(8).map(_ => []), gbar(2, label: "S9-S10"), ..range(4).map(_ => []),
    [#text(size: 6.8pt)[9. Módulo Analítica de Demanda]], ..range(9).map(_ => []), gbar(2, label: "S10-S11"), ..range(3).map(_ => []),
    [#text(size: 6.8pt)[10. Pruebas Caja Blanca y Negra]], ..range(10).map(_ => []), gbar(2, label: "S11-S12"), ..range(2).map(_ => []),
    [#text(size: 6.8pt)[11. Seguridad ISO y Rendimiento]], ..range(11).map(_ => []), gbar(2, label: "S12-S13"), [],
    [#text(size: 6.8pt)[12. Despliegue Cloud (Vercel/Atlas)]], ..range(12).map(_ => []), gbar(1, label: "S13"), [],
    [#text(size: 6.8pt)[13. Capacitación al Personal Bambú]], ..range(13).map(_ => []), gbar(1, label: "S14"),
    [#text(size: 6.8pt)[14. Documentación Final y Cierre]], ..range(13).map(_ => []), gbar(1, label: "S14"),
  ),
  caption: [Diagrama de Gantt del Proyecto (Semanas Calendario S1–S14)],
  kind: table,
)
#fuente[Elaboración propia (2026).]
#nota-pie[Las siglas S1 a S14 representan las *semanas calendario* de ejecución (Semana 1 a Semana 14, del 1 de septiembre al 8 de diciembre de 2026), organizadas en cuatro ciclos de apetito fijo y una fase de estabilización (*Cooldown*) según la metodología *Shape Up*.]

#pagebreak()

=== Resumen General por Fases

#figure(
  table(
    columns: (1fr, auto, auto, auto, auto, auto),
    inset: 4.5pt,
    stroke: apa-stroke,
    fill: (_, row) => if row == 6 { luma(245) } else { white },
    align: (col, row) => if col == 0 and row > 0 { left + horizon } else { center + horizon },
    table.header(
      [#text(weight: "bold", size: 7.8pt)[Fase del Proyecto]],
      [#text(weight: "bold", size: 7.8pt)[Días]],
      [#text(weight: "bold", size: 7.8pt)[Semanas]],
      [#text(weight: "bold", size: 7.8pt)[Inicio]],
      [#text(weight: "bold", size: 7.8pt)[Fin]],
      [#text(weight: "bold", size: 7.8pt)[Participación]],
    ),
    [#text(size: 7.6pt)[Fase 1: Planificación, Requisitos y Diseño Arquitectónico]], [21], [Sem 1–3], [01/09/2026], [21/09/2026], [21,2%],
    [#text(size: 7.6pt)[Fase 2: Implementación Transaccional, Reservas, POS y KDS]], [37], [Sem 4–8], [22/09/2026], [28/10/2026], [37,4%],
    [#text(size: 7.6pt)[Fase 3: Inteligencia Artificial Generativa, Rewards y Analítica]], [19], [Sem 9–10], [29/10/2026], [16/11/2026], [19,2%],
    [#text(size: 7.6pt)[Fase 4: Pruebas del Sistema, Seguridad ISO y Calidad]], [13], [Sem 11–12], [17/11/2026], [29/11/2026], [13,1%],
    [#text(size: 7.6pt)[Fase 5: Despliegue en Producción, Capacitación y Cierre]], [9], [Sem 13–14], [30/11/2026], [08/12/2026], [9,1%],
    [*TOTAL DEL PROYECTO*], [*99*], [*14 Sem*], [*01/09/2026*], [*08/12/2026*], [*100,0%*],
  ),
  caption: [Resumen General del Cronograma por Fases],
  kind: table,
)
#fuente[Elaboración propia (2026).]

=== Hitos Principales del Proyecto

#figure(
  table(
    columns: (0.9cm, 1.8cm, 1.5cm, 1fr, 1.8cm),
    inset: 4pt,
    stroke: apa-stroke,
    fill: white,
    align: (col, row) => if col == 3 and row > 0 { left + horizon } else { center + horizon },
    table.header(
      [#text(weight: "bold", size: 7.8pt)[Hito]],
      [#text(weight: "bold", size: 7.8pt)[Fecha]],
      [#text(weight: "bold", size: 7.8pt)[Fase]],
      [#text(weight: "bold", size: 7.8pt)[Entregable Clave / Criterio de Verificación]],
      [#text(weight: "bold", size: 7.8pt)[Estado]],
    ),
    [H1], [21/09/2026], [Fase 1], [Documento de requisitos (E-P-S, DFD), modelo 3FN y prototipos UI aprobados.], [Completado],
    [H2], [28/09/2026], [Fase 2], [Entorno base desplegado y autenticación JWT con NextAuth operativa.], [Completado],
    [H3], [19/10/2026], [Fase 2], [Módulos de reservaciones sobre 8 mesas, POS y tablero KDS sincronizados.], [Completado],
    [H4], [28/10/2026], [Fase 2], [Cobro electrónico con tarjeta, QR Simple (sandbox) y regla de adelanto 30%.], [Completado],
    [H5], [10/11/2026], [Fase 3], [Asistente Google Gemini (`gemini-3.5-flash-lite`) en contexto cerrado y Rewards.], [Completado],
    [H6], [16/11/2026], [Fase 3], [Panel `/analytics` con ingresos diarios, horarios pico y top 8 platos.], [Completado],
    [H7], [29/11/2026], [Fase 4], [Pruebas Vitest (21/21), E2E (13/13) y auditoría ISO 27001/27002/25010.], [Completado],
    [H8], [08/12/2026], [Fase 5], [Despliegue en Vercel y MongoDB Atlas, capacitación y defensa final.], [Completado],
  ),
  caption: [Hitos Principales del Proyecto Integrador],
  kind: table,
)
#fuente[Elaboración propia (2026).]

=== Mecanismos de Control y Seguimiento del Cronograma

El control del calendario se sustentó en tres mecanismos propios de Shape Up:

+ *Control por Ciclos y Scopes Verticales:* Seguimiento visual de cada ciclo de apetito fijo en GitHub y mediante *Hill Charts*, asegurando que cada ámbito pasara de la definición técnica a la entrega ejecutable antes de abrir el siguiente bloque.
+ *Gestión de Riesgos y Fase Cooldown:* Se asignó un margen de enfriamiento (*Cooldown*) al cierre del Ciclo 4 para ejecutar las pruebas de caja negra, caja blanca, estrés y auditoría ISO sin presionar nuevas funcionalidades de último minuto.
+ *Supervisión Académica y Validación Operativa:* Revisiones técnicas periódicas con la tutora (*M.Sc. Marisol Arguedas Balladares*) y demostraciones en vivo con el personal del Restaurante Bambú para validar cada entrega.
