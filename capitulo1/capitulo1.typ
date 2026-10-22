// Capítulo I: Generalidades
// Estructura oficial del Proyecto de Grado - Coordinación de Titulación UNIFRANZ

#set page(numbering: none)
#place(top, hide[= CAPÍTULO I: GENERALIDADES])
#align(center + horizon)[
  #text(size: 24pt, weight: "bold")[
    CAPÍTULO I: \
    GENERALIDADES
  ]
]

#pagebreak()
#set page(numbering: "1", number-align: right + top)

== Resumen Ejecutivo

#v(0.8em)
El presente proyecto de grado consiste en implementar un sistema web integral de gestión operativa y comercial para el Restaurante Bambú, ubicado en la ciudad de El Alto, departamento de La Paz. El establecimiento enfrenta dificultades operativas derivadas de la dependencia de métodos tradicionales basados en papel y registros manuales para la toma de comandas, el control de reservaciones de mesas y la verificación de cobros. Esta condición genera demoras en el servicio, riesgos continuos de duplicidad en la asignación de espacios, cuellos de botella en la caja durante horarios pico y una ausencia de datos estructurados para respaldar la toma de decisiones administrativas.

Para resolver esta problemática de forma integral, la solución tecnológica propuesta centraliza los flujos de información del restaurante mediante una arquitectura web moderna compuesta por módulos de reservaciones en tiempo real, punto de venta (POS) sincronizado con el área de cocina, integración transaccional con la pasarela bancaria nacional Red Enlace para pagos con QR Simple y tarjetas, un asistente conversacional inteligente basado en modelos de lenguaje (LLM) con búsqueda semántica sobre la carta gastronómica, y un módulo de analítica de demanda histórica. 

La implementación de este sistema permite optimizar los tiempos de atención, eliminar el uso de papel en los procesos de comanda y cobro, expandir los canales de pago digitales formales y dotar a la administración de métricas objetivas sobre preferencias de consumo y patrones horarios, estableciendo un modelo de transformación digital replicable para las pequeñas y medianas empresas (PYMES) del sector gastronómico boliviano.

== Antecedentes

#v(0.8em)
=== Antecedentes del Tema

Los sistemas de información para la gestión de restaurantes han experimentado una profunda transformación tecnológica durante la última década. La adopción acelerada del comercio electrónico y la digitalización de los servicios alimentarios han impulsado la migración desde cajas registradoras mecánicas hacia sistemas de punto de venta (POS) basados en la nube y plataformas omnicanal. No obstante, en el contexto boliviano, y particularmente en la ciudad de El Alto, una proporción mayoritaria de las empresas gastronómicas medianas y pequeñas continúa operando bajo esquemas manuales o con aplicaciones fragmentadas que no dialogan entre sí.

En el ámbito de la inteligencia artificial, la irrupción de los Grandes Modelos de Lenguaje (LLMs) y las técnicas de recuperación aumentada por generación (RAG) ha transformado la atención al cliente, transitando de chatbots rígidos con árboles de decisiones cerrados a asistentes conversacionales capaces de interpretar lenguaje natural con contexto semántico. De igual manera, el ecosistema transaccional boliviano se ha dinamizado significativamente gracias a la regulación emitida por la Autoridad de Supervisión del Sistema Financiero (ASFI) para la interoperabilidad del sistema de pagos móviles mediante códigos QR, lo cual ofrece un entorno propicio para automatizar los cobros en establecimientos comerciales.

=== Antecedentes Institucionales

El Restaurante Bambú es un emprendimiento gastronómico establecido en la ciudad de El Alto, La Paz, especializado en la preparación de platillos tradicionales y contemporáneos. En la actualidad, su operativa se sustenta en la atención presencial y la recepción de solicitudes de reserva a través de llamadas telefónicas y mensajería instantánea no sistematizada.

*Misión:*
"Ofrecer a nuestros comensales una experiencia gastronómica de excelencia en la ciudad de El Alto, combinando el sabor tradicional con un servicio al cliente ágil, innovador y respaldado por herramientas tecnológicas modernas que garanticen la máxima satisfacción y eficiencia en cada visita."

*Visión:*
"Consolidarnos como el restaurante referente en El Alto por nuestra innovación tecnológica y calidad culinaria, expandiendo nuestro modelo de gestión inteligente para establecer un nuevo estándar de eficiencia y atención personalizada en la industria gastronómica boliviana."

