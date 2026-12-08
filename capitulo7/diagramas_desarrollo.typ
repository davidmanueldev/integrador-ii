#import "../config/diagramas.typ": *
#import "../config/formato.typ": *

// Helper vectorial para muñeco de actor UML (stick figure estándar)
#let uml-actor(nombre) = stack(
  dir: ttb,
  spacing: 3pt,
  align(center)[
    #box(width: 18pt, height: 26pt)[
      #place(top + center, circle(radius: 3.5pt, stroke: 0.8pt + black, fill: white))
      #place(top + center, dy: 7pt, line(start: (0pt, 0pt), end: (0pt, 10pt), stroke: 0.8pt + black))
      #place(top + center, dy: 10pt, line(start: (-6pt, 0pt), end: (6pt, 0pt), stroke: 0.8pt + black))
      #place(top + center, dy: 17pt, line(start: (0pt, 0pt), end: (-5pt, 8pt), stroke: 0.8pt + black))
      #place(top + center, dy: 17pt, line(start: (0pt, 0pt), end: (5pt, 8pt), stroke: 0.8pt + black))
    ]
  ],
  align(center)[#text(size: 7.8pt, weight: "bold")[#nombre]],
)

== Diagramas UML de Desarrollo y Despliegue

Para documentar el diseño estructural y conductual del sistema web siguiendo UML 2.5 @booch2005, se presentan los diagramas de casos de uso por subsistema, diagramas de secuencia de los flujos críticos, diagrama de estados, modelo de colecciones Mongoose y diagrama de despliegue en la nube.

=== Diagramas de Casos de Uso por Subsistema

La @fig-cu-comercial representa las interacciones del *Cliente* dentro del *Subsistema Comercial y de Atención*, delimitado por la frontera del sistema web.

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.45em)
    set text(size: 8pt, fill: black, hyphenate: false)
    diagram(
      spacing: (28pt, 11pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.7pt + black,

      node((0, 2), uml-actor("Cliente"), stroke: none),

      node((1.2, -0.7), [*Subsistema Comercial y de Atención (Sistema Web Bambú)*], stroke: none, inset: 3pt, name: <com-t>),
      node((1.2, 0.2), [Explorar menú y categorías], fill: white, inset: 5pt, corner-radius: 14pt, width: 5.5cm, name: <com-1>),
      node((1.2, 1.15), [Consultar asistente IA (Google Gemini)], fill: white, inset: 5pt, corner-radius: 14pt, width: 5.5cm, name: <com-2>),
      node((1.2, 2.1), [Reservar mesa en tiempo real (8 mesas)], fill: white, inset: 5pt, corner-radius: 14pt, width: 5.5cm, name: <com-3>),
      node((1.2, 3.05), [Armar pedido en línea y pagar QR / Tarjeta], fill: white, inset: 5pt, corner-radius: 14pt, width: 5.5cm, name: <com-4>),
      node((1.2, 4.0), [Acumular y canjear puntos Bambú Rewards], fill: white, inset: 5pt, corner-radius: 14pt, width: 5.5cm, name: <com-5>),

      // Frontera del subsistema
      node(
        enclose: (<com-t>, <com-1>, <com-2>, <com-3>, <com-4>, <com-5>),
        stroke: 0.85pt + black,
        fill: luma(252),
        inset: 10pt,
        snap: false,
        layer: -1,
      ),

      edge((0, 2), <com-1>, "-"),
      edge((0, 2), <com-2>, "-"),
      edge((0, 2), <com-3>, "-"),
      edge((0, 2), <com-4>, "-"),
      edge((0, 2), <com-5>, "-"),
    )
  },
  caption: [Diagrama de Casos de Uso — Subsistema Comercial y de Atención al Cliente],
) <fig-cu-comercial>
#fuente[Elaboración propia (2026).]

