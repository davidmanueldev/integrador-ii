// Anexo D: Árbol de Objetivos del Proyecto
#import "../config/diagramas.typ": *
#import "../config/formato.typ": *

== Anexo D: Árbol de Objetivos del Proyecto

#v(0.5em)
El Árbol de Objetivos refleja la situación positiva esperada al resolver las deficiencias diagnosticadas. Estructurado según la metodología estándar de Marco Lógico, transforma las causas en medios de intervención (base inferior), el problema en el objetivo central (nodo rector) y los efectos en fines o impactos alcanzados (rama superior).

=== Diagrama del Árbol de Objetivos

#v(0.3em)
#figure(
  image("../diagramas_png/Diagrama 4_ Árbol de objetivos (Anexo D).png", width: 95%),
  caption: [Árbol de Objetivos – Proyecto Restaurante Bambú (Estructura Estándar de Marco Lógico)],
)
#fuente[Elaboración propia (2026).]


#v(0.8em)
=== Matriz Descriptiva del Árbol de Objetivos

#figure(
  table(
    columns: (1.2fr, 2fr, 2fr),
    stroke: apa-stroke,
    fill: white,
    [*Nivel*], [*Componente*], [*Logro Esperado en el Restaurante Bambú*],
    [Fines Últimos], [Competitividad y rentabilidad], [Crecimiento comercial ordenado, eliminación de pérdidas y servicio ágil.],
    [Fines Directos], [Calidad y control operativo], [Asignación eficiente de las 8 mesas, cuentas claras y trazabilidad total de órdenes.],
    [*Objetivo Central*], [*Implementar el sistema web*], [*Despliegue del sistema web con reservas, pedidos, POS, KDS, QR Simple e IA.*],
    [Medios Directos], [Módulos de software especializados], [Reservaciones web, POS y KDS en salón, cobro digital y asistente IA de contexto cerrado.],
    [Medios Fundamentales], [Infraestructura tecnológica], [Arquitectura en Next.js 14, MongoDB Atlas, NextAuth, Google Gemini y QR Simple.],
  ),
  caption: [Matriz Resumen de Medios – Objetivo Central – Fines],
  kind: table,
)
#fuente[Elaboración propia (2026).]