=== Antecedentes de Trabajos Afines

Para fundamentar la propuesta, se examinaron investigaciones previas en los ámbitos internacional, nacional y local:

*Nivel Internacional:*
- #cite(<bastidas2020>, form: "prose"), en su tesis doctoral _"Destinos Turísticos Inteligentes: Un Análisis de su Origen, Evolución y Potencial de Futuro"_ por la Universidad de Granada (España), analiza cómo la incorporación integrada de sistemas de información, analítica de datos e inteligencia artificial fortalece la experiencia del usuario en el sector de servicios y restauración, concluyendo que la unificación de canales digitales incrementa la fidelización y optimiza la productividad del negocio.
- #cite(<peco2021>, form: "prose"), en su investigación doctoral _"Efecto de las Estrategias Online en las Empresas Hoteleras y Gastronómicas durante la Pandemia COVID-19"_ (Universidad de Granada), demuestra empíricamente que la digitalización de reservaciones y la adopción de canales de interacción en tiempo real reducen la fricción del cliente y mejoran la rentabilidad operativa.

*Nivel Nacional:*
- #cite(<sainz2023>, form: "prose"), en su proyecto de grado _"Diseño de un Sistema Productivo Digital para la Cadena de Restaurantes 'Broaster California'"_ (UMSA, La Paz), diseñó una plataforma web para el control de pedidos, inventarios y ventas en sucursales. Aunque demostró la viabilidad de modernizar negocios locales, su enfoque no integró pasarelas de pago automatizadas ni asistentes inteligentes basados en IA generativa.
- #cite(<flores2016>, form: "prose"), en su trabajo _"Sistema de Georreferenciación de Restaurantes en la Ciudad de La Paz mediante el uso de Smartphones"_ (UMSA), desarrolló una solución móvil orientada a la localización de establecimientos gastronómicos, validando la receptividad positiva de la población local hacia el consumo digital, aunque sin abarcar los procesos transaccionales ni la gestión interna del salón.

*Nivel Local (El Alto):*
A nivel local en la ciudad de El Alto, los diagnósticos comerciales revelan que más del 85% de los restaurantes operan sin un sistema informático centralizado, gestionando sus reservas en cuadernos físicos y dependiendo del efectivo o de comprobantes de pago por transferencia bancaria que requieren validación visual manual. Esta brecha pone en evidencia la pertinencia de implementar una solución tecnológica formal diseñada para su realidad socioeconómica.

== Descripción del Objeto de Estudio

#v(0.8em)
El objeto de estudio se centra en los procesos de gestión operativa, atención al comensal y administración de ventas del Restaurante Bambú, ubicado en la ciudad de El Alto, Bolivia. Se analiza específicamente la interacción entre el cliente y el personal del restaurante durante el ciclo completo del servicio: la autogestión de reservaciones, la toma de comandas en el salón y su derivación a cocina, el proceso de liquidación y cobro en caja, y la atención de dudas sobre el menú gastronómico.

En términos de capacidad e infraestructura operativa, el establecimiento cuenta con un salón de atención compuesto por 12 mesas con una capacidad simultánea estimada de 48 a 55 comensales, atendido por un equipo conformado por un administrador/cajero, dos meseros en salón y dos operarios en cocina. Su afluencia promedio oscila entre 60 y 85 clientes diarios en días de semana, alcanzando picos superiores a 120 comensales durante fines de semana y fechas festivas, momentos en los cuales la congestión por registros manuales, demoras en comandas y conciliación de cobros se intensifica de forma crítica.

Asimismo, la investigación abarca los mecanismos de registro transaccional y control de caja diaria, identificando la viabilidad de integrar pasarelas formales de pago interoperables (Red Enlace / QR Simple) y componentes de inteligencia artificial generativa orientados a la automatización de consultas y al análisis descriptivo del comportamiento histórico de la demanda.

== Planteamiento del Problema

#v(0.8em)
=== Identificación de la Situación Problémica

La dinámica diaria del Restaurante Bambú exhibe una serie de ineficiencias procedimentales derivadas del manejo manual de la información:

+ *Gestión informal de reservaciones:* Las reservas de mesas se coordinan por llamadas telefónicas o mensajes dispersos en WhatsApp y se registran en una libreta en papel. En días de alta afluencia (fines de semana y fechas festivas), este procedimiento ocasiona cruces de fechas, solapamiento de mesas y asignaciones erróneas, provocando molestia y pérdida de comensales.
+ *Desconexión entre salón y cocina:* Los meseros redactan las órdenes de los clientes en talonarios manuales. La letra ilegible, el extravío físico de notas y los desplazamientos continuos entre el comedor y el área de cocina generan demoras prolongadas, confusión en el orden de llegada de los pedidos y entrega equivocada de platillos.
+ *Fricción en el procesamiento de pagos:* La mayor parte de los cobros se realiza en efectivo o mediante transferencias directas con código QR personal del cajero. Esta modalidad exige que el comensal exhiba la captura de pantalla de su teléfono y que el personal verifique el extracto en su aplicación bancaria antes de entregar el pedido, provocando filas en caja e incrementando el riesgo de descuadres al final del turno.
+ *Inexistencia de información analítica:* El restaurante no dispone de un registro digital centralizado de las transacciones efectuadas. Como consecuencia, la administración carece de estadísticas confiables sobre platos con mayor rotación, horarios con mayor concentración de público o estacionalidad de las ventas, viéndose obligada a tomar decisiones sobre compras de insumos mediante estimaciones empíricas.
+ *Sobrecarga en la atención de consultas:* El personal de atención invierte tiempo considerable respondiendo reiteradamente preguntas básicas de clientes sobre precios, ingredientes, horarios de apertura y opciones de la carta, restando atención al servicio en mesa.

=== Formulación del Problema

#v(0.8em)
En concordancia con la situación problemática identificada, se formula la siguiente pregunta rectora de investigación:

#align(center)[
  #block(width: 90%, stroke: 1pt + rgb("#1976d2"), fill: rgb("#e8f0fe"), radius: 4pt, inset: 12pt)[
    #text(weight: "bold", size: 11pt)[
      ¿Cómo desarrollar un sistema web para la gestión de reservaciones, pedidos y ventas con asistente conversacional basado en inteligencia artificial generativa, que centralice y modernice los procesos operativos del Restaurante Bambú?
    ]
  ]
]

== Objetivos

#v(0.8em)
=== Objetivo General

#align(center)[
  #block(width: 90%, stroke: 1pt + rgb("#2e7d32"), fill: rgb("#e8f5e9"), radius: 4pt, inset: 12pt)[
    #text(weight: "bold", size: 11pt)[
      Desarrollar un sistema web para la gestión de reservaciones, pedidos y ventas del Restaurante Bambú, incorporando un asistente conversacional basado en inteligencia artificial generativa, con la finalidad de centralizar los procesos operativos, optimizar la atención al cliente y proporcionar información analítica que apoye la toma de decisiones administrativas.
    ]
  ]
]

=== Objetivos Específicos y Acciones de la Investigación

Para dar cumplimiento al objetivo general planteado, se establecen los siguientes objetivos específicos con sus correspondientes acciones metodológicas y técnicas:

+ *Analizar* los procesos operativos, los flujos de comandas y las necesidades de cobro del Restaurante Bambú para definir los requerimientos funcionales y no funcionales del sistema.
+ *Diseñar* la arquitectura lógica de la plataforma, el modelo relacional de datos y las interfaces de usuario orientadas a una navegación intuitiva y adaptable.
+ *Construir* los módulos centrales de administración para la gestión en tiempo real de reservaciones, pedidos y punto de venta (POS).
+ *Integrar* la pasarela transaccional de pagos Red Enlace para habilitar cobros formales y seguros mediante tarjetas de débito/crédito y códigos QR Simple.
+ *Implementar* un asistente conversacional inteligente sustentado en modelos de lenguaje (LLM) con búsqueda semántica para la atención automatizada del menú.
+ *Desarrollar* un componente de analítica de demanda que sintetice métricas históricas de ventas y patrones horarios para el soporte a decisiones administrativas.
+ *Ejecutar* pruebas funcionales, de seguridad e integración que validen la estabilidad y usabilidad del sistema bajo condiciones operativas reales.

