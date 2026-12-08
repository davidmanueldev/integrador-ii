#import "../config/formato.typ": *

== Desarrollo del Sistema Web e Interfaces Implementadas

=== Stack Tecnológico Implementado

El sistema web se construyó integrando tecnologías modernas de código abierto y servicios cloud gestionados que permiten operación continua sin infraestructura física local. La @tab-stack-real resume las versiones verificadas en el archivo `package.json` del proyecto.

#figure(
  table(
    columns: (1.5fr, 1.8fr, 2.5fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 8.5pt)[Capa]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Tecnología y Versión]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Función en el Sistema Web]],
    ),
    [Frontend y Servidor], [Next.js 14.0 · React 18 · Tailwind CSS 3], [Renderizado híbrido SSR, 41 rutas compiladas y diseño responsivo.],
    [Base de Datos], [MongoDB Atlas (`mongodb` 6.2) · Mongoose 7.6], [Persistencia documental de 8 colecciones en la nube con replicación.],
    [Autenticación], [NextAuth 4.24 · `@auth/mongodb-adapter` · `bcryptjs`], [Sesiones JWT seguras, hash de contraseñas y acceso por rol `admin`.],
    [IA Generativa], [Google Gemini (`@google/genai` 2.25)], [Asistente conversacional `gemini-3.5-flash-lite` con contexto cerrado.],
    [Pagos Electrónicos], [QR Simple Bolivia (sandbox) · Tarjeta · Efectivo], [Generación de carga `BO.QRSIMPLE`, verificación y regla de adelanto 30%.],
    [Calidad y Despliegue], [Vitest · Vercel Cloud · Git / GitHub], [Pruebas unitarias de lógica crítica, despliegue continuo y control de versiones.],
  ),
  caption: [Stack Tecnológico Real Implementado en el Sistema Web],
  kind: table,
) <tab-stack-real>
#fuente[Elaboración propia con base en `restaurante-bambu/package.json` (2026).]

=== Implementación de Módulos Críticos (Código Fuente Real)

*1. Autenticación Segura y Verificación de Rol Administrativo (`NextAuth`):*
El archivo `src/app/api/auth/[...nextauth]/route.js` configura la estrategia JWT, cifra credenciales mediante `bcryptjs` y expone `isAdmin()` para resguardar las rutas operativas en el servidor:

#codigo[```javascript
// src/app/api/auth/[...nextauth]/route.js
export const authOptions = {
  secret: process.env.SECRET,
  adapter: MongoDBAdapter(clientPromise),
  session: { strategy: 'jwt' },
  providers: [
    GoogleProvider({
      clientId: process.env.GOOGLE_CLIENT_ID,
      clientSecret: process.env.GOOGLE_CLIENT_SECRET,
    }),
    CredentialsProvider({
      id: 'credentials',
      async authorize(credentials) {
        await mongoose.connect(process.env.MONGO_URL);
        const user = await User.findOne({ email: credentials?.email });
        const ok = user && bcrypt.compareSync(credentials?.password, user.password);
        return ok ? user : null;
      },
    }),
  ],
};

export async function isAdmin() {
  const session = await getServerSession(authOptions);
  if (!session?.user?.email) return false;
  const info = await UserInfo.findOne({ email: session.user.email });
  return Boolean(info?.admin);
}
```]

*2. Generación de Cobro QR Simple y Regla de Adelanto del 30%:*
El endpoint `src/app/api/payments/qr/route.js` recalcula siempre el subtotal en el servidor con `calculateOrderTotal()` para impedir manipulaciones desde el navegador y aplica el adelanto del 30% en pedidos de tres o más platos:

#codigo[```javascript
// src/app/api/payments/qr/route.js
const subtotal = calculateOrderTotal(cartProducts);
const amount = isAdvance && isLargeOrder ? Math.round(subtotal * 0.3) : subtotal;
const orderNumber = `BMB-${Date.now().toString().slice(-5)}`;
const qrReference = `QR-BOB-${Math.random().toString(36).substring(2, 8).toUpperCase()}`;
const expiresAt = new Date(Date.now() + 30 * 60 * 1000).toISOString();

