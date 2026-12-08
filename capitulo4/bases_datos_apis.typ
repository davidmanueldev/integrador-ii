#import "../config/formato.typ": *

== Bases de Datos Documentales, APIs REST y Autenticación

=== Bases de Datos NoSQL Orientadas a Documentos: MongoDB Atlas

Las bases de datos orientadas a documentos almacenan la información en registros flexibles en formato BSON (extensión binaria de JSON). Esto permite representar entidades complejas con subdocumentos anidados (como un pedido con sus platos, carnes seleccionadas, guarniciones y extras) sin necesidad de múltiples uniones costosas en cada lectura @mongodb2024.

*MongoDB Atlas* opera como servicio gestionado en la nube con replicación automática, copias de seguridad programadas, cifrado en tránsito mediante TLS y control de acceso por listas de direcciones IP y credenciales dedicadas. Esta característica resulta adecuada para un restaurante con catálogo dinámico y estructuras de pedidos compuestos.

==== Tipos de Datos BSON en MongoDB

A diferencia de los motores relacionales basados en tablas rígidas, MongoDB serializa cada documento en formato binario BSON (*Binary JSON*), soportando tipos nativos optimizados para consultas, ordenamiento e indexación @mongodb2024. La @tab-tipos-bson resume los tipos BSON empleados en las ocho colecciones del sistema web.

#figure(
  table(
    columns: (1.2fr, 2.0fr, 1.8fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 8.8pt)[Tipo BSON]],
      [#text(fill: black, weight: "bold", size: 8.8pt)[Descripción Técnica]],
      [#text(fill: black, weight: "bold", size: 8.8pt)[Uso en el Sistema Web]],
    ),
    [`ObjectId`], [Identificador único de 12 bytes que integra marca temporal y valor aleatorio para indexación rápida.], [Clave primaria `_id` en todas las colecciones y referencias `tableId` y `category`.],
    [`String`], [Cadena de texto codificada en UTF-8 con soporte de expresiones regulares e índices de unicidad.], [Nombres de platos, correos (`email`), estados (`status`) y códigos `reservationCode`.],
    [`Int32` / `Double`], [Valores numéricos enteros de 32 bits y flotantes IEEE 754 para montos y contadores.], [Precios en BOB (`basePrice`, `total`, `advanceAmount`), `capacity`, `points` y `partySize`.],
    [`Boolean`], [Valor lógico binario (`true` o `false`) para banderas de estado y autorización.], [Control de rol `admin`, confirmación `paid` y disponibilidad `active` de mesas.],
    [`Date`], [Marca temporal UTC almacenada en milisegundos desde época Unix para rangos cronológicos.], [Sellos automáticos `createdAt` / `updatedAt` y series temporales de `/analytics`.],
    [`Array`], [Lista ordenada de elementos escalares o subdocumentos dentro de un mismo registro.], [Ítems de cada orden (`cartProducts[]`), tamaños (`sizes[]`) y extras (`extras[]`).],
    [`Embedded Document`], [Documento JSON anidado que encapsula datos dependientes sin requerir uniones externas.], [Detalle de cada producto servido, precio congelado y adiciones dentro de `Order`.],
  ),
  caption: [Tipos de Datos BSON Utilizados en MongoDB Atlas para el Restaurante Bambú],
  kind: table,
) <tab-tipos-bson>
#fuente[Elaborado con base en MongoDB Inc. (2024) y los esquemas en `src/models/` (2026).]

=== Modelado de Esquemas con Mongoose ODM

Aunque MongoDB es flexible en su almacenamiento, la ingeniería de software exige validar tipos, restricciones de unicidad y enumeraciones antes de persistir datos @pressman2020. *Mongoose* actúa como Object Data Modeling (ODM) sobre Node.js, imponiendo esquemas estrictos en el servidor para cada colección del sistema (`User`, `UserInfo`, `Category`, `MenuItem`, `Table`, `Reservation`, `Order` y `RewardRedemption`), junto con sellos de tiempo automáticos (`timestamps: true`) e índices sobre campos críticos de consulta como fecha de reserva, código de canje y correo del usuario @mongodb2024.

==== Estrategia de Modelado NoSQL: Documentos Embebidos frente a Referenciados

En el diseño documental se combinan dos patrones complementarios: (a) *documentos embebidos*, utilizados para `cartProducts[]` dentro de `Order` y para `sizes[]` y `extras[]` dentro de `MenuItem`, lo que garantiza atomicidad de lectura en una sola operación y preserva el precio histórico del pedido aunque la carta cambie después; y (b) *referencias por `ObjectId` o correo único*, empleadas entre `Table` y `Reservation`, `Category` y `MenuItem`, y `UserInfo` con `Order` y `RewardRedemption`, evitando duplicar datos maestros y manteniendo integridad lógica equivalente a las relaciones 1:N @mongodb2024.

=== Diseño de APIs RESTful en Next.js App Router

La comunicación entre la interfaz web y la lógica del servidor sigue el estilo arquitectónico REST (Representational State Transfer), que organiza el acceso a recursos mediante rutas uniformes, verbos HTTP semánticos (`GET`, `POST`, `PUT`, `PATCH`, `DELETE`), intercambio en JSON y códigos de estado estándar @richardson2013. En Next.js 14, cada endpoint reside en un Route Handler bajo `src/app/api/`, lo que permite centralizar validaciones de sesión, recálculo de precios en servidor y consultas a MongoDB Atlas dentro de la misma base de código.

=== Autenticación, Sesiones JWT y Control de Acceso

La seguridad de identidad se implementa con *NextAuth v4* conectado al adaptador oficial `@auth/mongodb-adapter` @nextauth2024. El sistema admite tanto credenciales propias (correo y contraseña cifrada con el algoritmo adaptativo `bcryptjs`) como autenticación delegada con Google OAuth 2.0. Las sesiones se gestionan mediante JSON Web Tokens (JWT) firmados con una clave secreta de entorno (`SECRET`) y transmitidos en cookies `httpOnly`, impidiendo su lectura desde scripts del navegador. El control de autorización verifica en servidor la función `isAdmin()` sobre la colección `UserInfo`, restringiendo las rutas administrativas (`/pos`, `/kitchen`, `/analytics`, `/admin/reservations`, `/menu-items` y `/users`) únicamente al personal autorizado.