#v(0.8em)
#figure(
  table(
    columns: (1.5fr, 2.2fr, 1.5fr, 1.8fr),
    stroke: 0.5pt,
    fill: (_, row) => if row == 0 { rgb("#e3f2fd") } else { white },
    align: (left, left, left, left),
    [*Objetivo Específico*], [*Acciones de Investigación y Desarrollo*], [*Técnicas / Instrumentos*], [*Entregable Concreto*],

    [1. Analizar los procesos operativos y transaccionales actuales.],
    [Realizar entrevistas semiestructuradas al personal administrativo y encuestas a comensales; documentar los cuellos de botella y elaborar diagramas de situación actual.],
    [Guía de entrevista, formulario de encuesta ($N=65$), observación directa.],
    [Documento de especificación de requerimientos (SRS) y diagramas DFD actuales.],

    [2. Diseñar la arquitectura, modelo de datos e interfaces.],
    [Estructurar el diagrama de arquitectura física/lógica, modelar el esquema de base de datos relacional (PostgreSQL) y diseñar wireframes de alta fidelidad.],
    [Notación C4 / UML, normalización relacional (3FN), diseño UI/UX en Figma.],
    [Modelo entidad-relación normalizado, prototipos de interfaz interactivos.],

    [3. Construir los módulos de reservas, POS y comandas.],
    [Programar el frontal web reactivo, la API de servicios serverless y la lógica de validación de aforos y estados de pedidos.],
    [Next.js 14, React, Supabase, Tailwind CSS, Prisma ORM.],
    [Módulos funcionales de reservaciones de mesas y punto de venta (POS).],

    [4. Integrar la pasarela de pagos electrónicos.],
    [Conectar los endpoints seguros de cobro de Red Enlace CyberSource, gestionar tokens transaccionales y manejar webhooks de confirmación QR Simple.],
    [Protocolos HTTPS/TLS, API REST de Red Enlace, HMAC SHA-256.],
    [Módulo de facturación y pasarela de cobro digital operativa.],

    [5. Implementar el asistente conversacional con IA.],
    [Vectorizar la carta gastronómica mediante embeddings, implementar recuperación contextual (RAG) e integrar la API de OpenAI con prompt engineering cerrado.],
    [OpenAI API, pgvector, Vercel AI SDK, Prompt Engineering.],
    [Chatbot interactivo con comprensión en lenguaje natural integrado al sistema.],

    [6. Desarrollar el componente de analítica de demanda.],
    [Diseñar consultas analíticas agregadas sobre el histórico de ventas y programar tableros gráficos de indicadores clave (KPIs).],
    [PostgreSQL aggregation queries, librerías de gráficos Recharts.],
    [Tablero (Dashboard) administrativo de métricas de ventas y demanda.],

    [7. Ejecutar pruebas funcionales y de integración.],
    [Diseñar y correr casos de prueba unitarios, de integración, pruebas end-to-end sobre los flujos de cobro y encuestas de usabilidad.],
    [Pruebas de caja negra, casos de prueba Cypress/Jest, matriz de evaluación.],
    [Informe de validación de pruebas con criterios de aceptación satisfechos.]
  ),
  caption: [Matriz de Objetivos Específicos, Acciones de Investigación y Entregables],
)

== Justificación de la Investigación

#v(0.8em)
=== Justificación Técnica

Técnicamente, el proyecto se fundamenta en la necesidad de superar la obsolescencia y fragilidad de los registros manuales mediante la implementación de una arquitectura web desacoplada, moderna y segura. La adopción de Next.js y Supabase (PostgreSQL) garantiza transacciones ACID, integridad referencial y alta disponibilidad sin incurrir en costes prohibitivos de infraestructura física para el restaurante.

Asimismo, la inclusión de inteligencia artificial mediante modelos generativos con búsqueda semántica (pgvector y RAG) representa una sustancial ventaja técnica frente a los tradicionales chatbots basados en árboles de decisión predefinidos, pues permite comprender consultas formuladas en lenguaje coloquial con alta tolerancia a variaciones léxicas. Por su parte, la articulación con los servicios de Red Enlace CyberSource implementa estándares estrictos de cifrado y tokenización, garantizando el cumplimiento de las normas de seguridad de datos de la industria financiera.

=== Justificación Económica

Desde la perspectiva económica, el sistema reduce las pérdidas operativas causadas por la duplicidad de reservas, la confusión de comandas en cocina y la merma de insumos mal aprovechados. Igualmente, la incorporación de canales de cobro automáticos con QR Simple disminuye el tiempo de liquidación por mesa, agilizando la rotación de comensales en horarios de mayor concurrencia. Asimismo, las herramientas de analítica histórica proporcionan criterios objetivos para la compra eficiente de inventario, minimizando el desperdicio de productos perecederos.

