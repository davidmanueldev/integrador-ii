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
  scaled-diagram(
    flow-diagram(
      node-stroke: 1pt,
      edge-stroke: 0.8pt,
      spacing: (25mm, 18mm),

      // -------------------------------------------------------------
      // CAPA 1: CLIENTE / USUARIO (Nivel Superior)
      // -------------------------------------------------------------
      node(
        (1, 0),
        align(center)[
          #text(weight: "bold", size: 10pt)[CAPA CLIENTE (FRONTEND WEB)]\
          #text(size: 8pt)[Navegador Web / Dispositivo Móvil – Next.js 14 + React\
          *Chatbot Interactivo* | *Catálogo Digital* | *Módulo de Cobro*]
        ],
        shape: rect,
        fill: rgb("#e8f0fe"),
        stroke: 1.5pt,
        inset: 9pt,
        width: 130mm,
      ),

      // -------------------------------------------------------------
      // CAPA 2: BACKEND ORQUESTADOR (Nivel Intermedio)
      // -------------------------------------------------------------
      node(
        (1, 1.3),
        align(center)[
          #text(weight: "bold", size: 10pt)[BACKEND ORQUESTADOR (SERVERLESS)]\
          #text(size: 8pt)[Next.js Route Handlers + Vercel AI SDK\
          *Gestión de Prompts* | *Generación de Embeddings* | *Controlador Red Enlace*]
        ],
        shape: rect,
        fill: rgb("#fff2df"),
        stroke: 1.5pt,
        inset: 9pt,
        width: 130mm,
      ),

      // -------------------------------------------------------------
      // CAPA 3: SERVICIOS Y TECNOLOGÍAS EMERGENTES (Nivel Inferior)
      // -------------------------------------------------------------
      node(
        (0, 2.7),
        align(center)[
          #text(weight: "bold", size: 9pt)[IA GENERATIVA (LLM)]\
          #text(size: 7.5pt)[Motor de Lenguaje Natural\
          • Respuestas en streaming\
          • Contexto de platos y menú\
          • Asistencia continua 24/7]
        ],
        shape: rect,
        fill: rgb("#f3e5f5"),
        stroke: 1.2pt,
        inset: 8pt,
        width: 44mm,
      ),

      node(
        (1, 2.7),
        align(center)[
          #text(weight: "bold", size: 9pt)[BASE VECTORIAL (pgvector)]\
          #text(size: 7.5pt)[Supabase PostgreSQL\
          • Embeddings de 1536 dimensiones\
          • Búsqueda por distancia coseno\
          • Integridad referencial ACID]
        ],
        shape: rect,
        fill: rgb("#e8f5e9"),
        stroke: 1.2pt,
        inset: 8pt,
        width: 48mm,
      ),

      node(
        (2, 2.7),
        align(center)[
          #text(weight: "bold", size: 9pt)[RED ENLACE (BOLIVIA)]\
          #text(size: 7.5pt)[CyberSource & QR Simple\
          • Cobro seguro con tarjetas\
          • Generación de QR en bolivianos\
          • Notificación webhook inmediata]
        ],
        shape: rect,
        fill: rgb("#ffebee"),
        stroke: 1.2pt,
        inset: 8pt,
        width: 44mm,
      ),

      // -------------------------------------------------------------
      // CONEXIONES Y FLUJOS CON ETIQUETAS ESPACIOSAS
      // -------------------------------------------------------------
      edge((1, 0), (1, 1.3), "<->", label: [#text(size: 8pt)[Peticiones HTTPS / Server Actions]], label-pos: 0.5, label-side: left),

      edge((1, 1.3), (0, 2.7), "<->", label: [#text(size: 7.5pt)[Prompt inyectado + RAG]], label-pos: 0.5, label-side: left),
      edge((1, 1.3), (1, 2.7), "<->", label: [#text(size: 7.5pt)[Consultas de Similitud Coseno]], label-pos: 0.5, label-side: left),
      edge((1, 1.3), (2, 2.7), "<->", label: [#text(size: 7.5pt)[Tokenización / Webhook de Pago]], label-pos: 0.5, label-side: right),
    ),
    diagram-scale: 80%,
  ),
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
