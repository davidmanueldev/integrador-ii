#set page(
  paper: "us-letter",
  margin: (top: 1.8cm, bottom: 1.8cm, left: 1.8cm, right: 1.8cm),
  footer: context [
    #set text(size: 8.5pt, fill: rgb("#78716c"))
    Restaurante Bambú — Guion de Defensa (UNIFRANZ 2026)
    #h(1fr)
    Página #counter(page).display("1 / 1", both: true)
  ]
)

#set text(font: "DejaVu Sans", size: 9.8pt, fill: rgb("#1c1917"), lang: "es")
#set par(leading: 0.62em, justify: false)

#let bamboo = rgb("#246845")
#let bamboo-soft = rgb("#eef7f2")
#let ember = rgb("#c2410c")
#let muted = rgb("#57534e")
#let line-col = rgb("#e7e5e4")

#let slide-box(num, title, time, body) = block(
  width: 100%,
  inset: (x: 10pt, y: 8pt),
  radius: 6pt,
  stroke: 0.7pt + line-col,
  fill: rgb("#ffffff"),
  breakable: false,
)[
  #grid(
    columns: (auto, 1fr, auto),
    gutter: 8pt,
    align: horizon,
    text(weight: "bold", fill: bamboo, size: 9.5pt)[#num],
    text(weight: "bold", size: 10pt)[#title],
    text(size: 8.5pt, fill: muted)[#time],
  )
  #v(3pt)
  #text(size: 9.4pt, fill: rgb("#292524"))[#body]
]

// Encabezado principal
#block(
  width: 100%,
  inset: 14pt,
  radius: 8pt,
  fill: rgb("#1c1917"),
)[
  #text(size: 8.5pt, fill: rgb("#8be0b0"), weight: "bold")[UNIFRANZ · INGENIERÍA DE SISTEMAS · PROYECTO INTEGRADOR II]
  #v(3pt)
  #text(size: 16pt, fill: white, weight: "bold")[Guion Breve de Exposición y Demostración en Vivo]
  #v(3pt)
  #text(size: 9.5pt, fill: rgb("#d6d3d1"))[
    Caso: Restaurante Bambú · Autor: David Manuel Mamani Huanca · Duración sugerida: *10 a 12 minutos* (6 min diapositivas + 5 min demo)
  ]
]

#v(8pt)

#block(
  width: 100%,
  inset: 10pt,
  radius: 6pt,
  fill: bamboo-soft,
  stroke: 0.7pt + rgb("#b7dfc9"),
)[
  #text(weight: "bold", fill: bamboo)[Datos clave antes de empezar:]
  URL local: `http://localhost:3000` · Presentación: `presentacion_bambu.html` (tecla `F` pantalla completa, `←`/`→` navegar) · Admin respaldo: `admin@bambu.bo` / `Bambu2026!`
]

#v(10pt)
#text(size: 12pt, weight: "bold", fill: bamboo)[1. Guion Diapositiva por Diapositiva (aprox. 6 minutos)]
#v(4pt)

#slide-box("01", "Portada", "20 seg")[
  "Buenos días/tardes miembros del tribunal. Soy David Manuel Mamani Huanca, de la carrera de Ingeniería de Sistemas. Presento mi Proyecto Integrador II: un sistema web para la gestión de reservaciones, pedidos y ventas con asistente conversacional basado en IA generativa, aplicado al Restaurante Bambú."
]

#slide-box("02", "Objeto de estudio", "25 seg")[
  "El Restaurante Bambú opera todos los días en la ciudad de El Alto ofreciendo parrilla y platos personalizables, con 8 mesas y pedidos para llevar. Actualmente sus procesos están dispersos en registros manuales, lo que genera demoras en horas pico y pérdida de información comercial."
]

#slide-box("03", "Áreas operativas", "20 seg")[
  "El proyecto abarca cuatro áreas operativas clave del establecimiento: Salón y reservaciones, Cocina y parrilla, Caja y punto de venta, y Atención al cliente con fidelización."
]

#slide-box("04", "Problema principal", "30 seg")[
  "Nuestra pregunta central de investigación es cómo implementar un sistema web integral que unifique reservaciones, pedidos, POS, pagos electrónicos, analítica e IA generativa. La causa raíz es la fragmentación operativa, que genera errores de comanda, solapamiento de mesas y falta de datos para decidir."
]

#slide-box("05", "Problemas secundarios", "25 seg")[
  "Este problema se descompone en cuatro puntos concretos: falta de disponibilidad de mesas en tiempo real, desconexión entre pedido, cocina y caja, baja trazabilidad en cobros electrónicos, y ausencia de analítica histórica y soporte continuo al cliente."
]

