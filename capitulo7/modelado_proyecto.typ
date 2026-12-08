#import "../config/formato.typ": *

== Arquitectura General, API REST y Esquema de Base de Datos

=== Arquitectura Lógica en Tres Capas

El sistema web sigue una arquitectura en tres capas desacopladas sobre Next.js 14 App Router @vercel2024:

+ *Capa de Presentación (Cliente y SSR):* Construida con React 18 y Tailwind CSS bajo `src/app/` y `src/components/`. Gestiona las vistas públicas (`/`, `/menu`, `/pedidos`, `/reservations`, `/cart`, `/recompensas`) y el panel operativo (`/pos`, `/kitchen`, `/analytics`, `/admin/reservations`, `/menu-items`, `/users`), junto al estado global en `AppContext.js`.
+ *Capa de Lógica de Negocio (Route Handlers REST):* Implementada en `src/app/api/`, donde cada endpoint verifica sesiones JWT mediante NextAuth, aplica reglas de negocio críticas en servidor (bloqueo de solapamientos en mesas, cálculo del adelanto del 30% en pedidos grandes, inyección de contexto cerrado en Google Gemini y cálculo de métricas analíticas) y controla permisos mediante `isAdmin()`.
+ *Capa de Persistencia y Servicios Externos:* Soportada por MongoDB Atlas a través de Mongoose ODM (`src/models/`) para las ocho colecciones del dominio, conectada de manera segura con Google Gemini (`@google/genai`) y la validación sandbox de QR Simple.

=== Catálogo de Endpoints REST Implementados

La @tab-api-rest resume los endpoints REST reales desplegados en el repositorio del sistema web, sus métodos HTTP, control de autorización y propósito operativo.