=== Justificación Social

El proyecto aporta a la sociedad de El Alto un canal accesible, transparente y moderno para interactuar con la gastronomía local. Facilita la autonomía del comensal para reservar espacios y consultar la disponibilidad en cualquier momento (24/7), democratizando el acceso a herramientas digitales que frecuentemente solo están al alcance de franquicias internacionales. Adicionalmente, el personal del restaurante experimenta una reducción sustancial de estrés laboral al automatizar la toma de órdenes y la resolución de consultas rutinarias.

=== Justificación Ambiental

La implementación del sistema web contribuye de manera directa a la sostenibilidad ambiental del establecimiento mediante la adopción de una política de *cero papel (paperless)*. Al reemplazar los talonarios físicos de comandas por pantallas digitales en cocina (KDS) y sustituir los cuadernos físicos de reservas y notas manuales por comprobantes digitales y facturación con código QR, se elimina el consumo continuo de rollos térmicos y papel de imprenta, reduciendo la generación de residuos sólidos contaminantes.

== Metodología y Técnicas de Investigación

#v(0.8em)
=== Enfoque Metodológico

El presente trabajo adopta un *enfoque metodológico mixto (cualitativo-cuantitativo)*, en consonancia con los lineamientos metodológicos de #cite(<hernandez2014>, form: "prose"):
- *Dimensión cualitativa:* Se analiza la dinámica operativa interna, los hábitos de trabajo del personal y las percepciones de servicio mediante entrevistas semiestructuradas y observación directa in situ.
- *Dimensión cuantitativa:* Se evalúan datos numéricos provenientes de encuestas estructuradas aplicadas a una muestra representativa de comensales ($N = 65$), así como el registro de tiempos de servicio y transacciones para medir el impacto de la digitalización.

Por su propósito, se enmarca en la *investigación aplicada y tecnológica*, orientada a solucionar un problema práctico del sector productivo mediante ingeniería de software; por su profundidad, tiene un carácter *descriptivo y proyectivo*, culminando en la formulación y construcción de una solución informática tangible.

=== Diseño de la Investigación

El diseño es *no experimental y transversal* @hernandez2014, dado que la realidad operativa del restaurante se observa y evalúa en su entorno natural y en un periodo determinado de tiempo, sin manipular artificialmente las variables de estudio.

*Técnicas e Instrumentos de Recolección de Datos:*
+ *Entrevista Semiestructurada:* Aplicada al administrador y al personal de caja para caracterizar los cuellos de botella en la asignación de mesas y cobros (Anexo E.1).
+ *Encuesta por Cuestionario:* Suministrada a 65 clientes para medir sus preferencias de pago electrónico, hábitos de reserva y disposición a interactuar con asistentes virtuales (Anexo E.2).
+ *Observación Directa:* Registro sistemático de tiempos de espera en salón y tiempos de preparación en cocina.
+ *Análisis Documental:* Estudio de las cartas de menú, facturas emitidas y formatos manuales actuales.

*Metodología de Desarrollo de Software (Scrum):*
Para la ejecución ingenieril del software se selecciona el marco ágil *Scrum* @schwaber2020, complementado con las prácticas de gestión ágil de proyectos descritas por #cite(<cohn2010>, form: "prose") y #cite(<pressman2020>, form: "prose"), ideal para proyectos dinámicos que demandan entregas incrementales y validación continua. El ciclo de desarrollo se estructura en cinco sprints:
- *Sprint 1:* Análisis detallado, especificación de requerimientos, diseño arquitectónico y modelado relacional de base de datos en Supabase.
- *Sprint 2:* Implementación de los módulos de autenticación segura, catálogo interactivo de platos y gestión de reservaciones en tiempo real.
- *Sprint 3:* Construcción del Punto de Venta (POS) para toma de pedidos en sala y su sincronización instantánea con la cocina.
- *Sprint 4:* Integración transaccional con la pasarela de pagos Red Enlace para liquidación mediante QR Simple y tarjetas bancarias.
- *Sprint 5:* Integración del asistente virtual inteligente (OpenAI/RAG), tablero de analítica de demanda histórica y ejecución de pruebas de calidad globales.