#slide-box("06", "Objetivo general y específicos", "30 seg")[
  "El objetivo general es implementar esta plataforma web centralizada para optimizar la operación y respaldar la toma de decisiones. Para lograrlo cumplimos siete objetivos específicos: análisis, diseño, construcción de módulos centrales, integración de pagos, asistente IA de contexto cerrado, analítica de demanda y pruebas."
]

#slide-box("07", "Justificación", "25 seg")[
  "El proyecto se justifica en cuatro planos: técnicamente moderniza la arquitectura con IA aplicada; operativamente conecta salón, cocina y caja; económicamente reduce errores y evita comisiones de apps externas; y socialmente ofrece autogestión 24/7 al cliente alteño."
]

#slide-box("08", "Metodología ágil Scrum", "25 seg")[
  "Elegimos Scrum porque integrar IA generativa y pasarelas de pago requiere iteraciones cortas y validación continua. Organizamos el desarrollo en 5 sprints: Base y autenticación, Reservas y POS, Pagos, Asistente IA, y finalmente Analítica y pruebas integrales."
]

#slide-box("09", "Herramientas utilizadas", "25 seg")[
  "El sistema está construido con Next.js 14, React 18 y Tailwind CSS en frontend y API REST; MongoDB Atlas y NextAuth con JWT en datos y autenticación; Google Gemini (`3.5-flash-lite`) para el asistente; y pagos mediante QR Simple en modo sandbox y Stripe en modo test, con hoja de ruta lista para migrar a Supabase y credenciales productivas de Red Enlace."
]

#slide-box("10", "Modelo de contexto", "30 seg")[
  "En el modelo de contexto vemos cuatro actores —Cliente web, Mesero/Cajero POS, Personal de cocina y Administrador— interactuando con el núcleo en Next.js, que a su vez se integra en tiempo real con MongoDB Atlas, Google Gemini y la pasarela de pagos."
]

#slide-box("11", "Sistema implementado (puente a la demo)", "20 seg")[
  "Los seis módulos principales están 100% operativos y verificados en 13 rutas sin errores. Al terminar las tres láminas de cierre, pasaré directamente a demostrarlos en vivo."
]

#slide-box("12", "Calidad ISO/IEC 25000 y pruebas", "25 seg")[
  "Evaluamos el sistema bajo ISO/IEC 25000 cubriendo adecuación funcional, fiabilidad, usabilidad, eficiencia y mantenibilidad. Ejecutamos pruebas E2E en navegador sobre las 13 rutas, pruebas de integración con Atlas y Gemini, y pruebas de aceptación con 0 errores en el build de producción (41 de 41 rutas)."
]

#slide-box("13", "Seguridad ISO/IEC 27002", "25 seg")[
  "Bajo ISO/IEC 27002 aplicamos seguridad lógica —sesiones JWT, control de roles, contraseñas con bcrypt, TLS en Atlas y secretos aislados en `.env`— y seguridad física en el local: acceso restringido a terminales de caja y cocina, respaldo eléctrico UPS y datos en la nube."
]

#slide-box("14", "Conclusiones y recomendaciones", "25 seg")[
  "Concluimos que el sistema centraliza la operación, moderniza los cobros y aplica IA y analítica de forma práctica. Como trabajo futuro recomendamos gestionar llaves comerciales de Red Enlace/ASFI, completar la migración progresiva a Supabase con pgvector e integrar plataformas de delivery locales."
]

#slide-box("15", "Cierre y paso a la demo", "10 seg")[
  "Muchas gracias por su atención. Con su permiso, paso ahora a mostrar el sistema funcionando en vivo."
]

#pagebreak()

#text(size: 12pt, weight: "bold", fill: bamboo)[2. Guion de Demostración en Vivo (aprox. 4 a 5 minutos)]
#v(4pt)
#text(size: 9.2pt, fill: muted)[
  Consejo: ten abierto `http://localhost:3000` ya logueado con `admin@bambu.bo` (`Bambu2026!`) para no perder segundos escribiendo contraseñas.
]
#v(6pt)

#slide-box("Paso 1", "Portada y Asistente IA (/)", "45 seg")[
  *Acción:* Abre el botón verde del chat en la esquina inferior derecha. Haz 2 preguntas: \
  1) `"¿Cuál es su horario y cómo puedo reservar una mesa?"` → muestra que responde con el horario real (11:00–22:00) y dirige a `/reservations`. \
  2) `"¿Cuánto es 25 x 48 en matemáticas?"` → muestra que *rechaza amablemente* la consulta. \
  *Qué decir:* "Como establece el límite del documento, el asistente tiene contexto cerrado: responde sobre el menú y reservas con datos reales de la base de datos, pero bloquea temas ajenos al restaurante."
]

