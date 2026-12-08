// Capítulo I: Generalidades
// Alineado a Guía UNIFRANZ, norma APA 7 y sistema web real (Restaurante Bambú)
#import "../config/formato.typ": *
#import "../config/diagramas.typ": *

#portada-capitulo("CAPÍTULO I.", "GENERALIDADES")
#set page(numbering: "1", number-align: right + top)

== Resumen Ejecutivo

El presente Proyecto Integrador Intermedio II desarrolla e implementa un sistema web de gestión operativa y comercial para el Restaurante Bambú (The Grill Bambú), ubicado en la ciudad de El Alto, departamento de La Paz. El establecimiento presenta demoras en la atención, cruces de horarios en reservas, errores en la transmisión de pedidos hacia cocina y descuadres en caja porque depende de cuadernos físicos, comandas en papel y validaciones manuales de transferencias bancarias.

Para resolver estas deficiencias, el sistema web centraliza las operaciones diarias sobre una arquitectura moderna basada en Next.js 14, React 18, Tailwind CSS, MongoDB Atlas con Mongoose y autenticación NextAuth. La solución agrupa seis módulos operativos: gestión de reservaciones en tiempo real sobre las ocho mesas del local, pedidos en línea con regla de adelanto del 30% para órdenes grandes, punto de venta (POS) sincronizado con un tablero digital de cocina (KDS), cobros electrónicos con tarjeta y QR Simple Bolivia en entorno sandbox, un asistente conversacional impulsado por Google Gemini (`gemini-3.5-flash-lite`) bajo restricción estricta de contexto cerrado junto al programa Bambú Rewards, y un panel de analítica histórica de demanda.

El trabajo se ejecutó con la metodología ágil Shape Up en cuatro ciclos incrementales. Su verificación abarcó pruebas de caja negra, caja blanca con Vitest, carga concurrente, aceptación de usuarios y evaluación bajo los estándares ISO/IEC 27001, 27002 y 25010. En el plano económico, el proyecto arroja una relación beneficio-costo de 1,80 durante el primer año y un valor actual neto positivo, lo que confirma su viabilidad para restaurantes medianos de El Alto.

== Antecedentes

=== Antecedentes del Tema

Los sistemas de información en el sector gastronómico han pasado de cajas registradoras aisladas a sistemas web conectados en la nube que unifican salón, cocina y administración @laudon2020. De acuerdo con #cite(<pressman2020>, form: "prose", supplement: "p. 14"), la ingeniería de software moderna orienta el diseño de estas herramientas hacia arquitecturas web escalables, capaces de adaptarse a picos de demanda sin exigir inversiones altas en infraestructura física local.

En el plano analítico y de atención al cliente, #cite(<roy2022>, form: "prose", supplement: "p. 3691") señalan que la digitalización de los puntos de venta habilita el registro sistemático de preferencias de consumo y franjas horarias de mayor afluencia, datos que resultan determinantes para controlar inventarios y mejorar la rentabilidad del local. De forma paralela, la adopción de Grandes Modelos de Lenguaje (LLM) permite automatizar consultas frecuentes sobre el menú y ofrecer recomendaciones personalizadas sin requerir intervención constante del personal de salón @jurafsky2024.

En Bolivia, la regulación emitida por la Autoridad de Supervisión del Sistema Financiero (ASFI) para la interoperabilidad de pagos móviles mediante códigos QR consolidó un estándar nacional de cobro digital @asfi2021. Sin embargo, gran parte de los restaurantes pequeños y medianos de la ciudad de El Alto sigue operando con anotaciones en papel y herramientas dispersas que no comparten datos entre sí.

=== Antecedentes Institucionales

El Restaurante Bambú (conocido comercialmente como The Grill Bambú) es un establecimiento gastronómico ubicado en la ciudad de El Alto, departamento de La Paz, especializado en cortes a la parrilla, platos principales con guarniciones configurables y bebidas. Atiende al público todos los días de 11:00 a 22:00 en modalidad de consumo en salón (`DINE_IN`) y pedidos para llevar (`TAKEOUT`), con contacto telefónico y de mensajería en el número +591 62294912.

