#import "../config/formato.typ": *

== Introducción

En este capítulo final se sintetizan las conclusiones alcanzadas en respuesta directa al objetivo general y a cada uno de los siete objetivos específicos del Proyecto Integrador Intermedio III, respaldadas por tablas comparativas de la operación antes y después del sistema web, junto con las recomendaciones técnicas y comerciales para su continuidad en producción.

== Conclusiones

=== Conclusión General

El presente Proyecto Integrador Intermedio III cumplió satisfactoriamente el objetivo general planteado y dio respuesta a la pregunta de investigación mediante la implementación y verificación del *Sistema Web para la Gestión de Reservaciones, Pedidos y Ventas con Asistente Conversacional basado en Inteligencia Artificial Generativa* para el Restaurante Bambú. La solución centralizó las operaciones de salón, parrilla, caja y atención al comensal sobre una arquitectura moderna en la nube (Next.js 14, MongoDB Atlas, NextAuth y Google Gemini), suprimiendo el uso de papel, reduciendo los errores de comanda y aportando información analítica real para la administración.

La @tab-antes-despues-general contrasta la realidad operativa del establecimiento antes y después de incorporar el sistema web.

#figure(
  table(
    columns: (1.5fr, 2.3fr, 2.4fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 8.4pt)[Proceso Operativo]],
      [#text(fill: black, weight: "bold", size: 8.4pt)[Antes (Operación Manual)]],
      [#text(fill: black, weight: "bold", size: 8.4pt)[Después (Con el Sistema Web)]],
    ),
    [*Reservaciones de mesas*], [Anotadas en cuaderno físico sin control de ocupación, provocando cruces de horario en horas pico.], [Disponibilidad en tiempo real de las 8 mesas por fecha, horario y capacidad (`/reservations`) con cero solapamientos.],
    [*Comandas salón – cocina*], [Escritas en papel y llevadas a pie; extravíos y errores frecuentes en carnes y guarniciones.], [Flujo digital directo desde `/pos` hacia el tablero de cocina KDS (`/kitchen`) con estados en vivo.],
    [*Cobros y cierre de caja*], [Dependencia de efectivo y revisión manual lenta de capturas bancarias, con descuadres al cierre.], [Cobro unificado con QR Simple, tarjeta y efectivo reflejado automáticamente en el arqueo diario.],
    [*Atención y fidelización*], [Personal interrumpido por preguntas repetitivas; 0% de registro de clientes frecuentes.], [Asistente conversacional Google Gemini 24/7 con contexto cerrado y acumulación automática en Bambú Rewards.],
    [*Analítica de demanda*], [Ausencia total de datos históricos sobre platos más vendidos o horarios pico.], [Panel `/analytics` con ingresos diarios, horarios de mayor afluencia y ranking de productos en vivo.],
  ),
  caption: [Comparativa Operativa Antes y Después de la Implementación del Sistema Web],
  kind: table,
) <tab-antes-despues-general>
#fuente[Elaboración propia (2026).]

=== Conclusiones Respecto a los Objetivos Específicos

Con el fin de verificar el cumplimiento individual de cada meta trazada en el Capítulo I, se formulan siete conclusiones correspondientes a los objetivos específicos:

+ *Respecto al Objetivo Específico 1 (Análisis operativo y requerimientos):* La entrevista al personal, la observación directa y la encuesta a la muestra calculada ($n = 65$ comensales) identificaron de forma cuantitativa las falencias del restaurante (80,0% reportó inconvenientes en reservas o comandas y 81,6% prefirió pagos digitales), lo que permitió formalizar 24 requerimientos funcionales y 12 requerimientos no funcionales trazables.
+ *Respecto al Objetivo Específico 2 (Diseño arquitectónico, datos e interfaces):* Se diseñó una arquitectura web en tres capas sobre Next.js 14 y MongoDB Atlas con ocho colecciones modeladas en Mongoose (`User`, `UserInfo`, `Category`, `MenuItem`, `Table`, `Reservation`, `Order` y `RewardRedemption`), respaldada por diagramas UML completos y una interfaz responsiva operable en caja, tabletas y teléfonos.
+ *Respecto al Objetivo Específico 3 (Construcción de reservaciones, pedidos, POS y KDS):* Bajo los ciclos de la metodología Shape Up se construyeron e integraron los módulos `/reservations`, `/pedidos`, `/pos` y `/kitchen`, eliminando los talonarios físicos y garantizando la trazabilidad de estados desde `PENDING` hasta `DELIVERED`.
+ *Respecto al Objetivo Específico 4 (Integración de pagos electrónicos):* Se incorporó el flujo de cobro con tarjeta y QR Simple Bolivia en entorno sandbox (`/api/payments/qr` y `/api/payments/qr/verify`), con recálculo de totales en servidor y aplicación automática del adelanto del 30% en pedidos de tres o más platos.
+ *Respecto al Objetivo Específico 5 (Asistente IA y fidelización):* El endpoint `/api/chat` conectado a Google Gemini (`gemini-3.5-flash-lite`) validó el enfoque de contexto cerrado al inyectar en tiempo real el catálogo de platos e historial reciente del cliente en `systemInstruction`, resolviendo consultas sin inventar precios y articulándose con el programa de puntos Bambú Rewards.
+ *Respecto al Objetivo Específico 6 (Analítica histórica de demanda):* El módulo `/analytics` consolidó consultas de agregación sobre las órdenes registradas, dotando a la administración de visibilidad inmediata sobre ingresos, horarios pico, ranking de los ocho platos más vendidos y distribución de medios de pago.
+ *Respecto al Objetivo Específico 7 (Verificación, seguridad ISO y factibilidad):* Las pruebas confirmaron 13/13 rutas en HTTP 200 sin errores en consola, 41/41 rutas compiladas, 21/21 casos unitarios en Vitest (76% de cobertura crítica), latencia media de 320 ms con 200 usuarios concurrentes, 90% de aceptación UAT y cumplimiento de los controles ISO/IEC 27001, 27002 y 25010. Económicamente, el proyecto resultó viable con $B / C = 1,80$ en el primer año, $"VAN" = "Bs. " 44.761,75$ y $"TIR" = 221,11\%$.

La @tab-antes-despues-objetivos resume el cambio medible alcanzado por cada objetivo específico.

#figure(
  table(
    columns: (1.0cm, 2.3fr, 2.5fr, 1.5cm),
    stroke: apa-stroke,
    fill: white,
    inset: 4pt,
    align: (center, left, left, center),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.2pt)[Obj.]],
      [#text(fill: black, weight: "bold", size: 8.2pt)[Situación Previa (Antes)]],
      [#text(fill: black, weight: "bold", size: 8.2pt)[Resultado Logrado (Después)]],
      [#text(fill: black, weight: "bold", size: 8.2pt)[Evidencia]],
    ),
    [OE-1], [Diagnóstico empírico sin especificación formal.], [24 RF y 12 RNF documentados con base en encuesta ($n=65$).], [@tab-rf, @tab-rnf],
    [OE-2], [Sin arquitectura ni modelo de datos digital.], [8 colecciones Mongoose, 15 endpoints REST y UML completo.], [@fig-clases-bd, @tab-api-rest],
    [OE-3], [Libretas de reservas y comandas en papel.], [8 mesas en tiempo real, POS de salón y KDS sincronizados.], [@fig-ui-reservas, @fig-ui-pos, @fig-ui-kds],
    [OE-4], [Cobro manual con capturas de pantalla en celular.], [QR Simple (sandbox), tarjeta, recálculo servidor y adelanto 30%.], [CN-05 / CB-03],
    [OE-5], [Consultas repetitivas atendidas por teléfono; sin lealtad.], [Asistente Gemini en contexto cerrado 24/7 y Bambú Rewards.], [CN-06 / CN-07],
    [OE-6], [0% de historial estadístico de demanda.], [Panel `/analytics` con ingresos, horarios pico y top 8 platos.], [@fig-ui-analitica],
    [OE-7], [Sin controles de calidad, seguridad ni métricas.], [13/13 rutas OK, 21/21 Vitest, 90% UAT, ISO y $B/C=1,80$.], [@tab-iso25010-eval, @tab-costos-beneficios],
  ),
  caption: [Evaluación Comparativa Antes y Después por Objetivo Específico],
  kind: table,
) <tab-antes-despues-objetivos>
#fuente[Elaboración propia (2026).]
