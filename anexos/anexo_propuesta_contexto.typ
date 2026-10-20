// Anexo H: Diagrama de Contexto de la Propuesta Tecnológica (DFD Nivel 0)
#import "../config/diagramas.typ": *

== Anexo H: Diagrama de Contexto de la Propuesta Tecnológica (DFD Nivel 0)

#v(0.6em)
El Diagrama de Contexto (DFD Nivel 0) modela los límites del *Sistema Web de Gestión para el Restaurante Bambú* y sus flujos de datos con los actores operativos y los servicios tecnológicos externos integrados.

=== DFD Nivel 0: Arquitectura de Contexto de la Solución Propuesta

#v(0.8em)
#figure(
  scaled-diagram(
    flow-diagram(
      node-stroke: 1pt,
      edge-stroke: 0.8pt,
      spacing: (28mm, 18mm),

      // Lado izquierdo: Actores Operativos
      node((0, 0), align(center)[#text(weight: "bold", size: 8.5pt)[CLIENTE / COMENSAL]], shape: rect, fill: rgb("#e8f0fe"), stroke: 1.2pt + rgb("#1565c0"), inset: 7pt, width: 36mm),
      node((0, 2), align(center)[#text(weight: "bold", size: 8.5pt)[PERSONAL SALA / CAJA\ (Terminal POS)]], shape: rect, fill: rgb("#e8f5e9"), stroke: 1.2pt + rgb("#2e7d32"), inset: 7pt, width: 36mm),
      node((0, 4), align(center)[#text(weight: "bold", size: 8.5pt)[ADMINISTRACIÓN /\ GERENCIA]], shape: rect, fill: rgb("#f3e5f5"), stroke: 1.2pt + rgb("#6a1b9a"), inset: 7pt, width: 36mm),

      // Proceso Central
      node(
        (2, 2),
        align(center)[
          #text(weight: "bold", size: 10.5pt, fill: rgb("#d84315"))[0.0]\
          #text(weight: "bold", size: 9pt)[SISTEMA WEB INTEGRAL]\
          #text(weight: "bold", size: 9pt)[RESTAURANTE BAMBÚ]\
          #v(2pt)
          #text(size: 6.5pt, fill: rgb("#424242"))[(Gestión de Reservas, POS, Facturación QR,\ Chatbot Inteligente y Analítica Histórica)]
        ],
        shape: rect,
        corner-radius: 7pt,
        fill: rgb("#fffde7"),
        stroke: 1.5pt + rgb("#f57f17"),
        inset: 8pt,
        width: 48mm,
      ),

      // Lado derecho: Cocina y Servicios Externos
      node((4, 0), align(center)[#text(weight: "bold", size: 8.5pt)[COCINA\ (Pantalla KDS)]], shape: rect, fill: rgb("#fff3e0"), stroke: 1.2pt + rgb("#ef6c00"), inset: 7pt, width: 36mm),
      node((4, 2), align(center)[#text(weight: "bold", size: 8.5pt)[PASARELA RED ENLACE\ (Cobros QR Simple)]], shape: rect, fill: rgb("#fce8e6"), stroke: 1.2pt + rgb("#c62828"), inset: 7pt, width: 36mm),
      node((4, 4), align(center)[#text(weight: "bold", size: 8.5pt)[SERVICIO IA GENERATIVA\ (OpenAI API / RAG)]], shape: rect, fill: rgb("#e0f2f1"), stroke: 1.2pt + rgb("#00695c"), inset: 7pt, width: 36mm),

      // 1. CLIENTE <-> SISTEMA (Polilínea ortogonal limpia)
      edge((0.65, -0.3), (1.5, -0.3), (1.5, 1.45), "->", label: [#text(size: 6.5pt)[1. Solicitud reserva / Pedido / Consulta]], label-pos: 0.15, label-side: left),
      edge((1.75, 1.45), (1.75, 0.3), (0.65, 0.3), "->", label: [#text(size: 6.5pt)[2. Confirmación / Menú digital / Factura]], label-pos: 0.82, label-side: left),

      // 2. PERSONAL <-> SISTEMA (Horizontales directas con separación)
      edge((0.65, 1.8), (1.15, 1.8), "->", label: [#text(size: 6.5pt)[3. Comanda de mesa / Solicitud cobro]], label-pos: 0.5, label-side: left),
      edge((1.15, 2.2), (0.65, 2.2), "->", label: [#text(size: 6.5pt)[4. Estado disponibilidad / Cierre mesa]], label-pos: 0.5, label-side: left),

      // 3. ADMIN <-> SISTEMA (Polilínea ortogonal limpia)
      edge((0.65, 3.7), (1.5, 3.7), (1.5, 2.55), "->", label: [#text(size: 6.5pt)[5. Parámetros de menú y aforo]], label-pos: 0.15, label-side: right),
      edge((1.75, 2.55), (1.75, 4.3), (0.65, 4.3), "->", label: [#text(size: 6.5pt)[6. Reportes y analítica de demanda]], label-pos: 0.82, label-side: right),

      // 4. SISTEMA <-> COCINA (Polilínea ortogonal limpia)
      edge((2.25, 1.45), (2.25, -0.3), (3.35, -0.3), "->", label: [#text(size: 6.5pt)[7. Comanda digital en tiempo real]], label-pos: 0.82, label-side: left),
      edge((3.35, 0.3), (2.5, 0.3), (2.5, 1.45), "->", label: [#text(size: 6.5pt)[8. Notificación plato preparado]], label-pos: 0.15, label-side: left),

      // 5. SISTEMA <-> PASARELA (Horizontales directas con separación)
      edge((2.85, 1.8), (3.35, 1.8), "->", label: [#text(size: 6.5pt)[9. Petición cobro QR / Token]], label-pos: 0.5, label-side: left),
      edge((3.35, 2.2), (2.85, 2.2), "->", label: [#text(size: 6.5pt)[10. Confirmación pago / Webhook]], label-pos: 0.5, label-side: left),

      // 6. SISTEMA <-> IA (Polilínea ortogonal limpia)
      edge((2.25, 2.55), (2.25, 3.7), (3.35, 3.7), "->", label: [#text(size: 6.5pt)[11. Contexto embeddings de carta]], label-pos: 0.82, label-side: right),
      edge((3.35, 4.3), (2.5, 4.3), (2.5, 2.55), "->", label: [#text(size: 6.5pt)[12. Respuesta conversacional RAG]], label-pos: 0.15, label-side: right),
    ),
    diagram-scale: 75%,
  ),
  caption: [Diagrama de Contexto (DFD Nivel 0) – Propuesta Tecnológica del Sistema Web del Restaurante Bambú],
)

#v(0.8em)
#align(center)[
  #block(width: 95%, stroke: 0.5pt + rgb("#bdbdbd"), radius: 4pt, fill: rgb("#fafafa"), inset: 8pt)[
    #set align(left)
    #text(size: 8pt, style: "italic")[
      *Nota de interpretación técnica:* A diferencia del modelo tradicional dependiente de registros físicos en papel, el sistema propuesto centraliza todas las transacciones bajo una arquitectura digital web integrada. El proceso rector 0.0 articula en tiempo real la interacción del cliente con el piso de venta (POS) y la cocina (KDS), conectándose externamente con la pasarela bancaria Red Enlace mediante protocolos seguros HTTPS para el procesamiento de cobros QR Simple y con la API de OpenAI mediante recuperación aumentada por generación (RAG) para la atención automatizada ininterrumpida.
    ]
  ]
]
