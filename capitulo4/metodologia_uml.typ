#import "../config/formato.typ": *

== Metodología de Desarrollo Shape Up y Modelado UML

=== Fundamentos de la Metodología Ágil Shape Up

La elección de una metodología de ingeniería de software debe responder al tamaño del equipo, la incertidumbre del alcance y el plazo disponible @sommerville2016. Aunque Scrum es un marco difundido en equipos multidisciplinarios grandes, su dependencia de ceremonias diarias, estimaciones en puntos de historia y pilas de tareas sin límite suele generar fricción cuando el desarrollo recae en un solo ingeniero con un calendario académico cerrado.

*Shape Up*, propuesta por #cite(<singer2019>, form: "prose", supplement: "pp. 7–15") en Basecamp, invierte la lógica tradicional de estimación: en lugar de calcular cuánto tardará una lista indefinida de requisitos, fija un *apetito* (tiempo máximo dispuesto a invertir en un ciclo) y moldea el alcance para entregar una solución completa dentro de ese límite. Su estructura se organiza en cuatro fases:

+ *Shaping (Dar forma):* Se delimita el problema operativo, se trazan los límites de lo que queda fuera y se esbozan los flujos críticos para eliminar ambigüedades técnicas antes de programar.
+ *Betting (Priorización):* Se seleccionan únicamente las propuestas (*pitches*) de mayor retorno para el negocio, descartando tareas accesorias.
+ *Building (Construcción):* Se desarrollan cortes verticales completos (esquema de datos, API REST e interfaz) organizados en ámbitos independientes (*scopes*), cuyo avance pasa de la incertidumbre ("cuesta arriba") a la ejecución verificada ("cuesta abajo") mediante gráficos de colina (*Hill Charts*).
+ *Cooldown (Enfriamiento):* Periodo reservado al cierre del ciclo para ejecutar pruebas automatizadas, corregir defectos, auditar seguridad y consolidar documentación sin introducir nuevas funcionalidades.

La @tab-shapeup-vs-scrum sintetiza los criterios que sustentan la selección de Shape Up en este proyecto.

#figure(
  table(
    columns: (1.5fr, 2.0fr, 2.0fr),
    stroke: apa-stroke,
    fill: white,
    inset: 5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 9pt)[Criterio]],
      [#text(fill: black, weight: "bold", size: 9pt)[Scrum]],
      [#text(fill: black, weight: "bold", size: 9pt)[Shape Up (Adoptada)]],
    ),
    [Equipo ideal], [Equipos de 5 a 9 personas con roles fijos (PO, Scrum Master, Devs).], [Desarrollador autónomo o equipos pequeños (1 a 3 personas).],
    [Control del tiempo], [Estima duración a partir de un backlog creciente.], [Tiempo fijo (*Appetite*) con alcance flexible y acotado.],
    [Gestión de deuda], [Suele posponer pruebas y ajustes a sprints futuros.], [Incluye fase formal de *Cooldown* para pruebas y cierre.],
    [Seguimiento], [Velocidad en puntos de historia y quemado de tareas.], [*Scopes* verticales y avance visual mediante *Hill Charts*.],
  ),
  caption: [Comparativa Metodológica entre Scrum y Shape Up para el Proyecto],
  kind: table,
) <tab-shapeup-vs-scrum>
#fuente[Elaboración propia con base en Singer (2019, pp. 12–29).]

=== Lenguaje Unificado de Modelado (UML 2.5)

El Lenguaje Unificado de Modelado (UML) constituye el estándar industrial para especificar, visualizar y documentar los artefactos estructurales y conductuales de un sistema de software @booch2005. En la fase de diseño del sistema web del Restaurante Bambú se emplean seis vistas complementarias:

+ *Diagrama de Casos de Uso:* Identifica a los actores (Cliente, Mesero/Cajero, Cocinero, Administrador) y las interacciones funcionales que el sistema ofrece a cada uno.
+ *Diagrama de Clases / Colecciones:* Representa la estructura lógica de entidades, atributos, tipos y relaciones del dominio.
+ *Diagrama de Secuencia:* Detalla el intercambio cronológico de mensajes entre navegador, Route Handlers, MongoDB Atlas y servicios externos (Google Gemini / QR Simple).
+ *Diagrama de Actividades:* Modela el flujo de trabajo paso a paso, incluyendo decisiones y bifurcaciones de negocio (como la regla de adelanto del 30%).
+ *Diagrama de Estados:* Controla el ciclo de vida válido de las entidades críticas, como las transiciones de una orden (`PENDING` → `PREPARING` → `READY` → `DELIVERED`).
+ *Diagrama de Despliegue:* Describe la topología física y en la nube donde se ejecutan los nodos del sistema (navegadores, Vercel, MongoDB Atlas y Google Gemini API).
