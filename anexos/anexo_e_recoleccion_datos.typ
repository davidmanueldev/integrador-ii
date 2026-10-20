// Anexo E: Técnicas e Instrumentos de Recolección de Datos

== Anexo E: Técnicas e Instrumentos de Recolección de Datos

#v(1em)
Este anexo presenta los instrumentos metodológicos aplicados para el levantamiento de requisitos del proyecto: la guía de entrevista dirigida al personal de gestión del restaurante y el cuestionario de encuesta aplicado a los comensales.

=== E.1 Guía de Entrevista al Personal Clave

#v(0.5em)
*Ficha Técnica de la Entrevista:*
- *Dirigido a:* Administrador general y encargado de caja del Restaurante Bambú.
- *Objetivo:* Diagnosticar la dinámica operativa cotidiana, identificar los cuellos de botella en la administración de mesas, toma de pedidos y cobro, y definir los requerimientos funcionales prioritarios del nuevo sistema.
- *Lugar y Fecha:* Instalaciones del Restaurante Bambú, El Alto, La Paz.
- *Modalidad:* Entrevista presencial semiestructurada.

#v(0.8em)
#figure(
  image("../diagramas_png/Diagrama 9_ Entrevista y encuesta (Anexo E) Entrevista (E.1).png", width: 90%),
  caption: [Guía Estructurada de Entrevista al Personal de Gestión],
)

#v(1em)
*Cuestionario y Síntesis de Respuestas:*

#figure(
  table(
    columns: (auto, 1.8fr, 2.5fr),
    stroke: 0.5pt,
    fill: (_, row) => if row == 0 { rgb("#e3f2fd") } else { white },
    [*N.º*], [*Pregunta Guía*], [*Resumen de Respuesta / Hallazgo Clave*],
    [1], [¿Cómo se gestionan actualmente las reservaciones de mesas?], [Por llamadas telefónicas y mensajes de WhatsApp. Se anota en un cuaderno, pero cuando hay mucha afluencia se cruzan fechas o se olvidan registrar datos.],
    [2], [¿Qué inconvenientes se presentan al tomar los pedidos en el salón?], [Los meseros anotan en talonarios de papel. A veces la letra no es legible en cocina o se pierden comandas, generando retrasos y platos equivocados.],
    [3], [¿Cómo se realiza el cobro y qué medios de pago aceptan?], [Principalmente efectivo. Aceptamos transferencias por QR bancario personal, pero el cajero debe pedir la captura al cliente y verificar en su celular si ingresó el dinero, lo cual forma filas.],
    [4], [¿Existe algún sistema o registro de ventas estructurado?], [Solo se hace un cuadre manual en un cuaderno al final de la jornada sumando las notas. No hay un software que almacene el historial.],
    [5], [¿Qué consultas son las más frecuentes por parte de los clientes?], [Preguntan qué platos llevan cerdo, qué opciones picantes existen, precios de bebidas y horarios de atención. El personal pasa bastante tiempo respondiendo lo mismo.],
    [6], [¿Estarían dispuestos a implementar una pasarela oficial como Red Enlace?], [Sí, porque daría formalidad y permitiría cobrar con tarjeta de crédito/débito y generar QR automático sin depender de confirmaciones manuales.],
    [7], [¿Considera necesario un módulo que muestre los platos más vendidos por horario?], [Sería de gran utilidad para saber qué ingredientes comprar con anticipación y evitar desperdicios.],
  ),
  caption: [Guía y Resultados de la Entrevista Semiestructurada],
)

#v(0.5em)
*Conclusión de la Entrevista:*
#rect(fill: rgb("#f1f8e9"), stroke: 0.5pt, radius: 4pt, inset: 10pt)[
  *Conclusión analítica:* La entrevista confirma que la operatividad del Restaurante Bambú presenta una alta vulnerabilidad debido a la dependencia absoluta de soportes en papel y verificaciones manuales. Se evidencia la urgente necesidad de digitalizar las reservaciones para evitar sobreventas, integrar un punto de venta (POS) sincronizado con cocina y caja, formalizar los cobros mediante la pasarela Red Enlace para agilizar el flujo de caja, e incorporar un asistente virtual que descongestione al personal en la resolución de consultas recurrentes.
]

