#import "../config/formato.typ": *

== Inteligencia Artificial Generativa y Analítica de Demanda

=== Modelos de Lenguaje de Gran Escala (LLM)

La inteligencia artificial moderna ha evolucionado desde sistemas expertos basados en reglas fijas hacia modelos neuronales basados en la arquitectura Transformer, capaces de comprender y generar texto coherente en lenguaje natural @russell2021. Según Jurafsky y Martin (2024, p. 198) #hide[#cite(<jurafsky2024>)], los Grandes Modelos de Lenguaje (LLM) aprenden representaciones estadísticas profundas que les permiten interpretar consultas coloquiales, resolver ambigüedades léxicas y mantener coherencia a lo largo de varios turnos conversacionales.

En el sistema web del Restaurante Bambú se integra la familia *Google Gemini* a través del SDK oficial `@google/genai`, utilizando el modelo `gemini-3.5-flash-lite` optimizado para baja latencia y costo contenido en interacciones comerciales de atención al cliente @google2025.

=== Generación Aumentada e Inyección de Contexto Cerrado

Uno de los riesgos conocidos de los modelos generativos en entornos productivos es la *alucinación*: inventar precios, platos inexistentes o responder temas ajenos al negocio. Para mitigar este problema, #cite(<lewis2020>, form: "prose", supplement: "p. 9460") introdujeron el enfoque de Generación Aumentada por Recuperación (RAG), que vincula la generación del modelo a fuentes de datos verificadas en tiempo de ejecución.

Dado que el catálogo activo del Restaurante Bambú comprende decenas de ítems con precios, tamaños y extras actualizados frecuentemente en MongoDB Atlas, el sistema implementa una variante directa y determinista de fundamentación contextual (*context grounding*): en cada solicitud al endpoint `/api/chat`, el servidor consulta en vivo las colecciones `MenuItem`, `Category` y los cinco pedidos más recientes del cliente autenticado, inyectando esa información real dentro del parámetro `systemInstruction` de Google Gemini @google2025. Además, las reglas del prompt imponen *contexto cerrado*: toda pregunta ajena al restaurante (política, programación, tareas escolares o noticias) es rechazada cortésmente con un mensaje estandarizado.

=== Recomendaciones Personalizadas y Fidelización

Los sistemas de recomendación aumentan el valor promedio por pedido al sugerir productos acordes al historial previo del comensal @roy2022. En el sistema web, el asistente cruza las preferencias registradas en los pedidos anteriores del cliente para sugerir combinaciones de carnes, guarniciones y bebidas, articulándose con el módulo *Bambú Rewards* (`/recompensas`), que acredita un punto por cada boliviano consumido y permite canjear beneficios mediante códigos únicos almacenados en `RewardRedemption`.

=== Analítica Histórica de Demanda en Restaurantes

#cite(<roy2022>, form: "prose", supplement: "p. 3695") destacan que la analítica descriptiva sobre transacciones reales permite a un restaurante identificar patrones horarios, rotación de productos y medios de pago dominantes sin depender de intuición empírica. En el sistema web, el endpoint `/api/analytics` procesa el histórico de la colección `Order` para calcular indicadores clave de desempeño (KPIs): ingresos del día, semana y acumulados, ranking de los ocho platos más solicitados, clientes frecuentes, distribución horaria de pedidos en las 24 horas y proporción de cobros por efectivo, tarjeta y QR Simple.
