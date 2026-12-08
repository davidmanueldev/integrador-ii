#import "../config/diagramas.typ": *
#import "../config/formato.typ": *

== Diagramas UML de Desarrollo y Despliegue

Para documentar el diseño estructural y conductual del sistema web siguiendo UML 2.5 @booch2005, se presentan los diagramas de casos de uso, secuencia, estados, colecciones de datos y despliegue en la nube.

=== Diagrama de Casos de Uso

La @fig-casos-uso ilustra la asignación de responsabilidades funcionales para los cuatro actores del sistema web.

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
    set text(size: 8.3pt, fill: black, hyphenate: false)
    diagram(
      spacing: (24pt, 12pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.7pt + black,
      node((0, 0.8), [*Cliente*], fill: luma(242), inset: 6pt, width: 2.8cm),
      node((0, 2.5), [*Mesero / Cajero*], fill: luma(242), inset: 6pt, width: 2.8cm),
      node((0, 3.8), [*Cocina*], fill: luma(242), inset: 6pt, width: 2.8cm),
      node((2.2, 2.2), [*Administrador*], fill: luma(242), inset: 6pt, width: 2.8cm),

      node((1.1, 0), [Consultar menú y asistente IA], fill: white, inset: 5pt, corner-radius: 12pt, width: 5.4cm),
      node((1.1, 0.9), [Reservar mesa en tiempo real], fill: white, inset: 5pt, corner-radius: 12pt, width: 5.4cm),
      node((1.1, 1.8), [Armar pedido, pagar QR y Rewards], fill: white, inset: 5pt, corner-radius: 12pt, width: 5.4cm),
      node((1.1, 2.7), [Operar POS y arqueo de caja], fill: white, inset: 5pt, corner-radius: 12pt, width: 5.4cm),
      node((1.1, 3.6), [Gestionar comandas en tablero KDS], fill: white, inset: 5pt, corner-radius: 12pt, width: 5.4cm),
      node((1.1, 4.5), [Administrar catálogo, mesas y analítica], fill: white, inset: 5pt, corner-radius: 12pt, width: 5.4cm),

      edge((0, 0.8), (1.1, 0), "-"),
      edge((0, 0.8), (1.1, 0.9), "-"),
      edge((0, 0.8), (1.1, 1.8), "-"),
      edge((0, 2.5), (1.1, 2.7), "-"),
      edge((0, 2.5), (1.1, 1.8), "-"),
      edge((0, 3.8), (1.1, 3.6), "-"),
      edge((2.2, 2.2), (1.1, 0.9), "-"),
      edge((2.2, 2.2), (1.1, 2.7), "-"),
      edge((2.2, 2.2), (1.1, 4.5), "-"),
    )
  },
  caption: [Diagrama de Casos de Uso del Sistema Web Restaurante Bambú],
) <fig-casos-uso>
#fuente[Elaboración propia (2026).]

=== Diagrama de Secuencia del Asistente Conversacional con Google Gemini

