#import "../config/formato.typ": *

== Pruebas de Software, Seguridad ISO 27001/27002 y Calidad ISO 25010

Durante la fase de *Cooldown* del Ciclo 4 se ejecutó un plan formal de verificación que integró pruebas funcionales de caja negra, pruebas estructurales de caja blanca, evaluación de rendimiento bajo carga, validación con usuarios finales (UAT) y auditorías técnicas bajo ISO/IEC 27001, ISO/IEC 27002 e ISO/IEC 25010. La @tab-herramientas-pruebas resume las herramientas empleadas en cada nivel.

#figure(
  table(
    columns: (2.6cm, 2.4cm, 1fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: left,
    table.header(
      [#text(weight: "bold", size: 8.5pt)[Herramienta]],
      [#text(weight: "bold", size: 8.5pt)[Tipo de Prueba]],
      [#text(weight: "bold", size: 8.5pt)[Propósito en la Verificación]],
    ),
    [*Vitest*], [Caja blanca / Unitarias], [Validación de 21 casos críticos de lógica de carrito, adelanto 30%, reservas, QR e IA.],
    [*Navegador / E2E*], [Caja negra / Funcional], [Recorrido extremo a extremo de las 13 vistas (HTTP 200) y pruebas negativas de consola.],
    [*Next.js Build*], [Compilación estática], [Verificación de integridad de las 41 rutas y endpoints sin errores de compilación.],
    [*Simulación HTTP*], [Carga y estrés], [Evaluación de latencia media (320 ms) y tasa de error con 50, 100 y 200 usuarios.],
    [*Auditoría WCAG / UAT*], [Usabilidad y aceptación], [Contraste 4,5:1 (WCAG 2.2 AA) y validación presencial con 10 usuarios finales (90%).],
  ),
  caption: [Herramientas Utilizadas para la Ejecución de Pruebas del Sistema Web],
  kind: table,
) <tab-herramientas-pruebas>
#fuente[Elaboración propia (2026).]

=== Pruebas de Caja Negra (Verificación Funcional y E2E)

Siguiendo a #cite(<myers2011>, form: "prose", supplement: "p. 43"), las pruebas de caja negra evaluaron el comportamiento externo del sistema web en sus 13 vistas principales, comprobando tanto escenarios nominales como pruebas negativas (intentos de doble reserva y preguntas fuera de dominio al asistente IA). Todas las rutas devolvieron código HTTP 200 sin errores en consola (13/13 aprobadas) y el proceso de compilación validó 41/41 rutas de Next.js sin errores. La @tab-caja-negra resume los casos críticos ejecutados.

#figure(
  table(
    columns: (1.3cm, 2.2cm, 2.4fr, 2.4fr, 1.5cm),
    stroke: apa-stroke,
    fill: white,
    inset: 4pt,
    align: (center, left, left, left, center),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.2pt)[ID]],
      [#text(fill: black, weight: "bold", size: 8.2pt)[Flujo / Ruta]],
      [#text(fill: black, weight: "bold", size: 8.2pt)[Entrada Aplicada]],
      [#text(fill: black, weight: "bold", size: 8.2pt)[Resultado Obtenido]],
      [#text(fill: black, weight: "bold", size: 8.2pt)[Estado]],
    ),
    [#text(size: 7.9pt)[CN-01]], [#text(size: 7.9pt)[Navegación global (13 vistas)]], [#text(size: 7.9pt)[Acceso directo a `/`, `/menu`, `/pedidos`, `/reservations`, `/cart`, `/recompensas`, `/pos`, `/kitchen`, `/analytics` y vistas admin.]], [#text(size: 7.9pt)[13/13 rutas en HTTP 200; cero errores de JavaScript en consola del navegador.]], [#text(size: 7.9pt, weight: "bold")[Aprobado]],
    [#text(size: 7.9pt)[CN-02]], [#text(size: 7.9pt)[Reserva nominal (`/reservations`)]], [#text(size: 7.9pt)[Selección de fecha, horario 19:00, 4 personas y Mesa 3 libre.]], [#text(size: 7.9pt)[Creación exitosa en MongoDB Atlas con código único `reservationCode`.]], [#text(size: 7.9pt, weight: "bold")[Aprobado]],
    [#text(size: 7.9pt)[CN-03]], [#text(size: 7.9pt)[Reserva duplicada (negativa)]], [#text(size: 7.9pt)[Segundo intento sobre Mesa 3 en la misma fecha y horario 19:00.]], [#text(size: 7.9pt)[El sistema bloqueó la operación e impidió el solapamiento.]], [#text(size: 7.9pt, weight: "bold")[Aprobado]],
    [#text(size: 7.9pt)[CN-04]], [#text(size: 7.9pt)[Sincronización POS → KDS]], [#text(size: 7.9pt)[Registro de orden presencial en `/pos` para Mesa 4 con guarniciones.]], [#text(size: 7.9pt)[Comanda visible al instante en `/kitchen` (`PENDING` → `READY`).]], [#text(size: 7.9pt, weight: "bold")[Aprobado]],
    [#text(size: 7.9pt)[CN-05]], [#text(size: 7.9pt)[Pago QR y adelanto 30%]], [#text(size: 7.9pt)[Carrito con 4 platos y solicitud de cobro mediante QR Simple.]], [#text(size: 7.9pt)[Generación de referencia `QR-BOB-*` con cálculo exacto del 30% y verificación OK.]], [#text(size: 7.9pt, weight: "bold")[Aprobado]],
    [#text(size: 7.9pt)[CN-06]], [#text(size: 7.9pt)[Asistente IA en dominio]], [#text(size: 7.9pt)[Consulta en español sobre precios de cortes y horarios del local.]], [#text(size: 7.9pt)[Respuesta precisa con precios reales inyectados desde `MenuItem`.]], [#text(size: 7.9pt, weight: "bold")[Aprobado]],
    [#text(size: 7.9pt)[CN-07]], [#text(size: 7.9pt)[Asistente IA fuera de dominio]], [#text(size: 7.9pt)[Pregunta sobre tareas de programación y política ajena al local.]], [#text(size: 7.9pt)[Rechazo cortés estandarizado cumpliendo regla de contexto cerrado.]], [#text(size: 7.9pt, weight: "bold")[Aprobado]],
    [#text(size: 7.9pt)[CN-08]], [#text(size: 7.9pt)[Control de acceso RBAC]], [#text(size: 7.9pt)[Petición sin privilegios a `/api/analytics` y `/admin/reservations`.]], [#text(size: 7.9pt)[Servidor respondió HTTP 403 ("No autorizado") sin filtrar datos.]], [#text(size: 7.9pt, weight: "bold")[Aprobado]],
  ),
  caption: [Resultados de las Pruebas Funcionales de Caja Negra y Flujos Extremo a Extremo],
  kind: table,
) <tab-caja-negra>
#fuente[Elaboración propia con base en pruebas E2E sobre el Sistema Web (2026).]

=== Pruebas de Caja Blanca (Verificación Estructural con Vitest)

La verificación estructural inspeccionó la lógica interna de cálculo, las validaciones en servidor y los tres servicios críticos integrados (MongoDB Atlas, QR Simple sandbox y Google Gemini) mediante 21 casos de prueba unitarios en *Vitest*, logrando una cobertura del 76% sobre la lógica crítica del negocio y el 100% de los casos aprobados (21/21). La @tab-caja-blanca sintetiza los módulos validados.

#figure(
  table(
    columns: (1.2cm, 2.5cm, 1fr, 1.5cm, 1.5cm),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: (center, left, left, center, center),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.3pt)[ID]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Módulo / Endpoint]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Lógica Interna Verificada]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Casos]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Resultado]],
    ),
    [#text(size: 8pt)[CB-01]], [#text(size: 8pt)[`calculateOrderTotal` y regla 30%]], [#text(size: 8pt)[Recálculo en servidor de platos, tamaños, extras, carrito vacío y adelanto obligatorio del 30% para 3 o más platos.]], [#text(size: 8pt)[6 / 6]], [#text(size: 8pt, weight: "bold")[Aprobado]],
    [#text(size: 8pt)[CB-02]], [#text(size: 8pt)[`/api/reservations` y `/api/tables`]], [#text(size: 8pt)[Inicialización automática de las 8 mesas, filtrado por capacidad y bloqueo de doble reserva por fecha y `timeSlot`.]], [#text(size: 8pt)[5 / 5]], [#text(size: 8pt, weight: "bold")[Aprobado]],
    [#text(size: 8pt)[CB-03]], [#text(size: 8pt)[`/api/payments/qr` y `/verify`]], [#text(size: 8pt)[Construcción del payload `BO.QRSIMPLE`, expiración de 30 minutos, verificación de referencia y acreditación Bambú Rewards.]], [#text(size: 8pt)[5 / 5]], [#text(size: 8pt, weight: "bold")[Aprobado]],
    [#text(size: 8pt)[CB-04]], [#text(size: 8pt)[`/api/chat` (Google Gemini)]], [#text(size: 8pt)[Inyección del menú e historial en `systemInstruction` (`gemini-3.5-flash-lite`), manejo de mensajes vacíos y control de errores.]], [#text(size: 8pt)[5 / 5]], [#text(size: 8pt, weight: "bold")[Aprobado]],
  ),
  caption: [Resultados de las Pruebas Estructurales de Caja Blanca (21 Casos en Vitest, 76% Cobertura)],
  kind: table,
) <tab-caja-blanca>
#fuente[Elaboración propia con base en ejecución de suite Vitest (2026).]

=== Pruebas de Rendimiento, Accesibilidad y Aceptación de Usuarios (UAT)

Para comprobar la estabilidad del sistema web en horarios pico se simularon escenarios de carga incremental hasta 200 usuarios concurrentes sobre los endpoints REST, manteniendo una latencia media de 320 ms y sincronización continua POS → KDS sin pérdida de comandas (véase @tab-rendimiento).

#figure(
  table(
    columns: (1.8fr, 1.4fr, 1.3fr, 1.4fr, 1.3fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: (left, center, center, center, center),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.5pt)[Escenario de Carga]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Usuarios Concurrentes]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Latencia Media]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Tasa de Error]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Resultado]],
    ),
    [Operación habitual], [50 usuarios], [185 ms], [0,0%], [Óptimo],
    [Pico de fin de semana], [100 usuarios], [245 ms], [0,0%], [Óptimo],
    [Carga alta / estrés], [200 usuarios], [320 ms], [0,4%], [Aprobado],
  ),
  caption: [Resultados de las Pruebas de Rendimiento y Concurrencia sobre Endpoints REST],
  kind: table,
) <tab-rendimiento>
#fuente[Elaboración propia (2026).]