==== Misión

"Ofrecer a nuestros comensales una experiencia gastronómica de calidad en la ciudad de El Alto, combinando preparaciones a la parrilla con un servicio ágil, ordenado y respaldado por herramientas digitales que aseguren puntualidad en cada mesa y pedido."

==== Visión

"Consolidarnos como un restaurante referente en El Alto por la calidad de nuestra cocina y la eficiencia de nuestra gestión operativa, aplicando tecnología web y analítica de datos para brindar una atención personalizada y transparente."

==== Organigrama

La estructura organizativa del establecimiento responde a un esquema funcional plano de cuatro áreas operativas coordinadas directamente por la administración general, tal como se muestra en la @fig-organigrama.

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.55em)
    set text(size: 9pt, fill: black, hyphenate: false)
    diagram(
      spacing: (10pt, 24pt),
      node-stroke: 0.8pt + black,
      edge-stroke: 0.75pt + black,
      node((1.5, 0), [*Administración General*\ (Propietario / Gerente)], fill: luma(240), inset: 7pt, corner-radius: 0pt, width: 5.4cm),
      node((0, 1.2), [*Caja y Punto de Venta*\ (1 Cajero)], fill: white, inset: 6pt, corner-radius: 0pt, width: 3.4cm),
      node((1, 1.2), [*Atención en Salón*\ (2 Meseros)], fill: white, inset: 6pt, corner-radius: 0pt, width: 3.2cm),
      node((2, 1.2), [*Cocina y Parrilla*\ (2 Cocineros)], fill: white, inset: 6pt, corner-radius: 0pt, width: 3.2cm),
      node((3, 1.2), [*Soporte Digital*\ (Sistema Web / IA)], fill: white, inset: 6pt, corner-radius: 0pt, width: 3.4cm),
      edge((1.5, 0), (0, 1.2), "-|>"),
      edge((1.5, 0), (1, 1.2), "-|>"),
      edge((1.5, 0), (2, 1.2), "-|>"),
      edge((1.5, 0), (3, 1.2), "-|>"),
    )
  },
  caption: [Organigrama Estructural del Restaurante Bambú],
) <fig-organigrama>
#fuente[Elaboración propia con base en entrevista institucional al Restaurante Bambú (2026).]

=== Antecedentes de Trabajos Afines

Para sustentar el diseño técnico e identificar brechas no resueltas en soluciones previas, se revisaron investigaciones internacionales, nacionales y locales vinculadas a la digitalización gastronómica.

*Ámbito Internacional:*

#cite(<bastidas2020>, form: "prose") analiza en su tesis doctoral en la Universidad de Granada cómo la convergencia de sistemas de información, analítica de datos e inteligencia artificial mejora la gestión de servicios turísticos y gastronómicos. Sus resultados confirman que la centralización de canales digitales eleva la retención de clientes, aunque su estudio se mantiene en un nivel estratégico y no desarrolla un sistema POS transaccional.

#cite(<peco2021>, form: "prose") estudia el impacto de las estrategias digitales en empresas hoteleras y gastronómicas durante la contingencia sanitaria. Demuestra que la automatización de reservas y la comunicación digital reducen las cancelaciones por demora; sin embargo, no incorpora modelos generativos para la atención de consultas sobre el menú.

#cite(<guerra2022>, form: "prose", supplement: "p. 8") presentan una revisión sistemática sobre inteligencia computacional aplicada a la hospitalidad y concluyen que los restaurantes independientes enfrentan barreras de costo para adoptar herramientas analíticas avanzadas, por lo que proponen arquitecturas ligeras basadas en la nube.

#cite(<li2023>, form: "prose", supplement: "p. 6") evalúan la percepción de comensales frente a servicios sin contacto apoyados por inteligencia artificial, evidenciando una relación directa entre la claridad de la interfaz digital, el valor percibido y la disposición de retorno al local.

