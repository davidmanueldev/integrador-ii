#import "../config/formato.typ": *

== Recomendaciones

Para consolidar la transición a producción comercial y proyectar la evolución del sistema web del Restaurante Bambú, se formulan cinco recomendaciones concretas:

+ *Habilitación bancaria comercial de Red Enlace y QR Simple ASFI:* Tramitar ante la entidad financiera del restaurante las credenciales de producción de Red Enlace / CyberSource y QR Simple interoperable para reemplazar el entorno sandbox actual por conciliación bancaria en vivo y facturación electrónica conforme al Servicio de Impuestos Nacionales (SIN).
+ *Escalado progresivo de la capa de datos:* Mantener MongoDB Atlas durante la fase operativa actual por su agilidad y bajo costo; cuando el volumen histórico de pedidos supere decenas de miles de documentos o el catálogo crezca con múltiples sucursales, evaluar la migración progresiva hacia PostgreSQL con extensión `pgvector` para búsqueda semántica vectorial a gran escala.
+ *Activación de notificaciones transaccionales automáticas:* Incorporar el envío automático de confirmaciones de reserva y comprobantes de pago por correo electrónico y mensajería WhatsApp Business una vez registrado el dominio comercial propio del establecimiento, atendiendo la observación menor recogida durante las pruebas UAT.
+ *Evolución del módulo de analítica hacia predicción de demanda:* Con un mínimo de seis meses de historial real acumulado en `/analytics`, integrar variables externas propias de la ciudad de El Alto (feriados locales, días de feria y variaciones climáticas) para entrenar modelos de pronóstico que afinen la compra semanal de carnes e insumos perecederos.
+ *Capacitación periódica y mantenimiento preventivo de seguridad:* Establecer sesiones semestrales de inducción para nuevo personal de salón y cocina sobre el uso de `/pos` y `/kitchen`, junto con la rotación periódica de claves API (`GEMINI_API_KEY`, `SECRET`) y la revisión trimestral de copias de seguridad en MongoDB Atlas conforme a los controles de ISO/IEC 27002.
