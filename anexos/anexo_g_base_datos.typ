// Anexo G: Especificación Lógica y Diseño Documental de la Base de Datos (MongoDB Atlas / Mongoose)
#import "../config/formato.typ": *

== Anexo G: Especificación Lógica y Diseño Documental de la Base de Datos (MongoDB Atlas)

Este anexo documenta el modelado de datos real implementado en *MongoDB Atlas* mediante *Mongoose ODM*. A diferencia de un motor SQL relacional (que exige tablas puente como `PEDIDO_ITEM` y llaves foráneas `UUID` en Tercera Forma Normal), el enfoque documental NoSQL combina *atomicidad de atributos*, *documentos embebidos* para datos compuestos dependientes (`cartProducts[]`, `sizes[]`, `extras[]`) y *referencias por `ObjectId` o correo único* para preservar integridad lógica en las ocho colecciones del sistema (`User`, `UserInfo`, `Category`, `MenuItem`, `Table`, `Reservation`, `Order` y `RewardRedemption`).

=== G.1 Diagrama Entrada – Proceso – Salida (E-P-S) de la Base de Datos

#figure(
  image("../assets/diagramas_uml/22_anexo_g_eps_bd.svg", width: 100%),
  caption: [Diagrama Entrada – Proceso – Salida (E-P-S) de la Base de Datos NoSQL],
)
#fuente[Elaboración propia (2026).]

=== G.2 Definición y Descomposición de Datos Atómicos

El principio de atomicidad se respeta tanto en los campos escalares BSON como dentro de cada subdocumento estructurado, evitando cadenas de texto sin estructura que impidan filtrar, calcular totales en servidor o generar métricas analíticas.

#figure(
  table(
    columns: (1.3fr, 1.8fr, 2.4fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 8.4pt)[Colección]],
      [#text(fill: black, weight: "bold", size: 8.4pt)[Atributo Compuesto (Evitado)]],
      [#text(fill: black, weight: "bold", size: 8.4pt)[Campos BSON Atómicos en Mongoose]],
    ),
    [`User` / `UserInfo`], [NombreCompleto: "David Manuel Mamani"], [`name` (`String`), `email` (`String`, único), `phone`, `admin` (`Boolean`), `points` (`Number`)],
    [`Table`], [UbicacionMesa: "Mesa 4 Salón Principal"], [`number` (`Number` 1..8), `location` (`String`), `capacity` (`Number`), `active` (`Boolean`)],
    [`Reservation`], [MomentoReserva: "15/11/2026 19:30"], [`date` (`Date`), `timeSlot` (`String`), `partySize` (`Number`), `tableId` (`ObjectId`), `status`],
    [`Order`], [PlatosPedidos: "2 Cortes, 3 Bebidas"], [Arreglo embebido `cartProducts[]` con `name`, `basePrice`, `size` y `extras[]`],
    [`Order` (Pago)], [PagoInfo: "QR 150 BOB Aprobado"], [`total`, `advanceAmount`, `paymentMethod`, `paid` (`Boolean`), `orderType`, `status`],
  ),
  caption: [Descomposición de Atributos hacia Campos BSON Atómicos en MongoDB Atlas],
  kind: table,
)
#fuente[Elaboración propia con base en los esquemas de `src/models/` (2026).]

=== G.3 Estrategia de Modelado Documental: Embebido frente a Referenciado

En bases de datos orientadas a documentos NoSQL, el criterio de diseño reemplaza la normalización rígida SQL por el equilibrio entre rendimiento de lectura e integridad maestra:

+ *Documentos embebidos (desnormalización controlada):* Los ítems de cada orden (`cartProducts[]`) se almacenan dentro de `Order`, congelando el precio vigente al momento de la venta y evitando uniones costosas. Del mismo modo, `sizes[]` y `extras[]` residen embebidos en `MenuItem` para servir el catálogo y el contexto de Google Gemini en una única consulta.
+ *Referencias por `ObjectId` y correo único (equivalente 1:N):* Se mantienen colecciones independientes para entidades maestras que cambian con autonomía: `Table` se referencia desde `Reservation` (`tableId`), `Category` se referencia desde `MenuItem` (`category`), y `UserInfo` se enlaza por `email` con `Order`, `Reservation` y `RewardRedemption`.

#figure(
  image("../assets/diagramas_uml/23_anexo_g_embebido_vs_ref.svg", width: 100%),
  caption: [Patrones de Modelado Documental NoSQL Aplicados en Mongoose ODM (Embebido vs. Referenciado)],
)
#fuente[Elaboración propia (2026).]

=== G.4 Modelo Documental Integrado de las Ocho Colecciones (MongoDB Atlas)

La figura siguiente sintetiza las ocho colecciones físicas implementadas en `src/models/`, sus campos BSON, operaciones de dominio y cardinalidades lógicas.

#figure(
  image("../assets/diagramas_uml/12_clases_mongoose.svg", width: 96%),
  caption: [Modelo Documental Integrado de las Ocho Colecciones en MongoDB Atlas (Mongoose ODM)],
)
#fuente[Elaboración propia con base en los modelos en `src/models/` (2026).]
