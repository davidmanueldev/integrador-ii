// Anexo C: Árbol de Problemas del Restaurante Bambú
#import "../config/diagramas.typ": *

== Anexo C: Árbol de Problemas del Restaurante Bambú

#v(0.5em)
El Árbol de Problemas organiza de manera jerárquica las relaciones causa-efecto del Restaurante Bambú, estructurado en tres niveles según la metodología estándar de Marco Lógico: causas raíces (nivel inferior), problema central (nodo rector) y efectos directos e indirectos (nivel superior).

=== Diagrama del Árbol de Problemas

#v(0.3em)
#figure(
  scaled-diagram(
    flow-diagram(
      node-stroke: 0.8pt,
      edge-stroke: 0.8pt,
      spacing: (4mm, 5mm),

      // -------------------------------------------------------------
      // NIVEL +2: EFECTOS INDIRECTOS / FINALES (Fila 0)
      // -------------------------------------------------------------
      node(
        (0, 0),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Tiempos muertos\ y demoras en\ la atención]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (1, 0),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Pérdidas y\ descuadres de\ caja diaria]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (2, 0),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Insatisfacción\ por solapamiento\ de mesas]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (3, 0),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Pérdida de\ comensales por\ falta de pago QR]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (4, 0),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Incapacidad de\ prever demanda\ y compras]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (5, 0),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Desventaja frente\ a competidores\ digitalizados]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),

      // -------------------------------------------------------------
      // NIVEL +1: EFECTOS DIRECTOS (Fila 1)
      // -------------------------------------------------------------
      node(
        (0.5, 1.1),
        align(center)[#text(size: 7.5pt, weight: "bold", hyphenate: false)[Ineficiencia y sobrecostos\ en la operación diaria]],
        shape: rect,
        fill: rgb("#fff5f5"),
        inset: 5pt,
        width: 49mm,
      ),
      node(
        (2.5, 1.1),
        align(center)[#text(size: 7.5pt, weight: "bold", hyphenate: false)[Deterioro en la experiencia\ y fidelización del cliente]],
        shape: rect,
        fill: rgb("#fff5f5"),
        inset: 5pt,
        width: 49mm,
      ),
      node(
        (4.5, 1.1),
        align(center)[#text(size: 7.5pt, weight: "bold", hyphenate: false)[Dificultad en la toma de\ decisiones estratégicas]],
        shape: rect,
        fill: rgb("#fff5f5"),
        inset: 5pt,
        width: 49mm,
      ),

      // -------------------------------------------------------------
      // NIVEL 0: PROBLEMA CENTRAL (Fila 2.4)
      // -------------------------------------------------------------
      node(
        (2.5, 2.3),
        align(center)[
          #text(size: 8.5pt, weight: "bold", hyphenate: false)[
            Deficiencias operativas y falta de centralización en la gestión de reservaciones,\
            pedidos, punto de venta y cobranza, con ausencia de aprovechamiento analítico\
            de datos en el Restaurante Bambú
          ]
        ],
        shape: rect,
        fill: white,
        stroke: 1.5pt,
        inset: 7pt,
        width: 140mm,
      ),

      // -------------------------------------------------------------
      // NIVEL -1: CAUSAS DIRECTAS (Fila 3.5)
      // -------------------------------------------------------------
      node(
        (0.5, 3.5),
        align(center)[#text(size: 7.5pt, weight: "bold", hyphenate: false)[Gestión manual de reservas\ y comandas en papel]],
        shape: rect,
        fill: rgb("#f5f5f5"),
        inset: 5pt,
        width: 49mm,
      ),
      node(
        (2.5, 3.5),
        align(center)[#text(size: 7.5pt, weight: "bold", hyphenate: false)[Desarticulación entre salón,\ cocina y punto de venta]],
        shape: rect,
        fill: rgb("#f5f5f5"),
        inset: 5pt,
        width: 49mm,
      ),
      node(
        (4.5, 3.5),
        align(center)[#text(size: 7.5pt, weight: "bold", hyphenate: false)[Inexistencia de plataforma\ web con IA y analítica]],
        shape: rect,
        fill: rgb("#f5f5f5"),
        inset: 5pt,
        width: 49mm,
      ),

      // -------------------------------------------------------------
      // NIVEL -2: CAUSAS INDIRECTAS / RAÍCES (Fila 4.6)
      // -------------------------------------------------------------
      node(
        (0, 4.6),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Libreta física y\ WhatsApp sin\ control ni horario]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (1, 4.6),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Comandas en papel\ propensas a\ pérdida y error]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (2, 4.6),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Falta de sistema\ POS en salón\ para meseros]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (3, 4.6),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Verificación visual\ manual de pagos\ transferidos]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (4, 4.6),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Personal saturado\ en consultas de\ platos y menú]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),
      node(
        (5, 4.6),
        align(center)[#text(size: 6.8pt, hyphenate: false)[Datos de venta\ dispersos sin base\ estructurada]],
        shape: rect,
        fill: white,
        inset: 4pt,
        width: 24mm,
      ),

      // =============================================================
      // LÍNEAS ORTOGONALES LIMPIAS
      // =============================================================

      // Conexión Central -> Horquilla Efectos Directos
      edge((2.5, 2.3), (2.5, 1.7)),
      edge((0.5, 1.7), (4.5, 1.7)),
      edge((0.5, 1.7), (0.5, 1.1)),
      edge((2.5, 1.7), (2.5, 1.1)),
      edge((4.5, 1.7), (4.5, 1.1)),

      // Horquillas Efectos Directos -> Efectos Indirectos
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

      // Conexión Central -> Horquilla Causas Directas
      edge((2.5, 2.3), (2.5, 2.9)),
      edge((0.5, 2.9), (4.5, 2.9)),
      edge((0.5, 2.9), (0.5, 3.5)),
      edge((2.5, 2.9), (2.5, 3.5)),
      edge((4.5, 2.9), (4.5, 3.5)),

      // Horquillas Causas Directas -> Causas Indirectas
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
  caption: [Árbol de Problemas – Restaurante Bambú (Estructura Estándar de Marco Lógico)],
)

#v(0.8em)
=== Matriz Descriptiva del Árbol de Problemas

#figure(
  table(
    columns: (1.2fr, 2fr, 2fr),
    stroke: 0.5pt,
    fill: (_, row) => if row == 0 { rgb("#f5f5f5") } else { white },
    [*Nivel*], [*Componente*], [*Manifestación en el Restaurante Bambú*],
    [Efectos Indirectos], [Pérdidas y desventaja comercial], [Pérdida recurrente de ventas por demoras en horas pico e insatisfacción del cliente.],
    [Efectos Directos], [Ineficiencia y descontrol], [Mesas solapadas, quejas de clientes y dificultades para cuadrar la caja diaria.],
    [*Problema Central*], [*Desarticulación operativa y tecnológica*], [*Ausencia de un sistema web integral de reservas, pedidos, POS, pagos y analítica.*],
    [Causas Directas], [Soportes manuales fragmentados], [Comandas manuscritas en papel, libreta física de reservas y cobros no automatizados.],
    [Causas Raíces], [Carencia de software e integraciones], [Falta de base de datos relacional, pasarela formal Red Enlace y asistente con IA.],
  ),
  caption: [Matriz Resumen de Causa – Problema – Efecto],
)