Por su parte, la @fig-cu-operativo modela las operaciones internas restringidas por autenticación NextAuth y validación de rol (`isAdmin()`) para salón, cocina y administración.

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.45em)
    set text(size: 8pt, fill: black, hyphenate: false)
    diagram(
      spacing: (26pt, 11pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.7pt + black,

      node((0, 0.8), uml-actor("Mesero / Cajero"), stroke: none),
      node((0, 3.2), uml-actor("Cocina"), stroke: none),
      node((2.9, 2.0), uml-actor("Administrador"), stroke: none),

      node((1.2, -0.7), [*Subsistema Operativo POS, KDS y Administración*], stroke: none, inset: 3pt, name: <op-t>),
      node((1.2, 0.2), [Registrar pedido presencial en `/pos`], fill: white, inset: 5pt, corner-radius: 14pt, width: 5.4cm, name: <op-1>),
      node((1.2, 1.15), [Liquidar cuenta y cerrar caja diaria], fill: white, inset: 5pt, corner-radius: 14pt, width: 5.4cm, name: <op-2>),
      node((1.2, 2.1), [Gestionar reservaciones y mesas], fill: white, inset: 5pt, corner-radius: 14pt, width: 5.4cm, name: <op-3>),
      node((1.2, 3.05), [Actualizar comandas en tablero KDS], fill: white, inset: 5pt, corner-radius: 14pt, width: 5.4cm, name: <op-4>),
      node((1.2, 4.0), [Administrar catálogo, roles y `/analytics`], fill: white, inset: 5pt, corner-radius: 14pt, width: 5.4cm, name: <op-5>),

      node(
        enclose: (<op-t>, <op-1>, <op-2>, <op-3>, <op-4>, <op-5>),
        stroke: 0.85pt + black,
        fill: luma(252),
        inset: 10pt,
        snap: false,
        layer: -1,
      ),

      edge((0, 0.8), <op-1>, "-"),
      edge((0, 0.8), <op-2>, "-"),
      edge((0, 3.2), <op-4>, "-"),
      edge((2.9, 2.0), <op-2>, "-"),
      edge((2.9, 2.0), <op-3>, "-"),
      edge((2.9, 2.0), <op-5>, "-"),
    )
  },
  caption: [Diagrama de Casos de Uso — Subsistema Operativo POS, Cocina (KDS) y Administración],
) <fig-cu-operativo>
#fuente[Elaboración propia (2026).]

=== Diagramas de Secuencia de Flujos Críticos

La @fig-secuencia-reserva muestra la secuencia de validación de disponibilidad en tiempo real sobre las ocho mesas registradas en MongoDB Atlas para evitar solapamientos.

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
    set text(size: 8pt, fill: black, hyphenate: false)
    diagram(
      spacing: (24pt, 16pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.7pt + black,
      node((0, 0), [*Cliente*\ (`/reservations`)], fill: luma(242), inset: 5pt, width: 2.8cm),
      node((1, 0), [*`/api/reservations`*\ (Next.js 14)], fill: luma(242), inset: 5pt, width: 3.1cm),
      node((2, 0), [*MongoDB Atlas*\ (`Table` / `Reservation`)], fill: luma(242), inset: 5pt, width: 3.4cm),

      ..range(1, 7).map(y => (
        node((0, y), [], stroke: none, inset: 0pt),
        node((1, y), [], stroke: none, inset: 0pt),
        node((2, y), [], stroke: none, inset: 0pt),
      )).flatten(),

      edge((0, 0), (0, 6), "--", stroke: 0.5pt + luma(140)),
      edge((1, 0), (1, 6), "--", stroke: 0.5pt + luma(140)),
      edge((2, 0), (2, 5), "--", stroke: 0.5pt + luma(140)),

      edge((0, 1), (1, 1), "-|>", label: [1. GET fecha y horario], label-sep: 3pt),
      edge((1, 2), (2, 2), "-|>", label: [2. Consulta mesas libres], label-sep: 3pt),
      edge((2, 3), (1, 3), "-->", label: [3. Lista sin solapamiento], label-side: right, label-sep: 3pt),
      edge((0, 4), (1, 4), "-|>", label: [4. POST confirma mesa], label-sep: 3pt),
      edge((1, 5), (2, 5), "-|>", label: [5. create(reservationCode)], label-sep: 3pt),
      edge((1, 6), (0, 6), "-->", label: [6. HTTP 201 + código], label-side: right, label-sep: 3pt),
    )
  },
  caption: [Diagrama de Secuencia — Proceso de Reservación de Mesas sin Solapamientos],
) <fig-secuencia-reserva>
#fuente[Elaboración propia (2026).]

