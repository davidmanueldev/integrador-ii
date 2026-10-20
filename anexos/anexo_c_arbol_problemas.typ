// Anexo C: Árbol de Problemas del Restaurante Bambú
#import "../config/diagramas.typ": *

== Anexo C: Árbol de Problemas del Restaurante Bambú

#v(0.5em)
El Árbol de Problemas organiza de manera jerárquica las relaciones causa-efecto del Restaurante Bambú, estructurado en tres niveles según la metodología estándar de Marco Lógico: causas raíces (nivel inferior), problema central (nodo rector) y efectos directos e indirectos (nivel superior).

=== Diagrama del Árbol de Problemas

#v(0.3em)
#figure(
  image("../diagramas_png/Diagrama 3_ Árbol de problemas (Anexo C).png", width: 95%),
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