#figure(
  table(
    columns: (3.8cm, 1.8cm, 1.7cm, 1fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4pt,
    align: (left, center, center, left),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.3pt)[Endpoint]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Métodos]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Acceso]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Responsabilidad Principal]],
    ),
    [#text(size: 7.8pt)[`/api/auth/[...nextauth]`]], [#text(size: 7.8pt)[GET, POST]], [#text(size: 7.8pt)[Público]], [#text(size: 7.8pt)[Autenticación JWT (`bcryptjs` / Google OAuth) y manejo de sesión.]],
    [#text(size: 7.8pt)[`/api/register`]], [#text(size: 7.8pt)[POST]], [#text(size: 7.8pt)[Público]], [#text(size: 7.8pt)[Registro de nuevos comensales con cifrado de contraseña.]],
    [#text(size: 7.8pt)[`/api/profile`, `/api/users`]], [#text(size: 7.8pt)[GET, PUT]], [#text(size: 7.8pt)[Sesión / Admin]], [#text(size: 7.8pt)[Actualización de perfil, direcciones y gestión de roles administrativos.]],
    [#text(size: 7.8pt)[`/api/categories`]], [#text(size: 7.8pt)[GET, POST, PUT, DEL]], [#text(size: 7.8pt)[Público / Admin]], [#text(size: 7.8pt)[Catálogo de categorías (`main`, `side`, `drink`, `other`).]],
    [#text(size: 7.8pt)[`/api/menu-items`]], [#text(size: 7.8pt)[GET, POST, PUT, DEL]], [#text(size: 7.8pt)[Público / Admin]], [#text(size: 7.8pt)[CRUD de platos, precios base, tamaños y extras opcionales.]],
    [#text(size: 7.8pt)[`/api/tables`]], [#text(size: 7.8pt)[GET, POST, PUT]], [#text(size: 7.8pt)[Público / Admin]], [#text(size: 7.8pt)[Consulta e inicialización automática de las 8 mesas del restaurante.]],
    [#text(size: 7.8pt)[`/api/reservations`]], [#text(size: 7.8pt)[GET, POST, PATCH]], [#text(size: 7.8pt)[Público / Admin]], [#text(size: 7.8pt)[Validación de disponibilidad sin solapamientos y gestión de estados.]],
    [#text(size: 7.8pt)[`/api/orders`]], [#text(size: 7.8pt)[GET, POST, PATCH]], [#text(size: 7.8pt)[Sesión / Staff]], [#text(size: 7.8pt)[Creación de pedidos (`DINE_IN` / `TAKEOUT`) y control de estados KDS.]],
    [#text(size: 7.8pt)[`/api/payments/qr`]], [#text(size: 7.8pt)[POST]], [#text(size: 7.8pt)[Público / Sesión]], [#text(size: 7.8pt)[Generación de orden con código QR Simple (`BOB`) y regla de adelanto 30%.]],
    [#text(size: 7.8pt)[`/api/payments/qr/verify`]], [#text(size: 7.8pt)[POST]], [#text(size: 7.8pt)[Público / Sesión]], [#text(size: 7.8pt)[Verificación de referencia `QR-BOB-*`, confirmación y acreditación Rewards.]],
    [#text(size: 7.8pt)[`/api/checkout`, `/api/orders/checkout`]], [#text(size: 7.8pt)[POST]], [#text(size: 7.8pt)[Sesión]], [#text(size: 7.8pt)[Procesamiento de pago con tarjeta o efectivo en pedidos confirmados.]],
    [#text(size: 7.8pt)[`/api/chat`]], [#text(size: 7.8pt)[POST]], [#text(size: 7.8pt)[Público / Sesión]], [#text(size: 7.8pt)[Asistente Google Gemini (`gemini-3.5-flash-lite`) con contexto cerrado.]],
    [#text(size: 7.8pt)[`/api/rewards`]], [#text(size: 7.8pt)[GET, POST, PATCH]], [#text(size: 7.8pt)[Sesión / Admin]], [#text(size: 7.8pt)[Consulta de saldo Bambú Rewards, canje de premios y entrega por código.]],
    [#text(size: 7.8pt)[`/api/analytics`, `/api/predictions`]], [#text(size: 7.8pt)[GET]], [#text(size: 7.8pt)[Admin]], [#text(size: 7.8pt)[KPIs de ingresos, ranking de platos, horarios pico y proyección descriptiva.]],
    [#text(size: 7.8pt)[`/api/recommendations`]], [#text(size: 7.8pt)[GET]], [#text(size: 7.8pt)[Público / Sesión]], [#text(size: 7.8pt)[Sugerencia de platos basada en historial del usuario y rotación global.]],
  ),
  caption: [Catálogo de Endpoints REST del Sistema Web Restaurante Bambú],
  kind: table,
) <tab-api-rest>
#fuente[Elaboración propia con base en `src/app/api/` (2026).]

=== Esquemas de Base de Datos Documental (Mongoose)

Los esquemas implementados en `src/models/` garantizan la integridad de tipos, enumeraciones y relaciones de referencia en MongoDB Atlas. A continuación se muestran los modelos centrales de órdenes y reservaciones tal como operan en el sistema web:

#codigo[```javascript
// src/models/Order.js — Esquema real de pedidos (Salón y Para llevar)
const OrderSchema = new Schema({
  orderNumber: String,
  userEmail: String,
  cartProducts: Object,
  selectedTime: String,
  paymentMethod: String,       // 'qr_simple' | 'card' | 'cash'
  advanceAmount: Number,       // Adelanto obligatorio 30% en pedidos >= 3 platos
  qrReference: String,         // Referencia única QR-BOB-XXXXXX
  orderType: { type: String, enum: ['DINE_IN', 'TAKEOUT'], default: 'TAKEOUT' },
  tableNumber: Number,
  status: {
    type: String,
    enum: ['PENDING', 'PREPARING', 'READY', 'DELIVERED', 'CANCELLED'],
    default: 'PENDING',
  },
  notes: String,
  total: Number,
  paid: { type: Boolean, default: false },
}, { timestamps: true });

// src/models/Reservation.js — Esquema real de reservaciones sin solapamientos
const ReservationSchema = new Schema({
  reservationCode: { type: String, required: true, unique: true },
  userEmail: { type: String, required: true, index: true },
  customerName: { type: String, required: true },
  phone: { type: String, required: true },
  tableId: { type: mongoose.Types.ObjectId, ref: 'Table', required: true },
  tableNumber: { type: Number, required: true },
  date: { type: String, required: true, index: true }, // YYYY-MM-DD
  timeSlot: { type: String, required: true },          // HH:mm
  partySize: { type: Number, required: true, min: 1 },
  status: {
    type: String,
    enum: ['PENDING', 'CONFIRMED', 'CANCELLED', 'COMPLETED', 'NO_SHOW'],
    default: 'PENDING',
  },
  notes: { type: String, default: '' },
}, { timestamps: true });
```]
