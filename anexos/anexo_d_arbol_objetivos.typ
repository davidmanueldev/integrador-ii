// Anexo D: Árbol de Objetivos del Proyecto
#import "../config/diagramas.typ": *

== Anexo D: Árbol de Objetivos del Proyecto

#v(0.5em)
El Árbol de Objetivos refleja la situación positiva esperada al resolver las deficiencias diagnosticadas. Estructurado según la metodología estándar de Marco Lógico, transforma las causas en medios de intervención (base inferior), el problema en el objetivo central (nodo rector) y los efectos en fines o impactos alcanzados (rama superior).

=== Diagrama del Árbol de Objetivos

#v(0.3em)
#figure(
  scaled-diagram(
    flow-diagram(
      node-stroke: 0.8pt,
      edge-stroke: 0.8pt,
      spacing: (4mm, 5mm),

      // -------------------------------------------------------------
      // NIVEL +2: FINES INDIRECTOS / ÚLTIMOS (Fila 0)
      // -------------------------------------------------------------
      node(
        (0, 0),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Mayor eficiencia\ y agilidad en el\ servicio de salón]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (1, 0),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Control total de\ ingresos y cero\ descuadres de caja]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (2, 0),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Alta satisfacción\ y fidelización de\ los comensales]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (3, 0),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Cierre de ventas\ rápido con pagos\ QR y tarjeta]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (4, 0),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Previsión exacta\ de demanda y\ compra de insumos]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (5, 0),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Ventaja y liderazgo\ competitivo en el\ mercado local]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),

      // -------------------------------------------------------------
      // NIVEL +1: FINES DIRECTOS (Fila 1)
      // -------------------------------------------------------------
      node(
        (0.5, 1.1),
        align(center)[#text(size: 7.5pt, weight: "bold", hyphenate: false)[Optimización de tiempos y\ costos en la operación diaria]],
        shape: rect,
        fill: rgb("#f5fff5"),
        inset: 5pt,
        width: 49mm,
      ),
      node(
        (2.5, 1.1),
        align(center)[#text(size: 7.5pt, weight: "bold", hyphenate: false)[Experiencia moderna y\ autogestión para el cliente]],
        shape: rect,
        fill: rgb("#f5fff5"),
        inset: 5pt,
        width: 49mm,
      ),
      node(
        (4.5, 1.1),
        align(center)[#text(size: 7.5pt, weight: "bold", hyphenate: false)[Toma de decisiones respaldada\ en datos históricos reales]],
        shape: rect,
        fill: rgb("#f5fff5"),
        inset: 5pt,
        width: 49mm,
      ),

      // -------------------------------------------------------------
      // NIVEL 0: OBJETIVO CENTRAL (Fila 2.3)
      // -------------------------------------------------------------
      node(
        (2.5, 2.3),
        align(center)[
          #text(size: 8.5pt, weight: "bold", hyphenate: false)[
            Implementar un sistema web para la gestión de reservaciones, pedidos y punto\
            de venta del Restaurante Bambú, integrando pagos electrónicos mediante Red Enlace,\
            un asistente conversacional basado en IA generativa y analítica de demanda
          ]
        ],
        shape: rect,
        fill: white,
        stroke: 1.5pt,
        inset: 7pt,
        width: 140mm,
      ),

      // -------------------------------------------------------------
      // NIVEL -1: MEDIOS DIRECTOS (Fila 3.5)
      // -------------------------------------------------------------
      node(
        (0.5, 3.5),
        align(center)[#text(size: 7.5pt, weight: "bold", hyphenate: false)[Módulo web de reservas y\ comandas sincronizadas]],
        shape: rect,
        fill: rgb("#f5f5f5"),
        inset: 5pt,
        width: 49mm,
      ),
      node(
        (2.5, 3.5),
        align(center)[#text(size: 7.5pt, weight: "bold", hyphenate: false)[Punto de venta (POS) articulado\ con pasarela Red Enlace]],
        shape: rect,
        fill: rgb("#f5f5f5"),
        inset: 5pt,
        width: 49mm,
      ),
      node(
        (4.5, 3.5),
        align(center)[#text(size: 7.5pt, weight: "bold", hyphenate: false)[Asistente con IA generativa\ y analítica de demanda]],
        shape: rect,
        fill: rgb("#f5f5f5"),
        inset: 5pt,
        width: 49mm,
      ),

      // -------------------------------------------------------------
      // NIVEL -2: MEDIOS FUNDAMENTALES (Fila 4.6)
      // -------------------------------------------------------------
      node(
        (0, 4.6),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Reservas online\ con mapa de\ disponibilidad]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (1, 4.6),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Comandas digitales\ legibles enviadas\ a cocina]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (2, 4.6),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Módulo POS con\ control de caja\ y estados de orden]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (3, 4.6),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Cobro automatizado\ con tarjetas y\ QR Simple boliviano]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (4, 4.6),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Chatbot inteligente\ para resolver\ dudas de menú]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (5, 4.6),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Base PostgreSQL\ estructurada con\ pgvector y métricas]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),

      // =============================================================
      // LÍNEAS ORTOGONALES LIMPIAS
      // =============================================================

      // Conexión Central -> Horquilla Fines Directos
      edge((2.5, 2.3), (2.5, 1.7)),
      edge((0.5, 1.7), (4.5, 1.7)),
      edge((0.5, 1.7), (0.5, 1.1)),
      edge((2.5, 1.7), (2.5, 1.1)),
      edge((4.5, 1.7), (4.5, 1.1)),

      // Horquillas Fines Directos -> Fines Indirectos
      edge((0.5, 1.1), (0.5, 0.55)),
      edge((0, 0.55), (1, 0.55)),
      edge((0, 0.55), (0, 0)),
      edge((1, 0.55), (1, 0)),

      edge((2.5, 1.1), (2.5, 0.55)),
      edge((2, 0.55), (3, 0.55)),
      edge((2, 0.55), (2, 0)),
      edge((3, 0.55), (3, 0)),

      edge((4.5, 1.1), (4.5, 0.55)),
      edge((4, 0.55), (5, 0.55)),
      edge((4, 0.55), (4, 0)),
      edge((5, 0.55), (5, 0)),

      // Conexión Central -> Horquilla Medios Directos
      edge((2.5, 2.3), (2.5, 2.9)),
      edge((0.5, 2.9), (4.5, 2.9)),
      edge((0.5, 2.9), (0.5, 3.5)),
      edge((2.5, 2.9), (2.5, 3.5)),
      edge((4.5, 2.9), (4.5, 3.5)),

      // Horquillas Medios Directos -> Medios Fundamentales
      edge((0.5, 3.5), (0.5, 4.05)),
      edge((0, 4.05), (1, 4.05)),
      edge((0, 4.05), (0, 4.6)),
      edge((1, 4.05), (1, 4.6)),

      edge((2.5, 3.5), (2.5, 4.05)),
      edge((2, 4.05), (3, 4.05)),
      edge((2, 4.05), (2, 4.6)),
      edge((3, 4.05), (3, 4.6)),

      edge((4.5, 3.5), (4.5, 4.05)),
      edge((4, 4.05), (5, 4.05)),
      edge((4, 4.05), (4, 4.6)),
      edge((5, 4.05), (5, 4.6)),
    ),
    diagram-scale: 85%,
  ),
  caption: [Árbol de Objetivos – Proyecto Restaurante Bambú (Estructura Estándar de Marco Lógico)],
)

#v(0.8em)
=== Matriz Descriptiva del Árbol de Objetivos

#figure(
  table(
    columns: (1.2fr, 2fr, 2fr),
    stroke: 0.5pt,
    fill: (_, row) => if row == 0 { rgb("#f5f5f5") } else { white },
    [*Nivel*], [*Componente*], [*Logro Esperado en el Restaurante Bambú*],
    [Fines Últimos], [Competitividad y rentabilidad], [Crecimiento comercial ordenado, eliminación de pérdidas y servicio ágil.],
    [Fines Directos], [Calidad y control integral], [Asignación eficiente de mesas, cuentas claras y trazabilidad total de órdenes.],
    [*Objetivo Central*], [*Implementar el sistema web*], [*Despliegue de la solución tecnológica con reservas, pedidos, POS, Red Enlace e IA.*],
    [Medios Directos], [Módulos de software especializados], [Reservaciones web, POS digital en salón, cobro homologado y asistente con IA.],
    [Medios Fundamentales], [Infraestructura tecnológica], [Arquitectura en Next.js, Supabase PostgreSQL, pgvector y API de Red Enlace.],
  ),
  caption: [Matriz Resumen de Medios – Objetivo Central – Fines],
)
