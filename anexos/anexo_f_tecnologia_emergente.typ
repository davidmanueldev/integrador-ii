// Anexo F: Diagrama de Tecnología Emergente Aplicada
#import "../config/diagramas.typ": *

== Anexo F: Diagrama de Tecnología Emergente Aplicada

#v(0.8em)
El proyecto implementa tecnologías emergentes adaptadas al contexto gastronómico de la ciudad de El Alto:
1. *Inteligencia Artificial Generativa y Búsqueda Semántica (RAG):* Modelos de Lenguaje Grande (LLMs) integrados con embeddings vectoriales almacenados en Supabase mediante la extensión `pgvector`.
2. *Pasarela Financiera Homologada Red Enlace:* Procesamiento seguro de cobros mediante tarjetas (normativa PCI-DSS / 3DS) y emisión dinámica de códigos QR Simple interoperables en el sistema financiero boliviano.

=== Diagrama Arquitectónico de las Tecnologías Emergentes

#v(0.5em)
#figure(
  image("../diagramas_png/Diagrama 5_ Tecnología emergente (Anexo F).png", width: 90%),
  caption: [Arquitectura en Capas de las Tecnologías Emergentes Aplicadas],
)


#v(1em)
=== Descripción de los Flujos de Tecnología Emergente

1. *Flujo de Búsqueda Semántica con Inteligencia Artificial (RAG):*
   - El comensal realiza una consulta informal (ej. *"¿Qué opciones tienen para alguien vegetariano?"*).
   - El orquestador backend convierte el texto de la consulta en un vector matemático utilizando el modelo de embeddings.
   - En *Supabase PostgreSQL*, mediante la extensión `pgvector`, se ejecuta una consulta con el operador `<=>` (distancia coseno), identificando los platillos con mayor afinidad conceptual.
   - Los datos extraídos se suministran como contexto enriquecido al modelo de lenguaje (LLM) mediante *Vercel AI SDK*, produciendo una respuesta precisa sin alucinaciones.

2. *Flujo Transaccional Financiero (Red Enlace):*
   - Al cerrar la venta, el sistema envía una solicitud autenticada a la API de *Red Enlace CyberSource*.
   - El cliente abona con tarjeta (con autenticación 3D Secure) o escanea el código dinámico *QR Simple*.
   - La red bancaria procesa el pago y emite una confirmación firmada criptográficamente (webhook) al backend, actualizando automáticamente el estado del pedido y liquidando el importe en la cuenta del restaurante.
