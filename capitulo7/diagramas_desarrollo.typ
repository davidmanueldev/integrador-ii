#import "../config/formato.typ": *

== Diagramas UML de Desarrollo y Despliegue

Para documentar el diseño estructural y conductual del sistema web siguiendo UML 2.5 @booch2005, se presentan los diagramas de casos de uso por subsistema con relaciones `<<include>>` y `<<extend>>`, diagramas de secuencia de los flujos críticos con fragmentos combinados (`alt` y `par`), diagrama de estados, diagrama de clases del modelo documental Mongoose y diagrama de despliegue en la nube.

=== Diagramas de Casos de Uso por Subsistema

La @fig-cu-comercial representa las interacciones del *Cliente* dentro del *Subsistema Comercial y de Atención*, delimitado por la frontera del sistema web.

#figure(
  image("../assets/diagramas_uml/06_cu_comercial.svg", width: 96%),
  caption: [Diagrama de Casos de Uso — Subsistema Comercial y de Atención al Cliente],
) <fig-cu-comercial>
#fuente[Elaboración propia (2026).]

Por su parte, la @fig-cu-operativo modela las operaciones internas restringidas por autenticación NextAuth y validación de rol (`isAdmin()`) para salón, cocina y administración.

#figure(
  image("../assets/diagramas_uml/07_cu_operativo.svg", width: 96%),
  caption: [Diagrama de Casos de Uso — Subsistema Operativo POS, Cocina (KDS) y Administración],
) <fig-cu-operativo>
#fuente[Elaboración propia (2026).]

=== Diagramas de Secuencia de Flujos Críticos

La @fig-secuencia-reserva muestra la secuencia de validación de disponibilidad en tiempo real sobre las ocho mesas registradas en MongoDB Atlas para evitar solapamientos.

#figure(
  image("../assets/diagramas_uml/08_secuencia_reserva.svg", width: 96%),
  caption: [Diagrama de Secuencia — Proceso de Reservación de Mesas sin Solapamientos],
) <fig-secuencia-reserva>
#fuente[Elaboración propia (2026).]

La @fig-secuencia-qr detalla la secuencia de pago electrónico con QR Simple Bolivia en entorno sandbox, incluyendo el recálculo obligatorio del monto y la regla de adelanto del 30% en servidor.

#figure(
  image("../assets/diagramas_uml/09_secuencia_qr.svg", width: 96%),
  caption: [Diagrama de Secuencia — Pago Electrónico QR Simple y Regla de Adelanto del 30%],
) <fig-secuencia-qr>
#fuente[Elaboración propia (2026).]

Finalmente, la @fig-secuencia-ia describe la secuencia exacta ejecutada por `/api/chat`: consulta en paralelo del catálogo real e historial del cliente en MongoDB Atlas, construcción del `systemInstruction` de contexto cerrado e invocación al modelo `gemini-3.5-flash-lite`.

#figure(
  image("../assets/diagramas_uml/10_secuencia_ia.svg", width: 98%),
  caption: [Diagrama de Secuencia — Consulta al Asistente Conversacional de Contexto Cerrado],
) <fig-secuencia-ia>
#fuente[Elaboración propia (2026).]

=== Diagrama de Estados del Ciclo de Vida del Pedido

Cada documento en la colección `Order` transita exclusivamente por estados controlados desde el servidor (`PENDING`, `PREPARING`, `READY`, `DELIVERED` o `CANCELLED`), impidiendo saltos inconsistentes entre salón y cocina (véase @fig-estados).

#figure(
  image("../assets/diagramas_uml/11_estados_pedido.svg", width: 100%),
  caption: [Diagrama de Estados del Pedido entre POS y Tablero de Cocina (KDS)],
) <fig-estados>
#fuente[Elaboración propia (2026).]

=== Diagrama de Clases y Colecciones de Datos (Modelo Documental Mongoose)

El sistema web persiste su información en ocho colecciones modeladas con Mongoose ODM sobre MongoDB Atlas, cuyas clases, atributos, métodos y multiplicidades se sintetizan en la @fig-clases-bd.

#figure(
  image("../assets/diagramas_uml/12_clases_mongoose.svg", width: 100%),
  caption: [Diagrama de Clases y Colecciones del Modelo de Datos en MongoDB Atlas (Mongoose)],
) <fig-clases-bd>
#fuente[Elaboración propia con base en los modelos en `src/models/` (2026).]

=== Diagrama de Despliegue en la Nube

La @fig-despliegue muestra la topología de ejecución: los navegadores de clientes y terminales del restaurante se comunican sobre HTTPS/TLS con la infraestructura serverless de Vercel, que conecta de forma segura con MongoDB Atlas, Google Gemini API y la validación de códigos QR Simple.

#figure(
  image("../assets/diagramas_uml/13_despliegue_cloud.svg", width: 100%),
  caption: [Diagrama de Despliegue e Infraestructura Cloud del Sistema Web],
) <fig-despliegue>
#fuente[Elaboración propia (2026).]