*Ámbito Nacional:*

#cite(<sainz2023>, form: "prose") diseñó en la Universidad Mayor de San Andrés (UMSA) un sistema web de control de pedidos, inventarios y ventas para la cadena "Broaster California". Su trabajo valida la pertinencia de digitalizar sucursales locales, pero carece de integración con pagos mediante QR Simple y de un asistente conversacional con IA generativa.

#cite(<flores2016>, form: "prose") desarrolló en la UMSA una solución orientada a la georreferenciación de restaurantes en la ciudad de La Paz, demostrando aceptación temprana de servicios digitales entre comensales paceños, aunque limitada a la búsqueda de locales sin gestionar la operación interna de mesas ni caja.

#cite(<quispe2022>, form: "prose") implementó en la Universidad Pública de El Alto (UPEA) un sistema web para el registro de pedidos y ventas en restaurantes alteños. Aunque resolvió el control básico de caja, no contempló reservas por franja horaria en tiempo real, tablero de cocina sincronizado ni módulos de analítica o fidelización.

#cite(<chavez2023>, form: "prose") investigó en la Universidad Católica Boliviana la adopción del pago con código QR en microempresas gastronómicas de La Paz, concluyendo que la verificación automatizada de comprobantes reduce hasta en un 60% el tiempo de espera en caja frente a la revisión manual en teléfonos personales.

*Ámbito Local (El Alto):*

La observación directa y el relevamiento preliminar en el entorno comercial de El Alto muestran que la mayoría de los restaurantes independientes continúa registrando reservas en cuadernos y gestionando comandas mediante talonarios físicos. Esta brecha evidencia la necesidad de un sistema web unificado, adaptado a la conectividad local, a los métodos de pago bolivianos y a la capacidad económica de una PYME gastronómica.

== Descripción del Objeto de Estudio

El objeto de estudio comprende los procesos operativos, comerciales y de atención al cliente del Restaurante Bambú, en la ciudad de El Alto. La investigación examina el ciclo completo del servicio: la solicitud de reservación de mesas, el armado de pedidos en salón o para llevar, la preparación en cocina y parrilla, el cobro y cierre de caja diaria, la resolución de consultas sobre la carta y el seguimiento de clientes frecuentes.

En cuanto a infraestructura física, el establecimiento dispone de ocho mesas activas organizadas en tres ambientes diferenciados: Salón Principal (Mesas 1 y 2 para dos personas; Mesas 3 y 4 para cuatro personas), Terraza (Mesa 5 para cuatro personas y Mesa 6 para seis personas) y Zona VIP (Mesa 7 para seis personas y Mesa 8 para ocho personas), alcanzando una capacidad simultánea de 36 comensales. La operación diaria cubre el horario continuo de 11:00 a 22:00 con un equipo de seis personas entre administración, caja, salón y cocina. Durante fines de semana y fechas festivas, la rotación supera las 100 atenciones diarias, momento en que los registros manuales provocan congestión y pérdida de trazabilidad.

== Planteamiento del Problema

=== Identificación de la Situación Problémica

A partir de la entrevista semiestructurada al administrador y la encuesta aplicada a 65 comensales del Restaurante Bambú (Anexo E), se constataron cinco deficiencias críticas en la operación cotidiana.

En primer lugar, las reservaciones de mesas se coordinan mediante llamadas telefónicas o mensajes de WhatsApp y se transcriben en una libreta de papel. Al no existir control de ocupación por fecha y horario sobre las ocho mesas, en horas pico ocurren solapamientos y asignaciones duplicadas. En la encuesta diagnóstica, el 63,1% de los clientes manifestó preferir la reserva directa por un sistema web en tiempo real, y el 80,0% afirmó haber experimentado retrasos o inconvenientes con su reserva o comanda de forma ocasional (52,3%) o frecuente (27,7%).

En segundo lugar, salón y cocina operan de forma desconectada. Los meseros redactan las órdenes en talonarios manuales especificando cortes de carne y guarniciones; la caligrafía poco clara, el extravío de hojas y los desplazamientos continuos hacia la parrilla ocasionan entregas erróneas y tiempos de espera prolongados.

