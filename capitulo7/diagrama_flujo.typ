#import "../config/formato.typ": *

== Diagramas de Flujo y Actividades del Sistema

Esta sección presenta el mapa navegacional y los diagramas de actividades con carriles (*swimlanes*) UML 2.5 que detallan cómo circulan las solicitudes entre el cliente, el personal operativo, el servidor Next.js 14, la base de datos MongoDB Atlas y los servicios externos.

=== Mapa Navegacional del Sistema Web

La @fig-mapa-nav representa la jerarquía de rutas reales implementadas en el App Router de Next.js 14, separando el acceso público del cliente de las rutas operativas protegidas por sesión y rol administrativo.

#figure(
  image("../assets/diagramas_uml/02_mapa_navegacional.svg", width: 100%),
  caption: [Mapa Navegacional del Sistema Web — Restaurante Bambú],
) <fig-mapa-nav>
#fuente[Elaboración propia (2026).]

=== Flujo del Proceso de Reservación en Tiempo Real

El proceso de reservación valida disponibilidad sobre las ocho mesas registradas en la colección `Table`, descartando mesas ocupadas en la fecha y horario elegidos antes de generar el código único `reservationCode` (véase @fig-flujo-reserva).

#figure(
  image("../assets/diagramas_uml/03_actividad_reserva.svg", width: 92%),
  caption: [Diagrama de Actividades del Proceso de Reservación sin Solapamientos],
) <fig-flujo-reserva>
#fuente[Elaboración propia (2026).]

=== Flujo Operativo del Punto de Venta (POS) y Tablero de Cocina (KDS)

La @fig-flujo-pos muestra cómo el sistema web elimina los talonarios de papel al sincronizar el registro del mesero en `/pos` directamente con las pantallas de parrilla en `/kitchen` y el cierre en caja.

#figure(
  image("../assets/diagramas_uml/04_actividad_pos_kds.svg", width: 92%),
  caption: [Diagrama de Actividades del Flujo Punto de Venta (POS) hacia Cocina (KDS)],
) <fig-flujo-pos>
#fuente[Elaboración propia (2026).]

=== Flujo de Pagos Electrónicos (QR Simple y Regla de Adelanto 30%)

Para los pedidos en línea (`/cart`), el servidor valida la cantidad de platos y exige pago electrónico completo o un adelanto del 30% cuando la orden contiene tres o más platos, generando el código QR Simple en entorno sandbox (véase @fig-flujo-pago).

#figure(
  image("../assets/diagramas_uml/05_actividad_pago_qr.svg", width: 92%),
  caption: [Diagrama de Actividades de Cobro con QR Simple y Regla de Adelanto del 30%],
) <fig-flujo-pago>
#fuente[Elaboración propia (2026).]
