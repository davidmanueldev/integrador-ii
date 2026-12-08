#import "../config/formato.typ": *

== Ingeniería de Requerimientos y Planificación Shape Up

=== Diagnóstico Operativo, Actores y Módulos del Sistema Web

Con base en el relevamiento de la situación actual (Anexos A, B y E), se definieron cuatro actores principales (véase @tab-actores) y seis módulos funcionales integrados (véase @tab-modulos) que articulan la operación completa del Restaurante Bambú.

#figure(
  table(
    columns: (2.6cm, 2.2fr, 2.0fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: left,
    table.header(
      [#text(weight: "bold", size: 8.5pt)[Actor]],
      [#text(weight: "bold", size: 8.5pt)[Responsabilidades Principales]],
      [#text(weight: "bold", size: 8.5pt)[Rutas de Acceso]],
    ),
    [*Cliente*], [Consulta carta, reserva mesa, arma pedidos, paga QR/tarjeta, consulta IA y canjea puntos.], [`/`, `/menu`, `/pedidos`, `/reservations`, `/cart`, `/recompensas`],
    [*Mesero / Cajero*], [Registra pedidos de salón (`DINE_IN`), gestiona mesas ocupadas y cierra caja diaria.], [`/pos`, `/orders`],
    [*Personal de Cocina*], [Recibe comandas en vivo y actualiza estados (`PENDING` → `PREPARING` → `READY`).], [`/kitchen`],
    [*Administrador*], [Administra menú, categorías, mesas, usuarios, reservaciones y panel de analítica.], [`/analytics`, `/admin/reservations`, `/menu-items`, `/users`],
  ),
  caption: [Actores Principales del Sistema Web Restaurante Bambú],
  kind: table,
) <tab-actores>
#fuente[Elaboración propia (2026).]

#figure(
  table(
    columns: (1.0cm, 2.8cm, 1fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: (center, left, left),
    table.header(
      [#text(weight: "bold", size: 8.5pt)[N.º]],
      [#text(weight: "bold", size: 8.5pt)[Módulo Funcional]],
      [#text(weight: "bold", size: 8.5pt)[Alcance Operativo Implementado]],
    ),
    [M1], [Reservaciones y Mesas], [Control en tiempo real de 8 mesas (Salón Principal, Terraza, VIP) sin solapamientos.],
    [M2], [Catálogo y Pedidos Web], [Menú filtrable, armado de platos personalizados, carrito y regla de adelanto del 30%.],
    [M3], [Punto de Venta (POS)], [Registro táctil de órdenes de salón, cobro mixto y arqueo diario automatizado.],
    [M4], [Tablero de Cocina (KDS)], [Pantalla digital sin papel con actualización en vivo del estado de preparación.],
    [M5], [Pagos QR Simple y Tarjeta], [Generación de referencias `QR-BOB-*`, verificación servidor y acreditación automática.],
    [M6], [Asistente IA, Rewards y Analítica], [Chatbot Google Gemini en contexto cerrado, puntos Bambú Rewards y KPIs históricos.],
  ),
  caption: [Módulos Funcionales del Sistema Web Restaurante Bambú],
  kind: table,
) <tab-modulos>
#fuente[Elaboración propia (2026).]

=== Especificación de Requerimientos Funcionales

Los requerimientos funcionales definen las capacidades operativas concretas que el sistema web provee a cada actor. La @tab-rf cataloga los 24 requerimientos implementados y verificados en los seis módulos del sistema.

#figure(
  table(
    columns: (1.1cm, 2.3cm, 1fr, 1.9cm, 1.3cm),
    stroke: apa-stroke,
    fill: white,
    inset: 4pt,
    align: (center, left, left, left, center),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.3pt)[ID]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Módulo]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Descripción del Requerimiento Funcional]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Actor]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Prioridad]],
    ),
    [#text(size: 8pt)[RF-01]], [#text(size: 8pt)[Acceso y Roles]], [#text(size: 8pt)[Registrar cuentas de cliente con correo único y contraseña cifrada con `bcryptjs`.]], [#text(size: 8pt)[Cliente]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-02]], [#text(size: 8pt)[Acceso y Roles]], [#text(size: 8pt)[Iniciar sesión mediante credenciales locales o Google OAuth 2.0 con sesión JWT.]], [#text(size: 8pt)[Todos]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-03]], [#text(size: 8pt)[Acceso y Roles]], [#text(size: 8pt)[Restringir rutas administrativas validando el rol `admin` en servidor (`isAdmin()`).]], [#text(size: 8pt)[Administrador]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-04]], [#text(size: 8pt)[Catálogo]], [#text(size: 8pt)[Explorar el catálogo gastronómico filtrado por categorías (carnes, guarniciones, bebidas).]], [#text(size: 8pt)[Cliente]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-05]], [#text(size: 8pt)[Catálogo]], [#text(size: 8pt)[Crear, editar y eliminar categorías y platos con precios base, tamaños y extras.]], [#text(size: 8pt)[Administrador]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-06]], [#text(size: 8pt)[Reservaciones]], [#text(size: 8pt)[Consultar disponibilidad en tiempo real de las 8 mesas por fecha, horario y personas.]], [#text(size: 8pt)[Cliente]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-07]], [#text(size: 8pt)[Reservaciones]], [#text(size: 8pt)[Crear reservación generando código único (`reservationCode`) y bloqueando doble reserva.]], [#text(size: 8pt)[Cliente]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-08]], [#text(size: 8pt)[Reservaciones]], [#text(size: 8pt)[Confirmar, completar, cancelar o marcar inasistencia (`NO_SHOW`) desde el panel admin.]], [#text(size: 8pt)[Administrador]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-09]], [#text(size: 8pt)[Reservaciones]], [#text(size: 8pt)[Administrar mesas físicas, capacidades y ambientes (Salón Principal, Terraza, VIP).]], [#text(size: 8pt)[Administrador]], [#text(size: 8pt)[Media]],
    [#text(size: 8pt)[RF-10]], [#text(size: 8pt)[Pedidos Web]], [#text(size: 8pt)[Armar platos personalizados seleccionando carnes, guarnición y extras en `/pedidos`.]], [#text(size: 8pt)[Cliente]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-11]], [#text(size: 8pt)[Pedidos Web]], [#text(size: 8pt)[Gestionar carrito persistente, horario de recojo y recálculo de totales en servidor.]], [#text(size: 8pt)[Cliente]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-12]], [#text(size: 8pt)[Pedidos Web]], [#text(size: 8pt)[Aplicar regla de adelanto obligatorio del 30% o pago total en órdenes de 3 o más platos.]], [#text(size: 8pt)[Cliente]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-13]], [#text(size: 8pt)[POS y Caja]], [#text(size: 8pt)[Registrar pedidos presenciales (`DINE_IN`) asignando número de mesa y notas de cocción.]], [#text(size: 8pt)[Mesero / Cajero]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-14]], [#text(size: 8pt)[POS y Caja]], [#text(size: 8pt)[Liquidar órdenes en efectivo, tarjeta o QR Simple registrando el arqueo de caja diario.]], [#text(size: 8pt)[Mesero / Cajero]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-15]], [#text(size: 8pt)[Cocina KDS]], [#text(size: 8pt)[Visualizar comandas entrantes en `/kitchen` ordenadas cronológicamente sin papel.]], [#text(size: 8pt)[Cocina]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-16]], [#text(size: 8pt)[Cocina KDS]], [#text(size: 8pt)[Actualizar estado del pedido (`PENDING`, `PREPARING`, `READY`, `DELIVERED`).]], [#text(size: 8pt)[Cocina]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-17]], [#text(size: 8pt)[Pagos QR]], [#text(size: 8pt)[Generar referencia única QR Simple en bolivianos (`BOB`) con vigencia de 30 minutos.]], [#text(size: 8pt)[Cliente / Caja]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-18]], [#text(size: 8pt)[Pagos QR]], [#text(size: 8pt)[Verificar el pago mediante `/api/payments/qr/verify` y marcar el pedido como pagado.]], [#text(size: 8pt)[Sistema]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-19]], [#text(size: 8pt)[Asistente IA]], [#text(size: 8pt)[Responder consultas en lenguaje natural sobre menú, precios y horarios vía Google Gemini.]], [#text(size: 8pt)[Cliente]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-20]], [#text(size: 8pt)[Asistente IA]], [#text(size: 8pt)[Aplicar contexto cerrado rechazando preguntas ajenas al Restaurante Bambú.]], [#text(size: 8pt)[Sistema]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-21]], [#text(size: 8pt)[Asistente IA]], [#text(size: 8pt)[Sugerir platos usando el historial de los últimos 5 pedidos del cliente autenticado.]], [#text(size: 8pt)[Cliente]], [#text(size: 8pt)[Media]],
    [#text(size: 8pt)[RF-22]], [#text(size: 8pt)[Bambú Rewards]], [#text(size: 8pt)[Acreditar 1 punto por cada Bs. 1 consumido y permitir canje con código verificable.]], [#text(size: 8pt)[Cliente]], [#text(size: 8pt)[Media]],
    [#text(size: 8pt)[RF-23]], [#text(size: 8pt)[Analítica]], [#text(size: 8pt)[Mostrar ingresos del día, semana y totales, ranking de platos y mezcla de métodos de pago.]], [#text(size: 8pt)[Administrador]], [#text(size: 8pt)[Alta]],
    [#text(size: 8pt)[RF-24]], [#text(size: 8pt)[Analítica]], [#text(size: 8pt)[Visualizar distribución horaria de pedidos (24 h) y listado de clientes más frecuentes.]], [#text(size: 8pt)[Administrador]], [#text(size: 8pt)[Media]],
  ),
  caption: [Catálogo de Requerimientos Funcionales del Sistema Web Restaurante Bambú],
  kind: table,
) <tab-rf>
#fuente[Elaboración propia (2026).]

=== Especificación de Requerimientos No Funcionales

Los requerimientos no funcionales fijan los atributos de calidad, seguridad, desempeño y cumplimiento normativo que condicionan la arquitectura. La @tab-rnf resume los 12 requerimientos adoptados.

#figure(
  table(
    columns: (1.2cm, 2.3cm, 1fr, 2.1cm),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: (center, left, left, left),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.5pt)[ID]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Categoría]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Descripción del Requerimiento No Funcional]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Criterio de Verificación]],
    ),
    [#text(size: 8.2pt)[RNF-01]], [#text(size: 8.2pt)[Desempeño]], [#text(size: 8.2pt)[Los endpoints REST deben responder con latencia media inferior a 500 ms bajo carga.]], [#text(size: 8.2pt)[320 ms medidos (200 usuarios).]],
    [#text(size: 8.2pt)[RNF-02]], [#text(size: 8.2pt)[Disponibilidad]], [#text(size: 8.2pt)[Acceso web continuo 24/7 para reservas y consultas sin depender de un servidor local.]], [#text(size: 8.2pt)[Despliegue Vercel + Atlas.]],
    [#text(size: 8.2pt)[RNF-03]], [#text(size: 8.2pt)[Seguridad]], [#text(size: 8.2pt)[Todas las contraseñas deben almacenarse con hash irreversible `bcryptjs` y sesiones JWT.]], [#text(size: 8.2pt)[Auditoría NextAuth + ISO 27002.]],
    [#text(size: 8.2pt)[RNF-04]], [#text(size: 8.2pt)[Integridad]], [#text(size: 8.2pt)[Los montos de pago y adelantos del 30% deben recalcularse siempre en el servidor.]], [#text(size: 8.2pt)[Pruebas unitarias Vitest.]],
    [#text(size: 8.2pt)[RNF-05]], [#text(size: 8.2pt)[Privacidad]], [#text(size: 8.2pt)[Las claves API (`GEMINI_API_KEY`, `MONGO_URL`, `SECRET`) nunca deben exponerse al cliente.]], [#text(size: 8.2pt)[Variables `.env` solo servidor.]],
    [#text(size: 8.2pt)[RNF-06]], [#text(size: 8.2pt)[Control IA]], [#text(size: 8.2pt)[El asistente debe rechazar temas fuera de dominio e impedir invención de precios.]], [#text(size: 8.2pt)[Pruebas negativas en `/api/chat`.]],
    [#text(size: 8.2pt)[RNF-07]], [#text(size: 8.2pt)[Usabilidad]], [#text(size: 8.2pt)[Interfaz responsiva operable en celulares, tabletas de mesero y monitores de caja.]], [#text(size: 8.2pt)[90% aceptación UAT.]],
    [#text(size: 8.2pt)[RNF-08]], [#text(size: 8.2pt)[Accesibilidad]], [#text(size: 8.2pt)[Cumplimiento de contraste mínimo 4,5:1, etiquetas semánticas y navegación por teclado.]], [#text(size: 8.2pt)[Pautas WCAG 2.2 Nivel AA.]],
    [#text(size: 8.2pt)[RNF-09]], [#text(size: 8.2pt)[Fiabilidad]], [#text(size: 8.2pt)[Prevención estricta de solapamientos de mesas en la misma fecha y franja horaria.]], [#text(size: 8.2pt)[Validación en `/api/reservations`.]],
    [#text(size: 8.2pt)[RNF-10]], [#text(size: 8.2pt)[Mantenibilidad]], [#text(size: 8.2pt)[Separación modular entre vistas (`app/`), componentes (`components/`) y modelos (`models/`).]], [#text(size: 8.2pt)[Índice 82/100; 41/41 rutas OK.]],
    [#text(size: 8.2pt)[RNF-11]], [#text(size: 8.2pt)[Compatibilidad]], [#text(size: 8.2pt)[Funcionamiento consistente en Chrome, Edge, Firefox y navegadores móviles modernos.]], [#text(size: 8.2pt)[13/13 rutas en HTTP 200.]],
    [#text(size: 8.2pt)[RNF-12]], [#text(size: 8.2pt)[Normativa]], [#text(size: 8.2pt)[Alineación con CPE Art. 130, Ley 164, Ley 1080 y formato interoperable QR ASFI.]], [#text(size: 8.2pt)[Verificación legal y sandbox.]],
  ),
  caption: [Catálogo de Requerimientos No Funcionales del Sistema Web],
  kind: table,
) <tab-rnf>
#fuente[Elaboración propia (2026).]

=== Planificación y Ejecución de Ciclos Shape Up

Siguiendo la metodología *Shape Up* @singer2019, el desarrollo se organizó en cuatro ciclos de apetito fijo con entregas verticales completas y un periodo de *Cooldown* final para pruebas, seguridad y estabilización. La @tab-ciclos-shapeup detalla el alcance (*pitch*), los *scopes* construidos y el entregable verificado de cada ciclo.

#figure(
  table(
    columns: (1.4cm, 1.5cm, 2.2fr, 2.2fr, 1.4cm),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: (center, center, left, left, center),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.5pt)[Ciclo]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Apetito]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Pitch y Scopes Verticales]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Entregable Verificado]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Estado]],
    ),
    [*Ciclo 1*], [3 sem.\ (S1–S3)], [Shaping arquitectónico, conexión MongoDB Atlas/Mongoose, autenticación NextAuth (JWT + bcryptjs) y CRUD de menú/categorías.], [Login, registro, roles `isAdmin`, rutas `/menu`, `/categories` y `/menu-items`.], [Cerrado],
    [*Ciclo 2*], [4 sem.\ (S4–S7)], [Gestión de 8 mesas sin solapamientos, punto de venta presencial (`/pos`) y tablero de cocina KDS sincronizado.], [Rutas `/reservations`, `/admin/reservations`, `/pos` y `/kitchen` operativas.], [Cerrado],
    [*Ciclo 3*], [3 sem.\ (S8–S10)], [Armado de platos (`/pedidos`), carrito, regla de adelanto 30% y cobro electrónico con tarjeta y QR Simple (sandbox).], [Endpoints `/api/orders`, `/api/payments/qr` y `/api/payments/qr/verify`.], [Cerrado],
    [*Ciclo 4 +\ Cooldown*], [4 sem.\ (S11–S14)], [Asistente Google Gemini de contexto cerrado, Bambú Rewards, panel `/analytics`, pruebas Vitest/E2E, auditoría ISO y UAT.], [`/api/chat`, `/recompensas`, `/analytics`, 13/13 rutas verificadas y 90% UAT.], [Cerrado],
  ),
  caption: [Ejecución de Ciclos de Desarrollo bajo Metodología Shape Up],
  kind: table,
) <tab-ciclos-shapeup>
#fuente[Elaboración propia con base en Singer (2019).]