#slide-box("Paso 2", "Reservación en tiempo real (/reservations → /admin/reservations)", "45 seg")[
  *Acción:* Ve a *Reservar mesa*, selecciona fecha, hora y una mesa disponible, confirma la reserva y señala el código `RES-...` y que la mesa pasó a *Ocupada*. Luego entra a *Admin → Reservaciones* y haz clic en *Confirmar*. \
  *Qué decir:* "Aquí evitamos el solapamiento de mesas: el sistema valida capacidad y horarios en tiempo real, y administración confirma la reserva en un clic."
]

#slide-box("Paso 3", "Pedido personalizado y QR Simple (/pedidos → /cart)", "50 seg")[
  *Acción:* Ve a *Armar pedido*, elige 1 plato, selecciona carne + guarnición y pasa al carrito. Elige horario, selecciona *QR Simple (Bolivia)*, haz clic en *Generar código QR Simple* y luego en *Verificar pago QR*. \
  *Qué decir:* "El cliente arma su plato a medida y puede pagar con tarjeta en modo test, efectivo o QR Simple. En este entorno sandbox generamos la referencia QR, verificamos el pago, se marca como pagado en MongoDB y se suman puntos automáticamente."
]

#slide-box("Paso 4", "Punto de Venta y Caja del día (/pos)", "40 seg")[
  *Acción:* En *Admin → POS*, toca 2 productos, elige *En mesa (Mesa 2)* y envía la comanda a cocina. Luego cambia a la pestaña *Caja del día*. \
  *Qué decir:* "Para atención presencial, el mesero o cajero arma comandas táctiles por mesa y lleva el control del cierre de caja desglosado por efectivo, tarjeta y QR Simple."
]

#slide-box("Paso 5", "Pantalla de Cocina en vivo (/kitchen)", "30 seg")[
  *Acción:* Abre *Cocina*, localiza la comanda recién enviada y muévela: *Iniciar preparación* → *Marcar listo*. \
  *Qué decir:* "Cocina recibe las comandas en tiempo real con el detalle exacto de carnes, guarniciones y notas, eliminando errores de comunicación."
]

#slide-box("Paso 6", "Bambú Rewards y Analítica (/recompensas → /analytics)", "50 seg")[
  *Acción:* Muestra el saldo acumulado en *Recompensas* (y un canje con código `BMB-...`). Cierra en *Analítica*: muestra KPIs, la gráfica de demanda por hora, el ranking de platos y cambia a la pestaña *Predicciones* (demanda próximas 2h, tendencias y mapa de calor). \
  *Qué decir:* "Finalmente, cada pedido alimenta la analítica descriptiva e histórica para identificar horas pico y platos líderes, cerrando todo el ciclo operativo."
]

#v(10pt)
#text(size: 12pt, weight: "bold", fill: ember)[3. Respuestas rápidas para preguntas del tribunal]
#v(4pt)

#block(
  width: 100%,
  inset: 10pt,
  radius: 6pt,
  stroke: 0.7pt + line-col,
  fill: rgb("#faf9f6"),
)[
  *1. "¿Por qué el documento menciona Supabase/PostgreSQL y aquí corre MongoDB?"* \
  "Siguiendo Scrum priorizamos entregar todos los módulos funcionales verificados sobre nuestra base inicial en MongoDB Atlas. La arquitectura por capas y modelos desacoplados ya deja preparada la migración progresiva a PostgreSQL (Supabase) con `pgvector` para la siguiente fase."
  #v(6pt)
  *2. "¿El QR Simple y la tarjeta debitan dinero real?"* \
  "La pasarela de tarjeta opera en modo Test real (Stripe Test) y QR Simple en modo Sandbox con el ciclo transaccional completo en base de datos. Para activar cobros bancarios reales con Red Enlace/ASFI solo se reemplazan las credenciales de entorno una vez el restaurante formalice el contrato comercial con el banco."
  #v(6pt)
  *3. "¿Cómo aseguran que la IA no invente precios ni responda cosas fuera del restaurante?"* \
  "El endpoint consulta en vivo la colección de platos desde MongoDB para construir el contexto actualizado en cada conversación y aplica instrucciones estrictas de dominio cerrado en `systemInstruction`."
]
