// Anexo F: Diagrama de Tecnología Emergente Aplicada
#import "../config/diagramas.typ": *
#import "../config/formato.typ": *

== Anexo F: Diagrama de Tecnología Emergente Aplicada

El sistema web integra dos tecnologías emergentes adaptadas al entorno comercial de El Alto:

+ *Inteligencia Artificial Generativa de Contexto Cerrado:* Integración de Google Gemini (`gemini-3.5-flash-lite`) mediante `@google/genai`, inyectando dinámicamente el catálogo vigente de MongoDB Atlas (`MenuItem`, `Category`) y los últimos cinco pedidos del cliente en `systemInstruction` para responder consultas reales sin inventar precios ni salir del dominio del restaurante.
+ *Pagos Digitales Interoperables (QR Simple Bolivia / Red Enlace):* Generación de códigos QR dinámicos en bolivianos (`BOB`) con vigencia acotada de 30 minutos y verificación segura en servidor (`/api/payments/qr/verify`), preparados en entorno sandbox conforme al reglamento ASFI.

=== Diagrama Arquitectónico de las Tecnologías Emergentes

#figure(
  image("../diagramas_png/Diagrama 5_ Tecnología emergente (Anexo F).png", width: 90%),
  caption: [Arquitectura en Capas de las Tecnologías Emergentes Aplicadas],
)
#fuente[Elaboración propia (2026).]

=== Descripción de los Flujos de Tecnología Emergente

+ *Flujo del Asistente Conversacional (Google Gemini):* El comensal escribe una consulta en lenguaje coloquial desde `ChatWidget`. El endpoint `/api/chat` recupera en vivo la carta y el historial personal desde MongoDB Atlas, construye el `systemInstruction` de contexto cerrado y solicita la respuesta al modelo `gemini-3.5-flash-lite`, rechazando preguntas ajenas al Restaurante Bambú.
+ *Flujo Transaccional de Pago Electrónico (QR Simple):* Al confirmar un pedido en `/cart` o `/pos`, el servidor recalcula el total (`calculateOrderTotal`), aplica el adelanto del 30% si la orden incluye tres o más platos, emite la referencia `QR-BOB-*` y actualiza el estado del pedido y el saldo Bambú Rewards tras la verificación en `/api/payments/qr/verify`.
