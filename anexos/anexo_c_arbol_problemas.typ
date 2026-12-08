// Anexo C: Árbol de Problemas del Restaurante Bambú
#import "../config/diagramas.typ": *
#import "../config/formato.typ": *

== Anexo C: Árbol de Problemas del Restaurante Bambú

#v(0.5em)
El Árbol de Problemas organiza de manera jerárquica las relaciones causa-efecto del Restaurante Bambú, estructurado en tres niveles según la metodología estándar de Marco Lógico: causas raíces (nivel inferior), problema central (nodo rector) y efectos directos e indirectos (nivel superior).

=== Diagrama del Árbol de Problemas

#v(0.3em)
#figure(
  image("../diagramas_png/Diagrama 3_ Árbol de problemas (Anexo C).png", width: 95%),
  caption: [Árbol de Problemas – Restaurante Bambú (Estructura Estándar de Marco Lógico)],
)
#fuente[Elaboración propia (2026).]


#v(0.8em)
=== Matriz Descriptiva del Árbol de Problemas

#figure(
  table(
    columns: (1.2fr, 2fr, 2fr),
    stroke: apa-stroke,
    fill: white,
    [*Nivel*], [*Componente*], [*Manifestación en el Restaurante Bambú*],
    [Efectos Indirectos], [Pérdidas y desventaja comercial], [Pérdida recurrente de ventas por demoras en horas pico e insatisfacción del cliente.],
    [Efectos Directos], [Ineficiencia y descontrol], [Mesas solapadas, quejas de clientes y dificultades para cuadrar la caja diaria.],
    [*Problema Central*], [*Desarticulación operativa y tecnológica*], [*Ausencia de un sistema web centralizado de reservas, pedidos, POS, pagos y analítica.*],
    [Causas Directas], [Soportes manuales fragmentados], [Comandas manuscritas en papel, libreta física de reservas y cobros no automatizados.],
    [Causas Raíces], [Carencia de software e integraciones], [Falta de base de datos centralizada, cobro formal QR Simple y asistente con IA.],
  ),
  caption: [Matriz Resumen de Causa – Problema – Efecto],
  kind: table,
)
#fuente[Elaboración propia (2026).]
