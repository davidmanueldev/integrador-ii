#align(center)[
  #text(size: 12pt, weight: "bold")[
    RESUMEN
  ]
]

#v(1.5em)

El presente Proyecto Integrador Intermedio III desarrolla e implementa el Sistema Web para la Gestión de Reservaciones, Pedidos y Ventas con Asistente Conversacional basado en Inteligencia Artificial Generativa para el Restaurante Bambú, ubicado en la ciudad de El Alto, departamento de La Paz. La investigación responde a los cuellos de botella originados por el registro manual de reservaciones en cuadernos, el uso de comandas en papel entre salón y cocina, la verificación manual de pagos por transferencia y la ausencia de historial de ventas para la toma de decisiones administrativas.

El desarrollo se ejecutó bajo la metodología ágil Shape Up en cuatro ciclos incrementales y una arquitectura web moderna basada en Next.js 14, React 18, Tailwind CSS, MongoDB Atlas con Mongoose y autenticación mediante NextAuth con sesiones JWT y cifrado bcryptjs. El sistema web integra seis módulos operativos: gestión de reservaciones en tiempo real sobre las ocho mesas del local, catálogo y pedidos en línea con regla de adelanto del 30% para órdenes grandes, punto de venta (POS) sincronizado con un tablero de cocina en vivo (KDS), procesamiento electrónico con tarjeta y QR Simple Bolivia en entorno sandbox, asistente conversacional con Google Gemini (`gemini-3.5-flash-lite`) bajo restricción estricta de contexto cerrado junto al programa Bambú Rewards, y un panel de analítica histórica de demanda.

La verificación mediante pruebas de caja negra (13 de 13 rutas operativas sin errores), caja blanca con Vitest (21 casos unitarios y 76% de cobertura de lógica crítica), carga concurrente (200 usuarios con latencia media de 320 ms), evaluación de estándares ISO/IEC 27001, 27002 y 25010, y aceptación de usuarios (90% UAT) confirmó su estabilidad técnica. En el plano financiero, el análisis proyectado arrojó una relación beneficio-costo de 1,80 en el primer año y un valor actual neto positivo, demostrando que la modernización digital es viable para establecimientos gastronómicos de mediana escala en El Alto.