En tercer lugar, el cobro presenta fricción en caja. Aunque el 81,6% de los comensales encuestados prefiere pagar por medios electrónicos (55,4% mediante código QR y 26,2% con tarjeta), el local depende principalmente del efectivo o de transferencias hacia un QR personal del cajero, quien debe revisar capturas de pantalla en su teléfono antes de validar el pago. Este procedimiento genera filas y descuadres al cierre del turno.

En cuarto lugar, el personal destina tiempo valioso a responder de manera repetitiva preguntas sobre precios, disponibilidad de carnes, guarniciones y horarios de atención, mientras el 67,7% de los encuestados valoró positivamente disponer de un asistente interactivo inmediato. Finalmente, al no existir registros digitales estructurados, la administración carece de estadísticas históricas sobre platos más solicitados, horarios pico o clientes frecuentes, viéndose forzada a planificar sus compras de manera empírica.

=== Formulación del Problema

Con base en el diagnóstico expuesto, se plantea la siguiente pregunta de investigación:

¿Cómo implementar un sistema web de gestión de reservaciones, pedidos y punto de venta con integración de pasarela de pagos, analítica histórica e inteligencia artificial generativa, que centralice y modernice las operaciones del Restaurante Bambú?

== Objetivos

=== Objetivo General

Implementar un sistema web para la gestión de reservaciones, pedidos y punto de venta del Restaurante Bambú, integrando pagos electrónicos, un asistente conversacional basado en inteligencia artificial generativa y analítica de demanda, para centralizar los procesos operativos y apoyar la toma de decisiones administrativas.

=== Objetivos Específicos y Acciones de la Investigación

Para alcanzar el objetivo general se establecieron siete objetivos específicos:

+ *Analizar* los procesos operativos actuales del Restaurante Bambú para definir los requerimientos funcionales y no funcionales del sistema web.
+ *Diseñar* la arquitectura lógica, el modelo de datos documental y las interfaces responsivas del sistema web.
+ *Construir* los módulos de reservaciones en tiempo real, pedidos en línea, punto de venta (POS) y tablero de cocina (KDS).
+ *Integrar* pagos electrónicos con tarjeta y QR Simple Bolivia en entorno sandbox con verificación de referencias y regla de adelanto del 30%.
+ *Implementar* el asistente conversacional basado en inteligencia artificial generativa de contexto cerrado junto con el módulo de fidelización Bambú Rewards.
+ *Desarrollar* el módulo de analítica histórica de demanda, horarios pico y métricas de ventas para la administración.
+ *Verificar* el sistema web mediante pruebas de caja negra, caja blanca, rendimiento bajo carga, evaluación bajo estándares ISO/IEC 27001, 27002 y 25010, y pruebas de aceptación de usuarios (UAT).

La @tab-matriz-objetivos vincula cada objetivo específico con sus acciones, técnicas e instrumentos y el entregable verificado.

