#import "../config/formato.typ": *

== Bases de Datos Documentales, APIs REST y Autenticación

=== Bases de Datos NoSQL Orientadas a Documentos: MongoDB Atlas

Las bases de datos orientadas a documentos almacenan la información en registros flexibles en formato BSON (extensión binaria de JSON). Esto permite representar entidades complejas con subdocumentos anidados (como un pedido con sus platos, carnes seleccionadas, guarniciones y extras) sin necesidad de múltiples uniones costosas en cada lectura @mongodb2024.

*MongoDB Atlas* opera como servicio gestionado en la nube con replicación automática, copias de seguridad programadas, cifrado en tránsito mediante TLS y control de acceso por listas de direcciones IP y credenciales dedicadas. Esta característica resulta adecuada para un restaurante con catálogo dinámico y estructuras de pedidos compuestos. Asimismo, en una etapa posterior de crecimiento histórico o búsqueda semántica masiva sobre miles de registros, la arquitectura deja abierta la migración progresiva hacia motores relacionales con extensión vectorial como PostgreSQL + `pgvector`.

=== Modelado de Esquemas con Mongoose ODM

Aunque MongoDB es flexible en su almacenamiento, la ingeniería de software exige validar tipos, restricciones de unicidad y enumeraciones antes de persistir datos @pressman2020. *Mongoose* actúa como Object Data Modeling (ODM) sobre Node.js, imponiendo esquemas estrictos en el servidor para cada colección del sistema (`User`, `UserInfo`, `Category`, `MenuItem`, `Table`, `Reservation`, `Order` y `RewardRedemption`), junto con sellos de tiempo automáticos (`timestamps: true`) e índices sobre campos críticos de consulta como fecha de reserva, código de canje y correo del usuario @mongodb2024.

=== Diseño de APIs RESTful en Next.js App Router

La comunicación entre la interfaz web y la lógica del servidor sigue el estilo arquitectónico REST (Representational State Transfer), que organiza el acceso a recursos mediante rutas uniformes, verbos HTTP semánticos (`GET`, `POST`, `PUT`, `PATCH`, `DELETE`), intercambio en JSON y códigos de estado estándar @richardson2013. En Next.js 14, cada endpoint reside en un Route Handler bajo `src/app/api/`, lo que permite centralizar validaciones de sesión, recálculo de precios en servidor y consultas a MongoDB Atlas dentro de la misma base de código.

=== Autenticación, Sesiones JWT y Control de Acceso

La seguridad de identidad se implementa con *NextAuth v4* conectado al adaptador oficial `@auth/mongodb-adapter` @nextauth2024. El sistema admite tanto credenciales propias (correo y contraseña cifrada con el algoritmo adaptativo `bcryptjs`) como autenticación delegada con Google OAuth 2.0. Las sesiones se gestionan mediante JSON Web Tokens (JWT) firmados con una clave secreta de entorno (`SECRET`) y transmitidos en cookies `httpOnly`, impidiendo su lectura desde scripts del navegador. El control de autorización verifica en servidor la función `isAdmin()` sobre la colección `UserInfo`, restringiendo las rutas administrativas (`/pos`, `/kitchen`, `/analytics`, `/admin/reservations`, `/menu-items` y `/users`) únicamente al personal autorizado.