En accesibilidad web bajo las pautas *WCAG 2.2 Nivel AA* @w3c2023, las pantallas verificaron contraste mínimo superior a 4,5:1 en textos y botones de acción, etiquetas semánticas en formularios y navegación por teclado. Por su parte, las sesiones de *Pruebas de Aceptación de Usuarios (UAT)* realizadas con 10 participantes entre personal del restaurante y clientes alcanzaron un *90% de aprobación (9 de 10 casos aceptados sin observaciones)*; la única sugerencia menor recogida fue incluir confirmación automática por correo electrónico al migrar al dominio comercial definitivo.

=== Evaluación de Seguridad según ISO/IEC 27001:2022

Conforme al marco de gestión de riesgos de *ISO/IEC 27001* @iso27001, se identificaron los activos digitales críticos del Restaurante Bambú, sus amenazas asociadas y las salvaguardas aplicadas para reducir el riesgo residual a niveles aceptables (véase @tab-iso27001).

#figure(
  table(
    columns: (2.1cm, 2.2cm, 1.3cm, 2.6fr, 1.4cm),
    stroke: apa-stroke,
    fill: white,
    inset: 4pt,
    align: (left, left, center, left, center),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.2pt)[Activo Crítico]],
      [#text(fill: black, weight: "bold", size: 8.2pt)[Amenaza / Riesgo]],
      [#text(fill: black, weight: "bold", size: 8.2pt)[Nivel Inicial]],
      [#text(fill: black, weight: "bold", size: 8.2pt)[Tratamiento Implementado en el Sistema Web]],
      [#text(fill: black, weight: "bold", size: 8.2pt)[Riesgo Residual]],
    ),
    [#text(size: 7.9pt)[Credenciales y cuentas de clientes]], [#text(size: 7.9pt)[Acceso no autorizado o robo de contraseñas.]], [#text(size: 7.9pt, weight: "bold")[Alto]], [#text(size: 7.9pt)[Hash adaptativo `bcryptjs`, sesiones JWT firmadas en cookies `httpOnly` y OAuth 2.0.]], [#text(size: 7.9pt, weight: "bold")[Bajo]],
    [#text(size: 7.9pt)[Registros de ventas, POS y pagos QR]], [#text(size: 7.9pt)[Manipulación de montos desde el navegador.]], [#text(size: 7.9pt, weight: "bold")[Alto]], [#text(size: 7.9pt)[Recálculo obligatorio en servidor (`calculateOrderTotal`), referencias únicas `QR-BOB-*` y verificación en `/api/payments/qr/verify`.]], [#text(size: 7.9pt, weight: "bold")[Bajo]],
    [#text(size: 7.9pt)[Panel admin y analítica]], [#text(size: 7.9pt)[Escalamiento de privilegios por usuario común.]], [#text(size: 7.9pt, weight: "bold")[Medio]], [#text(size: 7.9pt)[Validación estricta en servidor mediante `isAdmin()` consultando `UserInfo.admin` (respuesta HTTP 403).]], [#text(size: 7.9pt, weight: "bold")[Bajo]],
    [#text(size: 7.9pt)[Claves API (`GEMINI`, `MONGO_URL`)]], [#text(size: 7.9pt)[Filtración en repositorio o bundle de cliente.]], [#text(size: 7.9pt, weight: "bold")[Alto]], [#text(size: 7.9pt)[Aislamiento exclusivo en variables de entorno de servidor (`.env` excluido de Git) sin prefijo público.]], [#text(size: 7.9pt, weight: "bold")[Bajo]],
    [#text(size: 7.9pt)[Asistente IA y catálogo]], [#text(size: 7.9pt)[Inyección de prompts o precios inventados.]], [#text(size: 7.9pt, weight: "bold")[Medio]], [#text(size: 7.9pt)[Inyección en vivo del menú real en `systemInstruction` y regla de rechazo de contexto cerrado.]], [#text(size: 7.9pt, weight: "bold")[Bajo]],
    [#text(size: 7.9pt)[Continuidad de operación local]], [#text(size: 7.9pt)[Corte eléctrico o fallo del equipo de caja.]], [#text(size: 7.9pt, weight: "bold")[Medio]], [#text(size: 7.9pt)[Persistencia replicada en MongoDB Atlas con respaldos automáticos y protección UPS en terminal de caja.]], [#text(size: 7.9pt, weight: "bold")[Bajo]],
  ),
  caption: [Matriz de Evaluación y Tratamiento de Riesgos según ISO/IEC 27001:2022],
  kind: table,
) <tab-iso27001>
#fuente[Elaboración propia con base en ISO/IEC 27001 (2022).]

=== Verificación de Controles según ISO/IEC 27002:2022 y OWASP Top 10

La @tab-iso27002 documenta la lista de verificación de controles lógicos, físicos y de continuidad aplicados conforme a *ISO/IEC 27002:2022* @iso27002 y las recomendaciones de *OWASP Top 10* @owasp2021.

#figure(
  table(
    columns: (1.7cm, 2.3cm, 1fr, 1.5cm),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: (center, left, left, center),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.3pt)[Control]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Categoría ISO 27002]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Evidencia de Implementación Verificada]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Cumplimiento]],
    ),
    [#text(size: 8pt)[A.5.15 / A.8.5]], [#text(size: 8pt)[Autenticación y control de acceso]], [#text(size: 8pt)[NextAuth v4 con sesiones JWT, validación `isAdmin()` en cada ruta administrativa y separación de perfiles.]], [#text(size: 8pt, weight: "bold")[Cumple]],
    [#text(size: 8pt)[A.8.24]], [#text(size: 8pt)[Uso de criptografía]], [#text(size: 8pt)[Contraseñas hasheadas con `bcryptjs` y tráfico cifrado extremo a extremo mediante HTTPS/TLS hacia Vercel y Atlas.]], [#text(size: 8pt, weight: "bold")[Cumple]],
    [#text(size: 8pt)[A.8.28]], [#text(size: 8pt)[Codificación segura (OWASP)]], [#text(size: 8pt)[Recálculo de totales en servidor, esquemas Mongoose contra inyección NoSQL, 0 secretos en Git y contexto cerrado IA.]], [#text(size: 8pt, weight: "bold")[Cumple]],
    [#text(size: 8pt)[A.7.2 / A.7.8]], [#text(size: 8pt)[Seguridad física de terminales]], [#text(size: 8pt)[Equipo de caja (`/pos`) y pantalla de cocina (`/kitchen`) ubicados en áreas restringidas exclusivamente al personal.]], [#text(size: 8pt, weight: "bold")[Cumple]],
    [#text(size: 8pt)[A.7.11]], [#text(size: 8pt)[Suministro eléctrico]], [#text(size: 8pt)[Uso de UPS y estabilizador en la estación de caja para garantizar cierre limpio ante cortes en El Alto.]], [#text(size: 8pt, weight: "bold")[Cumple]],
    [#text(size: 8pt)[A.8.13]], [#text(size: 8pt)[Copias de seguridad]], [#text(size: 8pt)[Respaldos automáticos gestionados en MongoDB Atlas que permiten restablecer la operación desde cualquier equipo.]], [#text(size: 8pt, weight: "bold")[Cumple]],
  ),
  caption: [Lista de Verificación de Controles de Seguridad según ISO/IEC 27002:2022 y OWASP],
  kind: table,
) <tab-iso27002>
#fuente[Elaboración propia con base en ISO/IEC 27002 (2022) y OWASP Foundation (2021).]

=== Evaluación de Calidad del Producto según ISO/IEC 25010:2023

Finalmente, la calidad integral del sistema web se evaluó frente a las ocho características del modelo *ISO/IEC 25010* @iso25010, integrando las métricas objetivas registradas durante la fase de verificación (véase @tab-iso25010-eval).

#figure(
  table(
    columns: (3.1cm, 1fr, 2.0cm, 2.3cm),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: (left, left, center, center),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.3pt)[Característica ISO 25010]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Evidencia Verificada en el Sistema Web]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Métrica]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Nivel]],
    ),
    [*Adecuación funcional*], [6 módulos operativos completos (24/24 RF implementados) alineados al Restaurante Bambú.], [100% RF], [Satisfactorio],
    [*Eficiencia de desempeño*], [Respuesta rápida en endpoints REST y carga ligera con SSR de Next.js 14 bajo 200 usuarios.], [320 ms media], [Satisfactorio],
    [*Compatibilidad*], [Interoperabilidad con MongoDB Atlas, Google Gemini API y formato QR Simple en navegadores modernos.], [13/13 rutas OK], [Satisfactorio],
    [*Usabilidad*], [Interfaz clara y responsiva validada con usuarios reales en salón, caja y dispositivos móviles.], [90% UAT], [Satisfactorio],
    [*Fiabilidad*], [Bloqueo efectivo de dobles reservas sobre las 8 mesas y persistencia replicada en la nube.], [21/21 Vitest], [Satisfactorio],
    [*Seguridad*], [Sesiones JWT, hash `bcryptjs`, validación `isAdmin()`, 0 secretos expuestos y contexto cerrado IA.], [6/6 ISO 27002], [Satisfactorio],
    [*Mantenibilidad*], [Código modular (`app/`, `components/`, `models/`, `libs/`) y compilación limpia sin errores.], [82/100 · 41/41], [Satisfactorio],
    [*Portabilidad*], [Ejecución independiente del sistema operativo vía navegador y despliegue serverless reproducible.], [Cloud PaaS], [Satisfactorio],
  ),
  caption: [Matriz de Evaluación de Calidad del Software según ISO/IEC 25010:2023],
  kind: table,
) <tab-iso25010-eval>
#fuente[Elaboración propia con base en ISO/IEC 25010 (2023).]