#figure(
  table(
    columns: (1.5fr, 2.2fr, 1.5fr, 1.7fr),
    stroke: apa-stroke,
    fill: white,
    inset: 5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 9pt)[Objetivo Específico]],
      [#text(fill: black, weight: "bold", size: 9pt)[Acciones de Investigación y Desarrollo]],
      [#text(fill: black, weight: "bold", size: 9pt)[Técnicas / Herramientas]],
      [#text(fill: black, weight: "bold", size: 9pt)[Entregable Concreto]],
    ),
    [#text(size: 8.8pt)[1. Analizar los procesos operativos actuales.]],
    [#text(size: 8.8pt)[Entrevistar al personal de gestión, encuestar a comensales, relevar cuellos de botella y modelar los flujos actuales.]],
    [#text(size: 8.8pt)[Entrevista, encuesta ($n=65$), observación directa, E-P-S y DFD.]],
    [#text(size: 8.8pt)[Catálogo de requerimientos (RF/RNF) y diagramas de situación actual.]],

    [#text(size: 8.8pt)[2. Diseñar arquitectura, modelo de datos e interfaces.]],
    [#text(size: 8.8pt)[Definir arquitectura web en capas, modelar las 8 colecciones en MongoDB/Mongoose y elaborar diagramas UML.]],
    [#text(size: 8.8pt)[UML 2.5, modelado documental Mongoose, prototipado responsivo.]],
    [#text(size: 8.8pt)[Diagramas UML completos, esquema de datos y mapa navegacional.]],

    [#text(size: 8.8pt)[3. Construir reservaciones, pedidos, POS y cocina (KDS).]],
    [#text(size: 8.8pt)[Programar el control de 8 mesas sin solapamientos, carrito en línea, POS de salón y tablero KDS sincronizado.]],
    [#text(size: 8.8pt)[Next.js 14, React 18, Tailwind CSS, MongoDB Atlas, NextAuth.]],
    [#text(size: 8.8pt)[Módulos operativos `/reservations`, `/pedidos`, `/pos` y `/kitchen`.]],

    [#text(size: 8.8pt)[4. Integrar pagos electrónicos (tarjeta y QR Simple).]],
    [#text(size: 8.8pt)[Implementar generación de referencias QR Simple, verificación en servidor, regla de adelanto 30% y arqueo diario.]],
    [#text(size: 8.8pt)[API REST Next.js, validación servidor, estándar QR ASFI (sandbox).]],
    [#text(size: 8.8pt)[Endpoints `/api/payments/qr` y `/api/payments/qr/verify` operativos.]],

    [#text(size: 8.8pt)[5. Implementar asistente IA y Bambú Rewards.]],
    [#text(size: 8.8pt)[Conectar Google Gemini con inyección dinámica del menú e historial en `systemInstruction` y sistema de puntos por consumo.]],
    [#text(size: 8.8pt)[`@google/genai` (`gemini-3.5-flash-lite`), prompt de contexto cerrado.]],
    [#text(size: 8.8pt)[Widget conversacional `/api/chat` y módulo `/recompensas`.]],

    [#text(size: 8.8pt)[6. Desarrollar analítica histórica de demanda.]],
    [#text(size: 8.8pt)[Construir agregaciones sobre órdenes para calcular ingresos, horarios pico, ranking de platos y mezcla de pagos.]],
    [#text(size: 8.8pt)[Consultas de agregación Mongoose, API `/api/analytics`.]],
    [#text(size: 8.8pt)[Panel administrativo `/analytics` con indicadores clave en vivo.]],

    [#text(size: 8.8pt)[7. Verificar calidad, seguridad y aceptación.]],
    [#text(size: 8.8pt)[Ejecutar pruebas de caja negra, caja blanca, estrés, UAT y auditar controles ISO/IEC 27001, 27002 y 25010.]],
    [#text(size: 8.8pt)[Vitest, validación E2E en 13 rutas, matrices ISO y UAT.]],
    [#text(size: 8.8pt)[Informe de pruebas (100% rutas HTTP 200, 90% UAT) y matrices ISO.]],
  ),
  caption: [Matriz de Objetivos Específicos, Acciones de Investigación y Entregables],
  kind: table,
) <tab-matriz-objetivos>
#fuente[Elaboración propia (2026).]

== Justificación de la Investigación

=== Justificación Técnica

El sistema web sustituye los registros dispersos en papel por una arquitectura unificada sobre Next.js 14 y MongoDB Atlas que concentra interfaz responsiva, lógica de negocio en endpoints REST y persistencia en la nube sin requerir servidores físicos dentro del local. El uso de NextAuth con sesiones JWT y cifrado `bcryptjs` resguarda el acceso por roles, mientras que la integración de Google Gemini en modo de contexto cerrado responde consultas reales de la carta sin alucinar precios ni desviarse hacia temas ajenos al restaurante.

=== Justificación Operativa

La sincronización directa entre el módulo de reservaciones (`/reservations`), el punto de venta (`/pos`) y el tablero de cocina (`/kitchen`) elimina la pérdida de comandas y los errores entre carnes y guarniciones durante los picos de afluencia. El personal de caja liquida cada cuenta con cálculo automático de subtotales y arqueo diario, lo que acorta los tiempos de cobro y evita solapamientos sobre las ocho mesas disponibles.

=== Justificación Económica

El modelo de despliegue en la nube opera con un costo estimado de Bs. 500 mensuales en producción y evita inversiones iniciales en hardware dedicado o licencias propietarias. Al canalizar pedidos propios desde el sistema web, el restaurante prescinde de intermediarios externos que cobran comisiones entre 15% y 30% por venta, reduce las mermas causadas por errores de comanda y recupera la inversión en menos de un año, alcanzando una relación beneficio-costo de 1,80.

=== Justificación Social y Ambiental

Para los comensales de la ciudad de El Alto, el sistema web habilita reservas, consulta de precios y pedidos desde cualquier navegador las 24 horas sin obligar a instalar programas adicionales. Para el personal operativo, disminuye la sobrecarga de llamadas repetitivas y la tensión propia de los cierres manuales de caja. En el plano ambiental, la sustitución de talonarios de comandas, libretas y rollos de papel térmico por pantallas KDS y comprobantes digitales consolida una política de cero papel dentro del establecimiento.

== Metodología y Técnicas de Investigación

=== Enfoque, Tipo y Diseño de Investigación

El estudio sigue un enfoque metodológico mixto (cualitativo y cuantitativo), conforme a las directrices de #cite(<hernandez2014>, form: "prose", supplement: "p. 534"). En la dimensión cualitativa se examinaron los procedimientos internos, los roles del personal y los cuellos de botella del servicio mediante entrevistas semiestructuradas y observación directa en el local. En la dimensión cuantitativa se recolectaron y tabularon datos numéricos de una muestra de clientes y métricas técnicas de desempeño del software.

Por su propósito, el trabajo corresponde a una investigación aplicada y tecnológica orientada a construir una solución informática concreta. Por su profundidad, es descriptiva y proyectiva. El diseño es no experimental y de corte transversal @hernandez2014, pues la dinámica operativa del restaurante se observó en su entorno real sin manipular variables de forma artificial.

=== Población y Cálculo Estadístico de la Muestra

Para dimensionar la encuesta de diagnóstico dirigida a los clientes del Restaurante Bambú se estimó una población finita semanal promedio de $N = 180$ comensales habituales en franjas de almuerzo y cena. Se aplicó la fórmula estadística para poblaciones finitas propuesta en la metodología de investigación cuantitativa @hernandez2014:

$ n = (N dot Z^2 dot p dot q) / (e^2 (N - 1) + Z^2 dot p dot q) $

Donde $n$ es el tamaño de la muestra, $N = 180$ representa la población objetivo, $Z$ es el valor crítico asociado al nivel de confianza (véase @tab-nivel-confianza), $p = 0,5$ y $q = 0,5$ expresan la máxima variabilidad esperada ante la ausencia de encuestas previas, y $e = 0,082$ corresponde al margen de error aceptado ($8,2\%$).

#figure(
  table(
    columns: (1.6fr, 1.4fr, 2.2fr),
    stroke: apa-stroke,
    fill: white,
    inset: 5pt,
    align: (center, center, left),
    table.header(
      [#text(fill: black, weight: "bold", size: 9pt)[Nivel de Confianza]],
      [#text(fill: black, weight: "bold", size: 9pt)[Valor Crítico ($Z$)]],
      [#text(fill: black, weight: "bold", size: 9pt)[Aplicación Habitual]],
    ),
    [90%], [1,645], [Estudios exploratorios y diagnósticos comerciales PYME (adoptado).],
    [95%], [1,960], [Investigaciones sociales y de mercado de alcance amplio.],
    [99%], [2,576], [Estudios clínicos o de alta precisión estadística.],
  ),
  caption: [Valores Críticos de la Distribución Normal ($Z$) según Nivel de Confianza],
  kind: table,
) <tab-nivel-confianza>
#fuente[Adaptado de Hernández Sampieri et al. (2014, p. 178).]

Al sustituir los parámetros con un nivel de confianza del 90% ($Z = 1,645$), se obtiene:

$ n = (180 dot (1,645)^2 dot 0,5 dot 0,5) / ((0,082)^2 dot (180 - 1) + (1,645)^2 dot 0,5 dot 0,5) = (121,771) / (1,204 + 0,677) = (121,771) / (1,880) approx 64,77 arrow.r n = 65 $

En consecuencia, la encuesta estructurada (Anexo E.2) se aplicó a *65 comensales*, complementada con una entrevista presencial semiestructurada al administrador y encargado de caja (Anexo E.1), observación directa de tiempos de espera en salón y revisión documental de cartas y comandas físicas.

=== Metodología de Desarrollo de Software (Shape Up)

Para la construcción del sistema web se adoptó la metodología ágil *Shape Up*, formulada por #cite(<singer2019>, form: "prose", supplement: "p. 7"). Se eligió frente a Scrum porque este proyecto fue ejecutado por un desarrollador autónomo con un horizonte académico acotado de 14 semanas; en ese escenario, ceremonias diseñadas para equipos multidisciplinarios numerosos (como reuniones diarias de pie o pilas infinitas de historias) introducen burocracia innecesaria. Shape Up trabaja con *apetito fijo* (tiempo máximo asignado por ciclo), alcance acotado antes de programar y entregas verticales completas que incluyen modelo de datos, API REST e interfaz.

El proceso se estructuró en cuatro fases por ciclo (*Shaping* para dar forma y acotar riesgos, *Betting* para priorizar los módulos de mayor impacto, *Building* para la construcción vertical completa y *Cooldown* para pruebas, depuración y estabilización), ejecutadas en cuatro ciclos sucesivos:

+ *Ciclo 1 (Núcleo y Autenticación):* Estructura base en Next.js 14, conexión a MongoDB Atlas con Mongoose, sesiones JWT con NextAuth y gestión del catálogo de menú y categorías.
+ *Ciclo 2 (Reservaciones, POS y Cocina KDS):* Gestión de las ocho mesas por horario y capacidad sin solapamientos, punto de venta de salón y tablero de cocina en tiempo real.
+ *Ciclo 3 (Pedidos y Pagos Electrónicos):* Carrito de compras, pedidos para llevar, regla de adelanto del 30% en órdenes grandes y flujo de cobro con tarjeta y QR Simple Bolivia (entorno sandbox).
+ *Ciclo 4 (IA Generativa, Fidelización, Analítica y Cooldown):* Asistente conversacional con Google Gemini en contexto cerrado, módulo Bambú Rewards, panel `/analytics` y fase final de verificación (pruebas de caja negra, caja blanca, estrés, ISO y UAT).

== Alcances y Aportes

=== Alcance Temático y Límites

El sistema web abarca seis módulos funcionales integrados: (a) gestión de reservaciones sobre las ocho mesas en Salón Principal, Terraza y Zona VIP; (b) catálogo interactivo y pedidos en línea con configuración de carnes, guarniciones y adelanto del 30% en pedidos de tres o más platos; (c) punto de venta (POS) con registro de órdenes presenciales y cierre de caja; (d) tablero de cocina en vivo (KDS) con estados `PENDING`, `PREPARING`, `READY` y `DELIVERED`; (e) asistente conversacional con Google Gemini bajo contexto cerrado y programa de puntos Bambú Rewards; y (f) panel de analítica histórica de ingresos, horarios pico y productos más solicitados.

Respecto a los límites del proyecto, el sistema web no contempla gestión de almacenes o compras a proveedores (ERP de inventarios), contabilidad tributaria de libros mayores ni administración de planillas salariales. La integración de pagos mediante QR Simple y tarjeta se valida en entorno sandbox de pruebas, dejando la activación con credenciales bancarias comerciales sujeta al trámite institucional del restaurante ante Red Enlace y el SIN.

=== Alcance Geográfico

La implementación se circunscribe a las instalaciones del Restaurante Bambú (The Grill Bambú), ubicado en la ciudad de El Alto, departamento de La Paz, Estado Plurinacional de Bolivia (zona urbana central de referencia: $16^degree 30' 16''$ S, $68^degree 09' 47''$ O), cuya cobertura de atención presencial y pedidos para llevar se ilustra en la @fig-mapa-el-alto.

#figure(
  {
    set par(justify: false, first-line-indent: 0pt, leading: 0.55em)
    set text(size: 8.8pt, fill: black, hyphenate: false)
    diagram(
      spacing: (22pt, 22pt),
      node-stroke: 0.75pt + black,
      edge-stroke: 0.7pt + luma(90),
      node((0, 0), [Zona 16 de Julio\ (Norte)], fill: white, inset: 6pt, corner-radius: 0pt, width: 3.4cm),
      node((2, 0), [Aeropuerto Intl.\ El Alto], fill: white, inset: 6pt, corner-radius: 0pt, width: 3.4cm),
      node((1, 1), [*RESTAURANTE BAMBÚ*\ (The Grill Bambú)\ El Alto · La Paz\ 16°30'S, 68°09'O], fill: luma(240), stroke: 1.2pt + black, inset: 8pt, corner-radius: 0pt, width: 4.8cm),
      node((0, 2), [Av. Juan Pablo II /\ Ciudad Satélite], fill: white, inset: 6pt, corner-radius: 0pt, width: 3.6cm),
      node((2, 2), [Ceja de El Alto /\ Conexión La Paz], fill: white, inset: 6pt, corner-radius: 0pt, width: 3.6cm),
      edge((0, 0), (1, 1), "<->", label: [Eje Norte], label-sep: 4pt),
      edge((2, 0), (1, 1), "<->", label: [Av. 6 de Marzo], label-sep: 4pt),
      edge((0, 2), (1, 1), "<->", label: [Radio urbano], label-sep: 4pt),
      edge((2, 2), (1, 1), "<->", label: [Acceso central], label-sep: 4pt),
    )
  },
  caption: [Ubicación Geográfica y Área de Cobertura del Restaurante Bambú en El Alto, La Paz],
) <fig-mapa-el-alto>
#fuente[Elaboración propia con base en cartografía urbana de la ciudad de El Alto (2026).]

=== Alcance Temporal

El proyecto se desarrolló durante un horizonte de 14 semanas lectivas, entre el 1 de septiembre de 2026 y el 8 de diciembre de 2026, cubriendo levantamiento de datos, diseño, ejecución de los cuatro ciclos Shape Up, verificación técnica y validación final con usuarios (Anexo I).

=== Alcance Legal

El sistema web se enmarca en la normativa boliviana vigente: el Artículo 130 de la Constitución Política del Estado sobre protección de datos personales @cpe2009; la Ley N.º 164 General de Telecomunicaciones, Tecnologías de Información y Comunicación respecto a documentos digitales y comercio electrónico @ley164; la Ley N.º 1080 de Ciudadanía Digital @ley1080; y el Reglamento para Servicios de Pago Móvil e Interoperabilidad mediante Códigos QR de la ASFI @asfi2021.

=== Aportes de la Investigación

En el plano académico, el trabajo documenta la aplicación conjunta de Shape Up, modelos documentales en la nube, inteligencia artificial generativa de contexto cerrado y estándares internacionales ISO/IEC 27001, 27002 y 25010 en un caso real de la Carrera de Ingeniería de Sistemas de UNIFRANZ. En el ámbito ingenieril, entrega una arquitectura replicable para negocios locales sin infraestructura on-premise. Finalmente, en el ámbito social y sectorial, brinda a las PYMES gastronómicas de El Alto una alternativa viable para modernizar su servicio sin depender de servicios intermediarios con comisiones elevadas.
