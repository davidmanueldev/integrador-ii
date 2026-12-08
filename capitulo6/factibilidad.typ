#import "../config/formato.typ": *

== Factibilidad Técnica

El proyecto es técnicamente viable porque se apoya en herramientas consolidadas de código abierto y servicios cloud gestionados que eliminan la necesidad de adquirir o administrar servidores físicos locales (*on-premise*). Para el desarrollo y la operación diaria en el Restaurante Bambú, los requerimientos de hardware, software y talento humano se detallan en la @tab-recursos-tecnicos.

#figure(
  table(
    columns: (1.5fr, 2.3fr, 2.1fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 8.5pt)[Categoría]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Recurso Requerido]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Disponibilidad / Función]],
    ),
    [Hardware local], [1 PC convencional de caja con UPS, 1 pantalla o tableta para cocina (KDS) y celulares de meseros.], [Equipos existentes en el restaurante; acceso vía navegador sin instalaciones.],
    [Conectividad], [Conexión a Internet banda ancha Wi-Fi con respaldo de datos móviles.], [Disponible en el local en El Alto.],
    [Software base], [Next.js 14, React 18, Tailwind CSS, Mongoose 7.6, NextAuth 4, Vitest y Git.], [Licencias open-source (costo Bs. 0).],
    [Servicios cloud], [Vercel Cloud, MongoDB Atlas, Google Gemini API y QR Simple (Red Enlace).], [Pago bajo demanda con alta disponibilidad y respaldos automáticos.],
    [Talento humano], [1 desarrollador full-stack (postulante) y 1 tutor académico; 5 operarios en el local.], [Equipo cubierto durante las 14 semanas del proyecto.],
  ),
  caption: [Requerimientos de Hardware, Software, Servicios Cloud y Recursos Humanos],
  kind: table,
) <tab-recursos-tecnicos>
#fuente[Elaboración propia (2026).]

== Factibilidad Operativa

La factibilidad operativa es favorable. Las pantallas del sistema web fueron construidas con diseño responsivo y flujos directos adaptados a cada rol del local @norman2013. Para los clientes, la reserva de mesa en `/reservations`, el armado de pedidos en `/pedidos` y el asistente conversacional en español no exigen capacitación previa ni descarga de aplicaciones adicionales. Para el personal de caja, salón y cocina, la inducción práctica sobre `/pos` y `/kitchen` requiere menos de cuatro horas, lo que se corroboró en las pruebas de aceptación de usuarios (UAT) con un 90% de aprobación.

== Factibilidad Económica y Estimación de Costos

=== Estimación del Tamaño y Costo de Desarrollo (Puntos de Función)

Con base en el análisis de Puntos de Función y modelos de estimación de esfuerzo @boehm2000, se cuantificó la complejidad funcional del sistema web considerando sus 14 entradas externas, 8 salidas principales, 10 consultas, 8 archivos lógicos internos (colecciones Mongoose) y 3 interfaces externas (Google Gemini API, pasarela QR Simple y Google OAuth 2.0), tal como detalla la @tab-puntos-funcion.

#figure(
  table(
    columns: (2.6fr, 1.1fr, 1.1fr, 1.2fr),
    stroke: apa-stroke,
    fill: (_, row) => if row == 0 { white } else { white },
    inset: 4.5pt,
    align: (left, center, center, center),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.5pt)[Componente Funcional]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Cantidad]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Peso Medio]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Subtotal PF]],
    ),
    [Entradas Externas (EI — formularios y operaciones `POST`/`PUT`)], [14], [4], [56],
    [Salidas Externas (EO — reportes `/analytics`, arqueo, comprobantes QR)], [8], [5], [40],
    [Consultas Externas (EQ — búsquedas de menú, mesas y reservas)], [10], [4], [40],
    [Archivos Lógicos Internos (ILF — 8 colecciones MongoDB/Mongoose)], [8], [7], [56],
    [Interfaces Externas (EIF — Gemini API, QR Simple, Google OAuth)], [3], [5], [15],
    [*Total Puntos de Función sin Ajustar (UFP)*], [*43*], [—], [*207*],
  ),
  caption: [Estimación del Tamaño Funcional del Sistema Web mediante Puntos de Función],
  kind: table,
) <tab-puntos-funcion>
#fuente[Elaboración propia con base en Boehm et al. (2000).]

Aplicando un factor de ajuste de complejidad técnica de $"VAF" = 0,65 + 0,01 times 38 = 1,03$, se obtiene un tamaño ajustado de $"AFP" = 207 times 1,03 = 213,2$ Puntos de Función. Dicho alcance corresponde a cuatro meses de implementación full-stack de un desarrollador en el mercado local, valorizados en *Bs. 10.000* como inversión inicial de desarrollo.

=== Presupuesto de Costos e Ingresos / Beneficios (Año 1 — 2026)

La @tab-costos-beneficios presenta el desglose completo de costos del primer año (inversión de desarrollo más 12 meses de operación en la nube a precios vigentes de 2026) frente a los beneficios operativos proyectados para el Restaurante Bambú.

