#import "../config/diagramas.typ": *
#import "../config/formato.typ": *

== Diagramas de Flujo y Actividades del Sistema

Esta sección presenta los diagramas de navegación y flujo que detallan cómo circulan las solicitudes entre las vistas del sistema web, el servidor Next.js 14, la base de datos MongoDB Atlas y los servicios externos.

=== Mapa Navegacional del Sistema Web

La @fig-mapa-nav representa la jerarquía de rutas reales implementadas en el App Router de Next.js 14, separando el acceso público del cliente de las rutas operativas protegidas por sesión y rol administrativo.

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
    set text(size: 8.2pt, fill: black, hyphenate: false)
    diagram(
      spacing: (14pt, 24pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.7pt + black,
      node((1.5, 0), [*Inicio (`/`)*\ Restaurante Bambú], fill: luma(240), inset: 6pt, width: 3.8cm),

      node((0, 1), [*Menú y Pedidos*\ `/menu` · `/pedidos`], fill: white, inset: 5pt, width: 3.3cm),
      node((1, 1), [*Reservaciones*\ `/reservations`], fill: white, inset: 5pt, width: 3.1cm),
      node((2, 1), [*Carrito y Pago*\ `/cart` · `/orders`], fill: white, inset: 5pt, width: 3.2cm),
      node((3, 1), [*Cuenta y Acceso*\ `/login` · `/profile`\ `/recompensas`], fill: white, inset: 5pt, width: 3.4cm),

      node((0.5, 2.1), [*Asistente IA*\ Widget Gemini\ (`/api/chat`)], fill: luma(246), inset: 5pt, width: 3.4cm),
      node((1.8, 2.1), [*POS y Cocina*\ `/pos` · `/kitchen`], fill: luma(246), inset: 5pt, width: 3.4cm),
      node((3.0, 2.1), [*Administración*\ `/analytics` · `/users`\ `/menu-items`\ `/admin/reservations`], fill: luma(246), inset: 5pt, width: 3.8cm),

      edge((1.5, 0), (0, 1), "-|>"),
      edge((1.5, 0), (1, 1), "-|>"),
      edge((1.5, 0), (2, 1), "-|>"),
      edge((1.5, 0), (3, 1), "-|>"),
      edge((0, 1), (0.5, 2.1), "<->"),
      edge((3, 1), (1.8, 2.1), "-|>", label: [Personal], label-sep: 3pt),
      edge((3, 1), (3.0, 2.1), "-|>", label: [Admin], label-sep: 3pt),
    )
  },
  caption: [Mapa Navegacional del Sistema Web — Restaurante Bambú],
) <fig-mapa-nav>
#fuente[Elaboración propia (2026).]

=== Flujo del Proceso de Reservación en Tiempo Real

El proceso de reservación valida disponibilidad sobre las ocho mesas registradas en la colección `Table`, descartando mesas ocupadas en la fecha y horario elegidos antes de generar el código único `reservationCode` (véase @fig-flujo-reserva).

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
    set text(size: 8.4pt, fill: black, hyphenate: false)
    diagram(
      spacing: (22pt, 16pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.7pt + black,
      node((0, 0), [*Inicio:* Cliente accede a `/reservations`], fill: luma(242), inset: 6pt, corner-radius: 10pt),
      node((0, 1), [Selecciona fecha, horario (`timeSlot`) y comensales (`partySize`)], fill: white, inset: 6pt),
      node((0, 2), [Consulta `GET /api/tables` y `GET /api/reservations` en MongoDB Atlas], fill: white, inset: 6pt),
      node((0, 3), [¿Mesa libre con\ capacidad?], shape: diamond, fill: luma(248), inset: 6pt),
      node((1.8, 3), [Muestra horarios\ alternativos y bloquea\ solapamiento], fill: white, inset: 6pt, width: 3.6cm),
      node((0, 4), [Registra en `Reservation` (`POST /api/reservations`) con código único], fill: white, inset: 6pt),
      node((0, 5), [*Fin:* Confirma reserva y actualiza `/admin/reservations`], fill: luma(242), inset: 6pt, corner-radius: 10pt),

      edge((0, 0), (0, 1), "-|>"),
      edge((0, 1), (0, 2), "-|>"),
      edge((0, 2), (0, 3), "-|>"),
      edge((0, 3), (1.8, 3), "-|>", label: [No], label-sep: 3pt),
      edge((1.8, 3), (1.8, 1), (0, 1), "-|>"),
      edge((0, 3), (0, 4), "-|>", label: [Sí], label-sep: 3pt),
      edge((0, 4), (0, 5), "-|>"),
    )
  },
  caption: [Diagrama de Flujo del Proceso de Reservación sin Solapamientos],
) <fig-flujo-reserva>
#fuente[Elaboración propia (2026).]

