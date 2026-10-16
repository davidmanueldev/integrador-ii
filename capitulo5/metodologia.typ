== Tipo y Diseño de Investigación

=== Tipo de Investigación

#v(1em)
El presente trabajo se enmarca dentro de la *investigación aplicada* y *tecnológica*, ya que busca resolver un problema práctico y específico del sector gastronómico mediante la implementación de una herramienta de software. Asimismo, tiene un carácter *proyectivo*, puesto que culminará con el diseño y desarrollo de un sistema web funcional para el Restaurante Bambú.

=== Diseño de Investigación

#v(1em)
Se utilizará un diseño *no experimental y transversal*, debido a que no se manipularán variables en un entorno controlado, sino que se observará la realidad operativa del restaurante en su estado natural para extraer los requerimientos del sistema.

== Métodos y Técnicas de Recolección de Datos

#v(1em)
Para cumplir con el primer objetivo específico (Analizar los procesos actuales), se emplearán las siguientes técnicas de ingeniería de requerimientos:

- *Entrevistas Semi-estructuradas:* Dirigidas a los administradores y personal clave del Restaurante Bambú (meseros, cajeros) para comprender sus necesidades, los cuellos de botella actuales en la toma de pedidos y las expectativas sobre el nuevo sistema.
- *Observación Directa:* Se realizarán visitas al establecimiento para observar el flujo real de trabajo: cómo llega un cliente, cómo se verifica la reserva, cómo se anota la comanda y cómo se efectúa el cobro.
- *Análisis Documental:* Revisión de la estructura del menú actual, formatos físicos de facturas/recibos, cuadernos de reservas y comprobantes de transferencias para digitalizar estos artefactos adecuadamente.

== Metodología de Desarrollo de Software

#v(1em)
Para la construcción del sistema, se adoptará la metodología ágil *Scrum*.

=== Justificación de la metodología

#v(1em)
La elección de Scrum se justifica por la naturaleza dinámica del proyecto. Al integrar tecnologías innovadoras como Inteligencia Artificial Generativa y pasarelas de pago de terceros (Red Enlace), es probable que los requerimientos técnicos deban ajustarse. Scrum permite un enfoque iterativo e incremental, facilitando entregas parciales y pruebas continuas sin tener que esperar al final del proyecto para validar los resultados.

=== Adaptación de Scrum al Proyecto

#v(1em)
El ciclo de vida del desarrollo se estructurará de la siguiente manera:

- *Product Backlog (Pila del Producto):* A partir de la recolección de datos, se elaborará una lista priorizada de Historias de Usuario (ej. "Como cliente, quiero reservar una mesa...", "Como cajero, quiero procesar un pago con Red Enlace...").
- *Sprints (Iteraciones):* El desarrollo se dividirá en ciclos cortos (Sprints de 2 a 3 semanas). Se propone agrupar los módulos por afinidad:
  - *Sprint 1:* Diseño de base de datos, arquitectura base y autenticación.
  - *Sprint 2:* Desarrollo del módulo de Reservaciones y Punto de Venta (POS).
  - *Sprint 3:* Integración de la pasarela Red Enlace.
  - *Sprint 4:* Integración del Asistente Conversacional (IA Generativa).
  - *Sprint 5:* Módulo de Analítica de Demanda y pruebas integrales.
- *Sprint Review y Retrospective:* Al finalizar cada iteración, se evaluará el funcionamiento del módulo desarrollado mediante pruebas locales antes de integrarlo con el resto del sistema, garantizando la calidad del código.