return Response.json({
  orderId: orderDoc._id.toString(),
  orderNumber, qrReference, amount, total: subtotal, currency: 'BOB', expiresAt,
  payload: `BO.QRSIMPLE|BAMBU|${qrReference}|BOB|${amount}|${orderNumber}`,
}, { status: 201 });
```]

*3. Asistente Conversacional con Google Gemini en Contexto Cerrado:*
En `src/app/api/chat/route.js`, el servidor recupera en paralelo el catálogo vigente y los últimos cinco pedidos del cliente desde MongoDB Atlas, construye el `systemInstruction` con restricciones estrictas de dominio y consulta a `gemini-3.5-flash-lite`:

#codigo[```javascript
// src/app/api/chat/route.js (extracto real)
const [menuItems, categories] = await Promise.all([MenuItem.find(), Category.find()]);
const ai = new GoogleGenAI({ apiKey: process.env.GEMINI_API_KEY });

const response = await ai.models.generateContent({
  model: "gemini-3.5-flash-lite",
  config: { systemInstruction: systemPrompt },
  contents: [
    ...conversationHistory.map(m => ({ role: m.role, parts: [{ text: m.text }] })),
    { role: "user", parts: [{ text: message }] },
  ],
});
```]

=== Evidencia Visual de las Interfaces Implementadas

Las figuras siguientes documentan las interfaces reales del sistema web en ejecución sobre el entorno verificado. La @fig-ui-inicio presenta la vista de entrada pública con acceso al catálogo, pedidos, reservaciones y el widget conversacional de Google Gemini.

#figure(
  image("../assets/images/sistema/ui_inicio.png", width: 88%),
  caption: [Vista Principal del Sistema Web Restaurante Bambú (`/`)],
) <fig-ui-inicio>
#fuente[Elaboración propia — captura del Sistema Web Restaurante Bambú en ejecución (2026).]

La @fig-ui-reservas muestra el módulo de reservaciones en tiempo real (`/reservations`), donde el cliente elige fecha, franja horaria, número de comensales y mesa disponible entre Salón Principal, Terraza y Zona VIP, eliminando los cruces de horario.

#figure(
  image("../assets/images/sistema/ui_reservaciones.png", width: 88%),
  caption: [Módulo de Reservaciones en Tiempo Real sobre las Ocho Mesas (`/reservations`)],
) <fig-ui-reservas>
#fuente[Elaboración propia — captura del Sistema Web Restaurante Bambú en ejecución (2026).]

La @fig-ui-pos exhibe la interfaz táctil del punto de venta (`/pos`), diseñada para registrar órdenes presenciales por mesa, liquidar pagos en efectivo, tarjeta o QR Simple y llevar el control de caja diaria.

#figure(
  image("../assets/images/sistema/ui_pos.png", width: 88%),
  caption: [Módulo de Punto de Venta (POS) y Gestión de Caja Diaria (`/pos`)],
) <fig-ui-pos>
#fuente[Elaboración propia — captura del Sistema Web Restaurante Bambú en ejecución (2026).]

La @fig-ui-kds documenta el tablero digital de cocina KDS (`/kitchen`), que recibe al instante las comandas registradas en salón o web y permite avanzar cada orden desde `PENDING` hasta `READY` sin utilizar papel.

#figure(
  image("../assets/images/sistema/ui_cocina_kds.png", width: 88%),
  caption: [Tablero Digital de Comandas en Cocina KDS (`/kitchen`)],
) <fig-ui-kds>
#fuente[Elaboración propia — captura del Sistema Web Restaurante Bambú en ejecución (2026).]

Por último, la @fig-ui-analitica presenta el panel administrativo de analítica histórica (`/analytics`), donde se consolidan ingresos diarios, volumen de pedidos, horarios pico y ranking de platos más solicitados.

#figure(
  image("../assets/images/sistema/ui_analitica.png", width: 88%),
  caption: [Panel de Analítica Histórica de Demanda e Indicadores Clave (`/analytics`)],
) <fig-ui-analitica>
#fuente[Elaboración propia — captura del Sistema Web Restaurante Bambú en ejecución (2026).]
