// Anexo H: Diagrama de Contexto de la Propuesta Tecnológica (DFD Nivel 0)
#import "../config/diagramas.typ": *
#import "../config/formato.typ": *

== Anexo H: Diagrama de Contexto de la Propuesta Tecnológica (DFD Nivel 0)

El Diagrama de Contexto (DFD Nivel 0) modela los límites del *Sistema Web de Gestión para el Restaurante Bambú* y sus flujos de datos con los actores operativos y los servicios externos integrados.

=== DFD Nivel 0: Arquitectura de Contexto de la Solución Propuesta

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.45em)
    set text(size: 7.2pt, fill: black, hyphenate: false)
    diagram(
      spacing: (52pt, 32pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.65pt + black,

      // Izquierda: Actores Operativos
      node((0, 0), [*CLIENTE*\ (Comensal)], fill: white, inset: 6pt, width: 3.1cm),
      node((0, 1), [*PERSONAL SALÓN*\ (Caja / POS)], fill: white, inset: 6pt, width: 3.1cm),
      node((0, 2), [*ADMINISTRACIÓN*\ (Gerencia)], fill: white, inset: 6pt, width: 3.1cm),

      // Proceso Central
      node(
        (1, 1),
        [*0.0*\ *SISTEMA WEB*\ *RESTAURANTE BAMBÚ*\ (Reservas, POS, KDS,\ QR, Gemini y Analítica)],
        fill: luma(240),
        stroke: 1.1pt + black,
        inset: 7pt,
        corner-radius: 5pt,
        width: 3.9cm,
      ),

      // Derecha: Cocina y Servicios Externos
      node((2, 0), [*COCINA*\ (Pantalla KDS)], fill: white, inset: 6pt, width: 3.2cm),
      node((2, 1), [*PASARELA QR*\ (QR Simple / Red Enlace)], fill: white, inset: 6pt, width: 3.2cm),
      node((2, 2), [*SERVICIO IA*\ (Google Gemini API)], fill: white, inset: 6pt, width: 3.2cm),

      // Flujos limpios sin solapamiento
      edge((0, 0), (1, 1), "-|>", bend: 14deg, label: [1. Reserva], label-pos: 0.4, label-sep: 3pt),
      edge((1, 1), (0, 0), "-|>", bend: 14deg, label: [2. Confirma], label-pos: 0.6, label-sep: 3pt),

      edge((0, 1), (1, 1), "-|>", bend: 12deg, label: [3. Comanda], label-sep: 3pt),
      edge((1, 1), (0, 1), "-|>", bend: 12deg, label: [4. Arqueo], label-sep: 3pt),

      edge((0, 2), (1, 1), "-|>", bend: 14deg, label: [5. Menú], label-pos: 0.4, label-sep: 3pt),
      edge((1, 1), (0, 2), "-|>", bend: 14deg, label: [6. Analítica], label-pos: 0.6, label-sep: 3pt),

      edge((1, 1), (2, 0), "-|>", bend: 14deg, label: [7. KDS], label-pos: 0.6, label-sep: 3pt),
      edge((2, 0), (1, 1), "-|>", bend: 14deg, label: [8. Estado], label-pos: 0.4, label-sep: 3pt),

      edge((1, 1), (2, 1), "-|>", bend: 12deg, label: [9. Cobro QR], label-sep: 3pt),
      edge((2, 1), (1, 1), "-|>", bend: 12deg, label: [10. Pago OK], label-sep: 3pt),

      edge((1, 1), (2, 2), "-|>", bend: 14deg, label: [11. Contexto], label-pos: 0.6, label-sep: 3pt),
      edge((2, 2), (1, 1), "-|>", bend: 14deg, label: [12. Respuesta], label-pos: 0.4, label-sep: 3pt),
    )
  },
  caption: [Diagrama de Contexto (DFD Nivel 0) – Propuesta Tecnológica del Sistema Web del Restaurante Bambú],
)
#fuente[Elaboración propia (2026).]

#nota-pie[El proceso central 0.0 articula en tiempo real las solicitudes de los clientes con el punto de venta (POS) y el tablero de cocina (KDS), conectándose por HTTPS con MongoDB Atlas, el cobro electrónico QR Simple (sandbox / Red Enlace) y la API de Google Gemini (`gemini-3.5-flash-lite`) bajo restricción estricta de contexto cerrado.]
