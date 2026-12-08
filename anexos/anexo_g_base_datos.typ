// Anexo G: Especificación Formal y Normalización de la Base de Datos
#import "../config/diagramas.typ": *
#import "../config/formato.typ": *

== Anexo G: Especificación Lógica y Normalización de la Base de Datos

Este anexo documenta el modelado conceptual y la normalización hasta Tercera Forma Normal (3FN) que sirvieron como base estructural del dominio de datos del Restaurante Bambú. En la implementación física sobre *MongoDB Atlas con Mongoose ODM*, dichas entidades se materializaron en ocho colecciones documentales (`User`, `UserInfo`, `Category`, `MenuItem`, `Table`, `Reservation`, `Order` y `RewardRedemption`), manteniendo referencias limpias por `ObjectId` y correo único, y dejando listo el esquema relacional para una eventual migración futura a PostgreSQL.

=== G.1 Diagrama Entrada – Proceso – Salida (E-P-S) de la Base de Datos

#figure(
  image("../diagramas_png/Diagrama 6_ E-P-S de la base de datos (Anexo G.1).png", width: 85%),
  caption: [Diagrama Entrada – Proceso – Salida (E-P-S) de la Base de Datos],
)
#fuente[Elaboración propia (2026).]

#pagebreak()

=== G.2 Definición y Descomposición de Datos Atómicos

El principio de atomicidad establece que cada atributo debe almacenar un valor indivisible dentro de su contexto semántico, evitando campos compuestos difíciles de consultar o agregar en los reportes analíticos.

#figure(
  image("../diagramas_png/Diagrama 7_ Datos atómicos y normalización (Anexo G.2 y G.3).png", width: 65%),
  caption: [Esquema de Descomposición de Atributos hacia Datos Atómicos],
)
#fuente[Elaboración propia (2026).]

#figure(
  table(
    columns: (1.4fr, 1.8fr, 2.3fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 8.4pt)[Entidad]],
      [#text(fill: black, weight: "bold", size: 8.4pt)[Atributo Compuesto (Evitado)]],
      [#text(fill: black, weight: "bold", size: 8.4pt)[Atributos Atómicos Aplicados]],
    ),
    [Usuario], [NombreCompleto: "David Manuel Mamani"], [`name`, `email` (unique), `phone` en `User` / `UserInfo`],
    [Mesa en Salón], [UbicacionMesa: "Mesa 4 Salón Principal"], [`number` (INT), `location` (STRING), `capacity` (INT), `active`],
    [Reserva de Mesa], [MomentoReserva: "15/11/2026 19:30"], [`date` (YYYY-MM-DD), `timeSlot` (HH:mm), `partySize`, `status`],
    [Detalle de Pedido], [PlatosPedidos: "2 Cortes, 3 Bebidas"], [Arreglo estructurado `cartProducts` con `basePrice`, `sizes` y `extras`],
    [Transacción Pago], [PagoInfo: "QR 150 BOB Aprobado"], [`total`, `advanceAmount`, `paymentMethod`, `qrReference`, `paid`],
  ),
  caption: [Descomposición de Atributos hacia Datos Atómicos en el Modelo del Sistema],
  kind: table,
)
#fuente[Elaboración propia (2026).]

=== G.3 Demostración del Proceso de Normalización (1FN, 2FN y 3FN)

El análisis lógico verificó las tres formas normales antes de traducir las entidades a colecciones Mongoose:

+ *Primera Forma Normal (1FN):* Cada atributo guarda valores atómicos escalares y cada entidad cuenta con identificador único (`_id`, `reservationCode`, `orderNumber`), evitando cadenas de texto sin estructura para listas de productos o precios.
+ *Segunda Forma Normal (2FN):* Los datos descriptivos del catálogo (`name`, `basePrice`, `description`) residen exclusivamente en `MenuItem` y no se replican como dependencias parciales dentro de los registros administrativos de categorías o mesas.
+ *Tercera Forma Normal (3FN):* Se eliminan dependencias transitivas separando `Category` (`_id`, `name`, `type`) de `MenuItem` (`category` como `ObjectId`), y `Table` (`_id`, `number`, `capacity`, `location`) de `Reservation` (`tableId` referenciado).

#figure(
  image("../diagramas_png/Proceso de normalización.png", height: 17.5cm, fit: "contain"),
  caption: [Diagrama Secuencial del Proceso de Normalización Lógica (1FN, 2FN y 3FN)],
)
#fuente[Elaboración propia (2026).]

#pagebreak()

=== G.4 Modelo Entidad-Relación (MER) Normalizado

La figura siguiente presenta el modelo entidad-relación lógico con cardinalidades 1:N que fundamenta la estructura de datos del Restaurante Bambú.

#figure(
  image("../diagramas_png/Diagrama 8 (versión con 1_N en las relaciones).png", width: 100%),
  caption: [Modelo Entidad-Relación (MER) Lógico Normalizado con Cardinalidades 1:N],
)
#fuente[Elaboración propia (2026).]
