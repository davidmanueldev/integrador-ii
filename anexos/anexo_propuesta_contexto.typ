// Anexo H: Diagrama de Contexto de la Propuesta Tecnológica (DFD Nivel 0)
#import "../config/formato.typ": *

== Anexo H: Diagrama de Contexto de la Propuesta Tecnológica (DFD Nivel 0)

El Diagrama de Contexto (DFD Nivel 0) modela los límites del *Sistema Web de Gestión para el Restaurante Bambú* y sus flujos de datos con los actores operativos y los servicios externos integrados.

=== DFD Nivel 0: Arquitectura de Contexto de la Solución Propuesta

#figure(
  image("../assets/diagramas_uml/14_dfd_contexto.svg", width: 100%),
  caption: [Diagrama de Contexto (DFD Nivel 0) – Propuesta Tecnológica del Sistema Web del Restaurante Bambú],
)
#fuente[Elaboración propia (2026).]

#nota-pie[El proceso central 0.0 articula en tiempo real las solicitudes de los clientes con el punto de venta (POS) y el tablero de cocina (KDS), conectándose por HTTPS con MongoDB Atlas, el cobro electrónico QR Simple (sandbox / Red Enlace) y la API de Google Gemini (`gemini-3.5-flash-lite`) bajo restricción estricta de contexto cerrado.]