La @fig-secuencia-ia describe la secuencia exacta ejecutada por `/api/chat`: consulta en paralelo del catálogo real e historial del cliente en MongoDB Atlas, construcción del `systemInstruction` de contexto cerrado e invocación al modelo `gemini-3.5-flash-lite`.

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
    set text(size: 8pt, fill: black, hyphenate: false)
    diagram(
      spacing: (24pt, 17pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.7pt + black,
      node((0, 0), [*ChatWidget*\ (Navegador)], fill: luma(242), inset: 5pt, width: 2.8cm),
      node((1, 0), [*`/api/chat`*\ (Next.js 14)], fill: luma(242), inset: 5pt, width: 2.8cm),
      node((2, 0), [*MongoDB Atlas*\ (Menú y Órdenes)], fill: luma(242), inset: 5pt, width: 3.1cm),
      node((3, 0), [*Google Gemini*\ (`3.5-flash-lite`)], fill: luma(242), inset: 5pt, width: 3.1cm),

      ..range(1, 7).map(y => (
        node((0, y), [], stroke: none, inset: 0pt),
        node((1, y), [], stroke: none, inset: 0pt),
        node((2, y), [], stroke: none, inset: 0pt),
        node((3, y), [], stroke: none, inset: 0pt),
      )).flatten(),

      // Líneas de vida
      edge((0, 0), (0, 6), "--", stroke: 0.5pt + luma(140)),
      edge((1, 0), (1, 6), "--", stroke: 0.5pt + luma(140)),
      edge((2, 0), (2, 4), "--", stroke: 0.5pt + luma(140)),
      edge((3, 0), (3, 6), "--", stroke: 0.5pt + luma(140)),

      // Mensajes secuenciales espaciados en filas enteras
      edge((0, 1), (1, 1), "-|>", label: [1. POST mensaje], label-sep: 3pt),
      edge((1, 2), (2, 2), "-|>", label: [2. find()], label-sep: 3pt),
      edge((2, 3), (1, 3), "<--", label: [3. Carta e historial], label-sep: 3pt),
      edge((1, 4), (3, 4), "-|>", label: [4. systemInstruction], label-sep: 3pt),
      edge((3, 5), (1, 5), "<--", label: [5. Respuesta acotada], label-sep: 3pt),
      edge((1, 6), (0, 6), "<--", label: [6. JSON al chat], label-sep: 3pt),
    )
  },
  caption: [Diagrama de Secuencia de Consulta al Asistente Conversacional de Contexto Cerrado],
) <fig-secuencia-ia>
#fuente[Elaboración propia (2026).]

=== Diagrama de Estados del Ciclo de Vida del Pedido

Cada documento en la colección `Order` transita exclusivamente por estados controlados desde el servidor (`PENDING`, `PREPARING`, `READY`, `DELIVERED` o `CANCELLED`), impidiendo saltos inconsistentes entre salón y cocina (véase @fig-estados).

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
    set text(size: 8.2pt, fill: black, hyphenate: false)
    diagram(
      spacing: (34pt, 30pt),
      node-stroke: 0.8pt + black,
      edge-stroke: 0.75pt + black,
      node((0, 0), [*`PENDING`*\ Orden recibida], fill: luma(245), inset: 6pt, corner-radius: 5pt, width: 2.7cm),
      node((1, 0), [*`PREPARING`*\ En parrilla], fill: luma(245), inset: 6pt, corner-radius: 5pt, width: 2.7cm),
      node((2, 0), [*`READY`*\ Listo para servir], fill: luma(245), inset: 6pt, corner-radius: 5pt, width: 2.7cm),
      node((3, 0), [*`DELIVERED`*\ Entregado], fill: luma(238), inset: 6pt, corner-radius: 5pt, width: 2.7cm),
      node((0.5, 1), [*`CANCELLED`*\ Orden anulada], fill: white, inset: 6pt, corner-radius: 5pt, width: 3.1cm),

      edge((0, 0), (1, 0), "-|>", label: [Acepta], label-sep: 4pt),
      edge((1, 0), (2, 0), "-|>", label: [Termina], label-sep: 4pt),
      edge((2, 0), (3, 0), "-|>", label: [Sirve], label-sep: 4pt),
      edge((0, 0), (0.5, 1), "-|>", label: [Anula], label-side: right, label-sep: 5pt),
      edge((1, 0), (0.5, 1), "-|>", label: [Cancela], label-side: left, label-sep: 5pt),
    )
  },
  caption: [Diagrama de Estados del Pedido entre POS y Tablero de Cocina (KDS)],
) <fig-estados>
#fuente[Elaboración propia (2026).]

=== Diagrama de Colecciones de Datos (Modelo Documental Mongoose)