== Alcances y Aportes

#v(0.8em)
=== Alcance Temático

El sistema abarca los siguientes módulos y funcionalidades operativas:
- *Módulo de Reservaciones:* Visualización de aforo disponible en tiempo real, calendario interactivo de turnos y confirmación automática para el comensal.
- *Módulo de Punto de Venta (POS) y Comandas:* Registro de pedidos por mesa, control de estados de orden (pendiente, en preparación, servido) y comunicación directa con cocina.
- *Módulo de Facturación y Pagos:* Procesamiento electrónico seguro mediante la pasarela Red Enlace para tarjetas y QR Simple, con emisión de comprobante digital.
- *Asistente Inteligente de Atención:* Chatbot conversacional impulsado por LLM y búsqueda semántica para responder consultas exclusivas sobre el menú, ingredientes, alérgenos y horarios.
- *Módulo de Analítica de Demanda:* Generación de reportes gráficos descriptivos sobre productos con mayor rotación, franjas horarias de mayor afluencia e ingresos periódicos.

*Límites del proyecto (Fuera de alcance):*
- No incluye gestión de almacenes e inventarios de materias primas a nivel de proveedores o recetas proporcionales (ERP de compras).
- No contempla módulos contables generales (libros mayores, balances impositivos complejos) ni administración de nóminas salariales del personal.
- La analítica de demanda se circunscribe a estadística descriptiva de registros históricos del establecimiento; no incluye modelos predictivos de estacionalidad externa o variables climáticas fuera de control.
- El asistente conversacional se encuentra delimitado por ingeniería de prompts estricta para resolver dudas operativas del restaurante, restringiendo respuestas fuera de contexto.

=== Alcance Geográfico

La aplicación de la investigación se circunscribe de manera específica a las instalaciones del *Restaurante Bambú*, situado en la ciudad de El Alto, departamento de La Paz, Estado Plurinacional de Bolivia.

=== Alcance Temporal

El proyecto comprende el periodo académico entre *agosto de 2026 y diciembre de 2026*, abarcando las etapas de diagnóstico situacional, recolección de datos empíricos, diseño de software, codificación de sprints, pruebas de campo y validación con los usuarios finales.

=== Alcance Legal

El desarrollo y despliegue del sistema web se rige bajo la legislación y normativa vigente en el Estado Plurinacional de Bolivia:
- *Regulación ASFI (Autoridad de Supervisión del Sistema Financiero):* Cumplimiento del Reglamento de Servicios de Pago Móvil e Interoperabilidad de Códigos QR @asfi2021, garantizando la seguridad en transferencias electrónicas y conciliaciones comerciales.
- *Ley N.º 164 (Ley General de Telecomunicaciones, Tecnologías de Información y Comunicación):* Respeto a los principios de validez de documentos digitales, comercio electrónico y confidencialidad en el tratamiento de datos personales de los clientes @ley164.
- *Ley N.º 1080 (Ley de Ciudadanía Digital):* Alineamiento a los principios de autenticación digital, accesibilidad a plataformas tecnológicas y validez jurídica de actos y transacciones digitales en el país @ley1080.
- *Normativa Tributaria (Servicio de Impuestos Nacionales - SIN):* Ajuste a los estándares técnicos aplicables a la emisión de comprobantes digitales de venta.

=== Aportes de la Investigación

La presente investigación genera valor en cuatro ámbitos concretos:
+ *Aporte Social:* Democratiza el acceso a la tecnología en El Alto, facilitando que los comensales accedan a una experiencia gastronómica eficiente, autogestionada e inclusiva.
+ *Aporte Académico:* Documenta la integración práctica de técnicas de vanguardia como recuperación aumentada por generación (RAG) con pgvector y modelos LLM en un caso de uso comercial real en Bolivia.
+ *Aporte Ingenieril:* Establece un patrón arquitectónico moderno, robusto y escalable (Next.js 14, Supabase y pasarelas bancarias locales) que sirve de referencia técnica para futuros desarrollos en la carrera de Ingeniería de Sistemas.
+ *Aporte al Sector Gastronómico:* Proporciona a las PYMES de servicios alimentarios una guía probada de transformación digital para incrementar su competitividad sin depender de plataformas intermediarias con comisiones elevadas.
