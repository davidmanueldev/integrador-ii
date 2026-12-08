#import "../config/formato.typ": *

== Sistemas de Información Web y Computación en la Nube

=== Sistemas de Información en Organizaciones de Servicios

Un sistema de información se define como un conjunto articulado de componentes que recolectan, procesan, almacenan y distribuyen datos para respaldar la operación, la coordinación interna y la toma de decisiones gerenciales @laudon2020. En el rubro gastronómico, estos sistemas deben integrar la atención al cliente con los procesos internos de cocina y caja en tiempo real, evitando silos de datos que provoquen demoras o errores de facturación @sommerville2016.

=== Computación en la Nube y Modelos de Servicio

El Instituto Nacional de Estándares y Tecnología (NIST) define la computación en la nube como un modelo que brinda acceso bajo demanda a recursos informáticos configurables con mínimo esfuerzo administrativo @mell2011. Para pequeños y medianos establecimientos, adoptar servicios gestionados elimina los gastos de compra y mantenimiento de servidores físicos. La @tab-modelos-nube resume los tres modelos principales y su aplicación en este proyecto.

#figure(
  table(
    columns: (1.2fr, 2.2fr, 1.8fr),
    stroke: apa-stroke,
    fill: white,
    inset: 5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 9pt)[Modelo]],
      [#text(fill: black, weight: "bold", size: 9pt)[Responsabilidad del Proveedor]],
      [#text(fill: black, weight: "bold", size: 9pt)[Uso en el Sistema Web]],
    ),
    [*IaaS* (Infraestructura)], [Suministra máquinas virtuales, red y almacenamiento físico; el usuario administra el sistema operativo.], [No requerido; implicaría carga innecesaria de mantenimiento Linux.],
    [*PaaS* (Entorno gestionado)], [Administra ejecución, escalado automático, certificados TLS y despliegues sin gestionar servidores.], [Despliegue del sistema web en *Vercel* y base de datos en *MongoDB Atlas*.],
    [*SaaS* (Software como servicio)], [Entrega servicios listos para consumir mediante API o interfaz web con cobro por uso.], [Consumo de *Google Gemini API* y servicios de pasarela *QR Simple*.],
  ),
  caption: [Comparativa de Modelos de Computación en la Nube según el Estándar NIST],
  kind: table,
) <tab-modelos-nube>
#fuente[Elaborado con base en Mell y Grance (2011, pp. 2–3).]

=== Arquitectura Web Moderna con Next.js 14, React 18 y Tailwind CSS

El sistema web adopta una arquitectura full-stack desacoplada sobre *Next.js 14* con App Router @vercel2024. Este marco de trabajo combina renderizado en servidor (SSR) para carga inicial rápida y posicionamiento, junto con componentes interactivos en cliente construidos con *React 18* para vistas dinámicas como el punto de venta (`/pos`), el tablero de cocina (`/kitchen`) y el widget conversacional @flanagan2020.

La capa de estilos se construye con *Tailwind CSS*, un enfoque basado en clases utilitarias que asegura coherencia visual y adaptación responsiva entre monitores de caja, tabletas de meseros y teléfonos de clientes. Desde el punto de vista de la experiencia de usuario, #cite(<norman2013>, form: "prose", supplement: "p. 72") subraya que una interfaz clara debe mostrar de forma visible las acciones disponibles y devolver retroalimentación inmediata en cada paso; en el sistema web esto se traduce en estados explícitos de mesa, notificaciones emergentes y transiciones claras en cada comanda.

=== Lenguajes de Programación, Frameworks y Librerías del Proyecto

Para garantizar mantenibilidad y coherencia en todo el ciclo de vida del software, la pila tecnológica unifica el lenguaje de programación en servidor y cliente sobre el ecosistema JavaScript/Node.js @flanagan2020. La @tab-stack-teorico sintetiza las tecnologías principales adoptadas en el sistema web y su función arquitectónica.

#figure(
  table(
    columns: (1.3fr, 1.1fr, 2.6fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 8.8pt)[Tecnología]],
      [#text(fill: black, weight: "bold", size: 8.8pt)[Categoría]],
      [#text(fill: black, weight: "bold", size: 8.8pt)[Función Técnica en el Sistema Web]],
    ),
    [*JavaScript (ES6+)*], [Lenguaje], [Lenguaje único para componentes de interfaz, Route Handlers REST, lógica de negocio y pruebas unitarias.],
    [*Node.js 20 LTS*], [Entorno], [Motor de ejecución asíncrono orientado a eventos que soporta Next.js 14, Mongoose y los servicios API.],
    [*React 18*], [Librería UI], [Construcción declarativa de vistas reactivas (`/pos`, `/kitchen`, `/reservations`, `ChatWidget`) con estado compartido.],
    [*Next.js 14 (App Router)*], [Framework], [Enrutamiento híbrido SSR/CSR y ejecución serverless de los endpoints REST bajo `src/app/api/`.],
    [*Tailwind CSS*], [Estilos], [Sistema de clases utilitarias para diseño responsivo consistente en teléfonos, tabletas y monitores de caja.],
    [*Mongoose ODM*], [ODM NoSQL], [Definición de esquemas, validaciones de tipo BSON, índices y consultas hacia MongoDB Atlas.],
    [*NextAuth v4 y `bcryptjs`*], [Seguridad], [Autenticación por credenciales y Google OAuth 2.0, sesiones JWT `httpOnly` y cifrado adaptativo de contraseñas.],
    [*`@google/genai`*], [SDK IA], [Cliente oficial para invocar `gemini-3.5-flash-lite` con `systemInstruction` de contexto cerrado.],
    [*Vitest*], [Pruebas], [Ejecución rápida de pruebas unitarias de caja blanca sobre recálculo de totales, adelanto del 30% y puntos Rewards.],
  ),
  caption: [Lenguajes de Programación, Frameworks y Librerías Aplicados en el Proyecto],
  kind: table,
) <tab-stack-teorico>
#fuente[Elaboración propia con base en el manifiesto `package.json` del sistema web (2026).]

=== Despliegue Continuo (CI/CD) en Vercel

El entorno de producción se soporta sobre *Vercel*, que integra compilación automática desde repositorios Git, certificados HTTPS gestionados, red de entrega de contenido (CDN) perimetral y ejecución serverless de los Route Handlers de Next.js @vercel2024. Este esquema reduce la latencia para los clientes en Bolivia y evita interrupciones durante las actualizaciones del catálogo o de la lógica de negocio.