El sistema web persiste su información en ocho colecciones modeladas con Mongoose ODM sobre MongoDB Atlas, cuyas relaciones lógicas se sintetizan en la @fig-clases-bd.

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
    set text(size: 7.8pt, fill: black, hyphenate: false)
    diagram(
      spacing: (28pt, 26pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.7pt + black,
      node((0, 0), [*User*\ `_id`, `name`\ `email` (único)\ `password` (hash)], fill: white, inset: 5pt, width: 3.6cm),
      node((1, 0), [*UserInfo*\ `email`, `phone`\ `admin` (bool)\ `points` (num)], fill: white, inset: 5pt, width: 3.6cm),
      node((2, 0), [*RewardRedemption*\ `userEmail`, `code`\ `rewardName`\ `pointsSpent`, `status`], fill: white, inset: 5pt, width: 4.1cm),

      node((0, 1), [*Table*\ `number` (1..8)\ `capacity`, `location`\ `active` (bool)], fill: white, inset: 5pt, width: 3.6cm),
      node((1, 1), [*Reservation*\ `reservationCode`\ `tableId` (ref), `date`\ `timeSlot`, `partySize`\ `status`], fill: white, inset: 5pt, width: 3.8cm),
      node((2, 1), [*Order*\ `orderNumber`, `userEmail`\ `cartProducts[]`, `total`\ `paymentMethod`, `paid`\ `orderType`, `status`], fill: white, inset: 5pt, width: 4.1cm),

      node((1, 2), [*Category*\ `_id`, `name`\ `type` (`main`|`side`|`drink`)], fill: white, inset: 5pt, width: 3.8cm),
      node((2, 2), [*MenuItem*\ `name`, `basePrice`\ `category` (ref)\ `sizes[]`, `extras[]`], fill: white, inset: 5pt, width: 4.1cm),

      edge((0, 0), (1, 0), "-", label: [1:1], label-sep: 3pt),
      edge((1, 0), (2, 0), "-|>", label: [1:N], label-sep: 3pt),
      edge((0, 1), (1, 1), "-|>", label: [1:N], label-sep: 3pt),
      edge((1, 0), (1, 1), "-|>", label: [1:N], label-sep: 3pt),
      edge((1, 0), (2, 1), "-|>", label: [1:N], label-sep: 3pt),
      edge((1, 2), (2, 2), "-|>", label: [1:N], label-sep: 3pt),
      edge((2, 2), (2, 1), "-|>", label: [ítem], label-sep: 3pt),
    )
  },
  caption: [Diagrama de Colecciones y Relaciones del Modelo de Datos en MongoDB Atlas (Mongoose)],
) <fig-clases-bd>
#fuente[Elaboración propia con base en los modelos en `src/models/` (2026).]

=== Diagrama de Despliegue en la Nube

La @fig-despliegue muestra la topología de ejecución: los navegadores de clientes y terminales del restaurante se comunican sobre HTTPS/TLS con la infraestructura serverless de Vercel, que conecta de forma segura con MongoDB Atlas, Google Gemini API y la validación de códigos QR Simple.

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
    set text(size: 8pt, fill: black, hyphenate: false)
    diagram(
      spacing: (38pt, 22pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.7pt + black,
      node((0, 0.3), [*Terminales Cliente*\ Navegador móvil / web\ (HTTPS)], fill: white, inset: 6pt, width: 3.7cm),
      node((0, 1.7), [*Terminales Locales*\ Caja POS y pantalla KDS\ (UPS / Red Wi-Fi)], fill: white, inset: 6pt, width: 3.7cm),

      node((1, 1.0), [*Vercel Cloud (PaaS)*\ Next.js 14 App Router\ Route Handlers + NextAuth\ (JWT / bcryptjs)], fill: luma(238), stroke: 1.1pt + black, inset: 7pt, width: 4.1cm),

      node((2, 0), [*MongoDB Atlas*\ Cluster en la nube (TLS)\ 8 colecciones + backups], fill: white, inset: 6pt, width: 3.8cm),
      node((2, 1), [*Google Gemini API*\ `gemini-3.5-flash-lite`\ Contexto cerrado], fill: white, inset: 6pt, width: 3.8cm),
      node((2, 2), [*Pasarela QR Simple*\ Sandbox / Red Enlace\ Verificación `BOB`], fill: white, inset: 6pt, width: 3.8cm),

      edge((0, 0.3), (1, 1.0), "<->", label: [TLS 1.3], label-sep: 4pt),
      edge((0, 1.7), (1, 1.0), "<->", label: [HTTPS], label-sep: 4pt),
      edge((1, 1.0), (2, 0), "<->", label: [Mongoose], label-sep: 4pt),
      edge((1, 1.0), (2, 1), "<->", label: [SDK], label-sep: 4pt),
      edge((1, 1.0), (2, 2), "<->", label: [JSON], label-sep: 4pt),
    )
  },
  caption: [Diagrama de Despliegue e Infraestructura Cloud del Sistema Web],
) <fig-despliegue>
#fuente[Elaboración propia (2026).]