#figure(
  table(
    columns: (1.5fr, 2.5fr, 1.1fr),
    stroke: apa-stroke,
    fill: (_, row) => if row == 5 or row == 11 { luma(245) } else { white },
    inset: 4.5pt,
    align: (left, left, right),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.5pt)[Rubro de Costo (Año 1)]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Detalle Técnico / Operativo]],
      [#text(fill: black, weight: "bold", size: 8.5pt)[Monto (Bs.)]],
    ),
    [Desarrollo del sistema], [4 meses de implementación full-stack (213,2 PF ajustados).], [10.000],
    [Nube y base de datos], [Vercel Pro + MongoDB Atlas en la nube (12 meses).], [3.750],
    [IA y dominio web], [Consumo Google Gemini API (aprox. 500 consultas/día) + dominio anual.], [1.410],
    [Pasarela Red Enlace EON], [Tarifa de mantenimiento Bs. 70/mes × 12 (entorno piloto: Bs. 0).], [840],
    [*TOTAL COSTO AÑO 1 ($C$)*], [*Incluye inversión inicial + aprox. Bs. 500/mes de operación cloud*], [*16.000*],

    [#text(fill: black, weight: "bold", size: 8.5pt)[Rubro de Beneficio (Año 1)]],
    [#text(fill: black, weight: "bold", size: 8.5pt)[Justificación Operativa Anual]],
    [#text(fill: black, weight: "bold", size: 8.5pt)[Monto (Bs.)]],

    [Ahorro en horas-hombre], [Atención automatizada de consultas frecuentes vía asistente IA 24/7.], [9.600],
    [Reducción de mermas], [Eliminación de errores en comandas físicas y descuadres de caja.], [7.200],
    [Pedidos directos sin comisión], [Canal propio evitando comisiones del 15% al 30% de intermediarios.], [10.800],
    [Política cero papel], [Supresión de talonarios de comandas, libretas y rollos térmicos.], [1.200],
    [*TOTAL BENEFICIO AÑO 1 ($B$)*], [*Proyección operativa conservadora del primer año*], [*28.800*],
  ),
  caption: [Presupuesto Anual de Costos y Beneficios Operativos del Sistema Web (Gestión 2026)],
  kind: table,
) <tab-costos-beneficios>
#fuente[Elaboración propia con base en cotizaciones cloud y diagnóstico del Restaurante Bambú (2026).]

== Análisis Costo-Beneficio, VAN y TIR

Para evaluar la rentabilidad del proyecto conforme a #cite(<sapag2014>, form: "prose", supplement: "pp. 320–332"), se calcularon tanto los indicadores del primer año como la proyección de flujos netos a tres años con una tasa de descuento comercial de $r = 12\%$ anual.

En el primer año, la *Relación Beneficio-Costo* y el *Beneficio Neto* resultan ampliamente favorables:

$ B / C_("Año 1") = (28.800) / (16.000) = 1,80 > 1 quad ; quad "Beneficio Neto" = 28.800 - 16.000 = "Bs. " 12.800 $

Esto indica que por cada boliviano invertido en desarrollo y operación durante el primer año, el restaurante obtiene Bs. 1,80 en ahorros e ingresos retenidos. A partir del segundo año solo persiste el gasto operativo en la nube y pasarela (Bs. 6.000 anuales), generando un flujo neto de Bs. 22.800 por año. La @tab-flujo-van presenta el flujo proyectado a tres años.

#pagebreak()

#figure(
  table(
    columns: (1.4fr, 1.3fr, 1.3fr, 1.3fr, 1.3fr),
    stroke: apa-stroke,
    fill: (_, row) => if row == 0 { white } else { white },
    inset: 4.5pt,
    align: (left, right, right, right, right),
    table.header(
      [#text(fill: black, weight: "bold", size: 8.3pt)[Concepto (Bs.)]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Año 0]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Año 1]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Año 2]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Año 3]],
    ),
    [Inversión inicial], [-10.000,00], [0,00], [0,00], [0,00],
    [Beneficios anuales ($B_t$)], [0,00], [28.800,00], [28.800,00], [28.800,00],
    [Costos operativos ($C_t$)], [0,00], [-6.000,00], [-6.000,00], [-6.000,00],
    [*Flujo Neto ($F_t$)*], [*-10.000,00*], [*22.800,00*], [*22.800,00*], [*22.800,00*],
    [*Valor Actual ($r = 12\%$)*], [*-10.000,00*], [*20.357,14*], [*18.176,02*], [*16.228,59*],
  ),
  caption: [Flujo de Caja Proyectado a Tres Años y Valor Actual Descontado al 12%],
  kind: table,
) <tab-flujo-van>
#fuente[Elaboración propia aplicando criterios de Sapag Chain et al. (2014).]

A partir de los flujos descontados de la @tab-flujo-van se obtienen los indicadores financieros finales:

- *Valor Actual Neto (VAN al 12%, 3 años):* $"VAN" = -10.000,00 + 20.357,14 + 18.176,02 + 16.228,59 = "Bs. " 44.761,75 > 0$.
- *Tasa Interna de Retorno (TIR a 3 años):* $"TIR" = 221,11\% > 12\%$.
- *Relación Beneficio-Costo descontada a 3 años:* $B / C_("3 años") = ("69.172,74") / ("24.410,99") = 2,83$.
- *Periodo de Recuperación de la Inversión (Payback):* aproximadamente *5,3 meses* de operación continua.

== Factibilidad Social y Ambiental

En el ámbito social, el sistema web amplía el acceso de los comensales de la ciudad de El Alto a reservas en tiempo real, consulta de carta en lenguaje natural y pagos interoperables con QR Simple desde cualquier teléfono con navegador. Para los trabajadores del restaurante (meseros, cocineros y cajero), reduce la carga de trabajo repetitivo, suprime los roces causados por comandas ilegibles y ordena los turnos de mayor demanda.

En el plano ambiental, la sustitución integral de libretas de reserva, talonarios de pedidos y rollos de papel térmico mediante el tablero digital de cocina (KDS) y comprobantes electrónicos evita la generación continua de residuos de papel no reciclable, consolidando una práctica operativa sostenible dentro del sector gastronómico alteño.