La @fig-secuencia-qr detalla la secuencia de pago electrónico con QR Simple Bolivia en entorno sandbox, incluyendo el recálculo obligatorio del monto y la regla de adelanto del 30% en servidor.

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
    set text(size: 8pt, fill: black, hyphenate: false)
    diagram(
      spacing: (22pt, 16pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.7pt + black,
      node((0, 0), [*Cliente*\ (`/cart`)], fill: luma(242), inset: 5pt, width: 2.5cm),
      node((1, 0), [*`/api/payments/qr`*\ (Servidor)], fill: luma(242), inset: 5pt, width: 3.1cm),
      node((2, 0), [*`/payments/qr/verify`*\ (Sandbox QR)], fill: luma(242), inset: 5pt, width: 3.2cm),
      node((3, 0), [*MongoDB Atlas*\ (`Order` / `Rewards`)], fill: luma(242), inset: 5pt, width: 3.1cm),

      ..range(1, 7).map(y => (
        node((0, y), [], stroke: none, inset: 0pt),
        node((1, y), [], stroke: none, inset: 0pt),
        node((2, y), [], stroke: none, inset: 0pt),
        node((3, y), [], stroke: none, inset: 0pt),
      )).flatten(),

      edge((0, 0), (0, 6), "--", stroke: 0.5pt + luma(140)),
      edge((1, 0), (1, 6), "--", stroke: 0.5pt + luma(140)),
      edge((2, 0), (2, 6), "--", stroke: 0.5pt + luma(140)),
      edge((3, 0), (3, 6), "--", stroke: 0.5pt + luma(140)),

      edge((0, 1), (1, 1), "-|>", label: [1. POST carrito], label-sep: 3pt),
      edge((1, 2), (3, 2), "-|>", label: [2. Recalcula 30% y crea Order], label-sep: 3pt),
      edge((1, 3), (0, 3), "-->", label: [3. Payload `QR-BOB-*` (30 min)], label-side: right, label-sep: 3pt),
      edge((0, 4), (2, 4), "-|>", label: [4. Confirma referencia QR], label-sep: 3pt),
      edge((2, 5), (3, 5), "-|>", label: [5. paid: true + puntos Rewards], label-sep: 3pt),
      edge((2, 6), (0, 6), "-->", label: [6. Comprobante + comanda KDS], label-side: right, label-sep: 3pt),
    )
  },
  caption: [Diagrama de Secuencia — Pago Electrónico QR Simple y Regla de Adelanto del 30%],
) <fig-secuencia-qr>
#fuente[Elaboración propia (2026).]

Finalmente, la @fig-secuencia-ia describe la secuencia exacta ejecutada por `/api/chat`: consulta en paralelo del catálogo real e historial del cliente en MongoDB Atlas, construcción del `systemInstruction` de contexto cerrado e invocación al modelo `gemini-3.5-flash-lite`.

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

      edge((0, 0), (0, 6), "--", stroke: 0.5pt + luma(140)),
      edge((1, 0), (1, 6), "--", stroke: 0.5pt + luma(140)),
      edge((2, 0), (2, 4), "--", stroke: 0.5pt + luma(140)),
      edge((3, 0), (3, 6), "--", stroke: 0.5pt + luma(140)),

      edge((0, 1), (1, 1), "-|>", label: [1. POST mensaje], label-sep: 3pt),
      edge((1, 2), (2, 2), "-|>", label: [2. find()], label-sep: 3pt),
      edge((2, 3), (1, 3), "-->", label: [3. Carta e historial], label-side: right, label-sep: 3pt),
      edge((1, 4), (3, 4), "-|>", label: [4. systemInstruction], label-sep: 3pt),
      edge((3, 5), (1, 5), "-->", label: [5. Respuesta acotada], label-side: right, label-sep: 3pt),
      edge((1, 6), (0, 6), "-->", label: [6. JSON al chat], label-side: right, label-sep: 3pt),
    )
  },
  caption: [Diagrama de Secuencia — Consulta al Asistente Conversacional de Contexto Cerrado],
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