=== Flujo Operativo del Punto de Venta (POS) y Tablero de Cocina (KDS)

La @fig-flujo-pos muestra cómo el sistema web elimina los talonarios de papel al sincronizar el registro del mesero en `/pos` directamente con las pantallas de parrilla en `/kitchen` y el cierre en caja.

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
    set text(size: 8.4pt, fill: black, hyphenate: false)
    diagram(
      spacing: (14pt, 15pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.7pt + black,
      node((0, 0), [Mesero selecciona mesa en `/pos` (`orderType: DINE_IN`)], fill: luma(242), inset: 6pt, corner-radius: 10pt),
      node((0, 1), [Agrega carnes, guarniciones y bebidas; envía `POST /api/orders`], fill: white, inset: 6pt),
      node((0, 2), [Comanda aparece al instante en `/kitchen` con estado `PENDING`], fill: white, inset: 6pt),
      node((0, 3), [Cocina pasa estado a `PREPARING` y al terminar a `READY`], fill: white, inset: 6pt),
      node((0, 4), [Mesero sirve (`DELIVERED`) y caja liquida (Efectivo / Tarjeta / QR)], fill: white, inset: 6pt),
      node((0, 5), [Marca `paid: true`, acredita puntos Rewards y actualiza `/analytics`], fill: luma(242), inset: 6pt, corner-radius: 10pt),

      edge((0, 0), (0, 1), "-|>"),
      edge((0, 1), (0, 2), "-|>"),
      edge((0, 2), (0, 3), "-|>"),
      edge((0, 3), (0, 4), "-|>"),
      edge((0, 4), (0, 5), "-|>"),
    )
  },
  caption: [Diagrama de Actividades del Flujo Punto de Venta (POS) hacia Cocina (KDS)],
) <fig-flujo-pos>
#fuente[Elaboración propia (2026).]

=== Flujo de Pagos Electrónicos (QR Simple y Regla de Adelanto 30%)

Para los pedidos en línea (`/cart`), el servidor valida la cantidad de platos y exige pago electrónico completo o un adelanto del 30% cuando la orden contiene tres o más platos, generando el código QR Simple en entorno sandbox (véase @fig-flujo-pago).

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.5em)
    set text(size: 8.4pt, fill: black, hyphenate: false)
    diagram(
      spacing: (22pt, 16pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.7pt + black,
      node((0, 0), [*Inicio:* Cliente confirma carrito en `/cart`], fill: luma(242), inset: 6pt, corner-radius: 10pt),
      node((0, 1), [Servidor recalcula subtotal (`calculateOrderTotal`)], fill: white, inset: 6pt),
      node((0, 2), [¿3 o más\ platos?], shape: diamond, fill: luma(248), inset: 6pt),
      node((1.8, 2), [Exige pago total o\ adelanto del 30%\ (`advanceAmount`)], fill: white, inset: 6pt, width: 3.6cm),
      node((0, 3), [`POST /api/payments/qr` genera referencia `QR-BOB-*` (30 min)], fill: white, inset: 6pt),
      node((0, 4), [*Fin:* `POST /api/payments/qr/verify` confirma pago y acredita puntos], fill: luma(242), inset: 6pt, corner-radius: 10pt),

      edge((0, 0), (0, 1), "-|>"),
      edge((0, 1), (0, 2), "-|>"),
      edge((0, 2), (1.8, 2), "-|>", label: [Sí], label-sep: 3pt),
      edge((1.8, 2), (1.8, 3), (0, 3), "-|>"),
      edge((0, 2), (0, 3), "-|>", label: [No (100%)], label-sep: 3pt),
      edge((0, 3), (0, 4), "-|>"),
    )
  },
  caption: [Diagrama de Flujo de Cobro con QR Simple y Regla de Adelanto del 30%],
) <fig-flujo-pago>
#fuente[Elaboración propia (2026).]
