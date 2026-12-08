#import "../config/formato.typ": *

== Seguridad, Calidad, Pruebas y Estimación de Costos

=== Estándares de Seguridad de la Información: ISO/IEC 27001, 27002 y OWASP

La norma *ISO/IEC 27001:2022* establece los requisitos para implantar, mantener y mejorar un Sistema de Gestión de la Seguridad de la Información (SGSI) orientado a preservar la confidencialidad, integridad y disponibilidad de los activos digitales mediante la evaluación y tratamiento sistemático de riesgos @iso27001. Como complemento operativo, la norma *ISO/IEC 27002:2022* organiza 93 controles de seguridad en cuatro categorías temáticas: controles organizacionales, de personas, físicos y tecnológicos @iso27002.

En el nivel específico de ingeniería web, el proyecto *OWASP Top 10* cataloga las vulnerabilidades de mayor impacto en sistemas conectados a Internet (como control de acceso roto, fallos criptográficos, inyección NoSQL/XSS y diseño inseguro), de modo que sirve como lista técnica de verificación antes de la puesta en producción @owasp2021.

=== Modelo de Calidad del Software: ISO/IEC 25010 (SQuaRE)

La familia de normas *ISO/IEC 25000 (SQuaRE)* proporciona un marco objetivo para especificar y evaluar la calidad del producto de software. En particular, *ISO/IEC 25010* define ocho características fundamentales que guían la evaluación del Capítulo III @iso25010, sintetizadas en la @tab-iso25010-teoria.

#figure(
  table(
    columns: (1.5fr, 3.6fr),
    stroke: apa-stroke,
    fill: white,
    inset: 5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 9pt)[Característica]],
      [#text(fill: black, weight: "bold", size: 9pt)[Definición según ISO/IEC 25010]],
    ),
    [*Adecuación funcional*], [Grado en que el sistema proporciona funciones que satisfacen las necesidades explícitas e implícitas del negocio.],
    [*Eficiencia de desempeño*], [Desempeño relativo a los tiempos de respuesta, rendimiento y recursos consumidos bajo condiciones definidas.],
    [*Compatibilidad*], [Capacidad para intercambiar información con otros servicios (pasarelas, API de IA) y operar en distintos navegadores.],
    [*Usabilidad*], [Facilidad con que usuarios reales comprenden, aprenden y operan el sistema con baja tasa de errores.],
    [*Fiabilidad*], [Grado en que el sistema ejecuta sus funciones sin fallos durante un periodo establecido y se recupera ante incidentes.],
    [*Seguridad*], [Protección de los datos e integridad de las transacciones frente a accesos o modificaciones no autorizadas.],
    [*Mantenibilidad*], [Facilidad para modificar, corregir, probar o ampliar el código sin degradar la estabilidad existente.],
    [*Portabilidad*], [Capacidad de transferir o desplegar el sistema en distintos entornos de hardware o proveedores cloud.],
  ),
  caption: [Características de Calidad del Producto de Software según ISO/IEC 25010],
  kind: table,
) <tab-iso25010-teoria>
#fuente[Elaborado con base en ISO/IEC 25010 (2023).]

=== Teoría de Pruebas de Software y Accesibilidad Web

#cite(<myers2011>, form: "prose", supplement: "p. 6") definen las pruebas de software como el proceso sistemático de ejecutar un programa con la intención de detectar defectos antes de su uso en producción. Un plan completo combina cuatro enfoques:

+ *Pruebas de Caja Negra:* Verifican entradas y salidas desde la perspectiva del usuario final sin inspeccionar el código interno, validando tanto flujos nominales como casos límite y entradas inválidas.
+ *Pruebas de Caja Blanca:* Examinan la lógica interna, ramas condicionales, recálculos de servidor y respuestas de endpoints mediante pruebas unitarias automatizadas (en este proyecto, con *Vitest*).
+ *Pruebas de Rendimiento y Estrés:* Evalúan latencia media y estabilidad del sistema bajo usuarios concurrentes para detectar cuellos de botella en horarios pico.
+ *Pruebas de Accesibilidad y Aceptación (UAT):* Contrastan la usabilidad conforme a las pautas *WCAG 2.2 Nivel AA* (contraste mínimo 4,5:1, etiquetas semánticas y navegación por teclado @w3c2023) y recogen la conformidad directa de los usuarios finales del restaurante.

=== Estimación de Costos de Software y Evaluación Financiera

La estimación formal de costos en ingeniería de software recurre a modelos paramétricos como *COCOMO II* y el análisis de *Puntos de Función*, que relacionan la complejidad de entradas, salidas, consultas, colecciones de datos e interfaces externas con el esfuerzo en personas-mes @boehm2000.

Para demostrar la viabilidad económica del proyecto frente a la inversión inicial y los costos recurrentes en la nube, #cite(<sapag2014>, form: "prose", supplement: "pp. 319–332") establecen tres indicadores financieros clave:

- *Relación Beneficio-Costo ($B / C$):* Cociente entre el total de beneficios monetarios anuales y el total de costos ($B / C = B / C$). Un proyecto es económicamente viable cuando $B / C > 1$.
- *Valor Actual Neto (VAN):* Suma de los flujos netos futuros descontados a una tasa de oportunidad $r$, menos la inversión inicial $I_0$:
  $ "VAN" = -I_0 + sum_(t=1)^n (F_t) / ((1 + r)^t) $
  Un resultado $"VAN" > 0$ confirma que el proyecto genera riqueza neta por encima del costo de oportunidad.
- *Tasa Interna de Retorno (TIR):* Tasa de descuento que hace que el VAN sea igual a cero; el proyecto es rentable cuando $"TIR" > r$.