#pagebreak()

=== E.2 Formulario de Encuesta Aplicado a Clientes

#v(0.5em)
*Ficha Técnica de la Encuesta:*
- *Dirigido a:* Clientes habituales y comensales potenciales del Restaurante Bambú en la ciudad de El Alto.
- *Objetivo:* Cuantificar los hábitos de consumo, la frecuencia de reserva, la preferencia por canales de pago digitales y el nivel de aceptación de un asistente virtual interactivo.
- *Muestra:* Fueron encuestados *65 comensales* ($N = 65$), seleccionados mediante muestreo no probabilístico por conveniencia en horarios de almuerzo y cena.

#v(0.8em)
#figure(
  image("../diagramas_png/Encuesta (E.2).png", height: 16cm),
  caption: [Cuestionario de Encuesta Aplicado a Comensales],
)

#pagebreak()

*Tabulación de Preguntas y Resultados:*

#figure(
  table(
    columns: (auto, 2.5fr, 1.2fr, 0.8fr),
    stroke: 0.5pt,
    fill: (_, row) => if row == 0 { rgb("#ede7f6") } else { white },
    [*N.º*], [*Pregunta y Opciones de Respuesta*], [*Frecuencia ($f$)*], [*Porcentaje*],
    [P1], [*¿Cómo prefiere realizar una reservación en el restaurante?*\
      a) A través de una página web en tiempo real\
      b) Mediante llamada telefónica\
      c) Por mensaje de WhatsApp / Redes sociales\
      d) Presencialmente al llegar], [ \
      41\
      7\
      14\
      3], [ \
      63.1%\
      10.8%\
      21.5%\
      4.6%],
    [P2], [*¿Ha experimentado alguna vez retrasos o problemas con su reserva o comanda?*\
      a) Sí, con frecuencia\
      b) Ocasionalmente\
      c) Rara vez o nunca], [ \
      18\
      34\
      13], [ \
      27.7%\
      52.3%\
      20.0%],
    [P3], [*¿Qué método de pago prefiere utilizar al consumir en el restaurante?*\
      a) Código QR electrónico bancario\
      b) Tarjeta de débito o crédito\
      c) Efectivo], [ \
      36\
      17\
      12], [ \
      55.4%\
      26.2%\
      18.4%],
    [P4], [*¿Le gustaría consultar un asistente interactivo sobre ingredientes, alérgenos y menú?*\
      a) Sí, me facilitaría mucho la elección\
      b) Tal vez, si es rápido y fácil de usar\
      c) Prefiero preguntar directamente al mesero], [ \
      44\
      15\
      6], [ \
      67.7%\
      23.1%\
      9.2%],
    [P5], [*¿Considera que un sistema web moderno mejoraría la imagen y servicio del local?*\
      a) Totalmente de acuerdo\
      b) De acuerdo\
      c) Indiferente o en desacuerdo], [ \
      52\
      11\
      2], [ \
      80.0%\
      16.9%\
      3.1%],
  ),
  caption: [Tabulación de Resultados de la Encuesta a Comensales ($N = 65$)],
)

#v(0.8em)
#figure(
  image("../diagramas_png/Gráficos de resultados (opcionales) N1.png", width: 55%),
  caption: [Distribución Porcentual del Canal Preferido de Reservación (Pregunta 1)],
)

#v(0.5em)
*Conclusión de la Encuesta:*
#rect(fill: rgb("#ede7f6"), stroke: 0.5pt, radius: 4pt, inset: 10pt)[
  *Conclusión analítica:* Los datos recabados de los 65 comensales encuestados demuestran una clara predisposición hacia la transformación digital del Restaurante Bambú. Un 63.1% de los usuarios prefiere reservar mesa mediante una plataforma web autónoma, mientras que el 81.6% opta por métodos de pago electrónicos (55.4% mediante QR y 26.2% mediante tarjeta). Asimismo, un contundente 67.7% valora positivamente contar con un asistente conversacional para resolver consultas sobre el menú. Estos resultados justifican la pertinencia social y comercial del desarrollo del sistema propuesto.
]
