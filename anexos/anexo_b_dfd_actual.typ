// Anexo B: Diagrama de Flujo de Datos (DFD) de la Situación Actual
#import "../config/diagramas.typ": *

== Anexo B: Diagrama de Flujo de Datos (DFD) de la Situación Actual

#v(0.8em)
El Diagrama de Flujo de Datos (DFD) modela la circulación de la información en las operaciones tradicionales del Restaurante Bambú, evidenciando la dependencia de almacenes físicos en papel y la desarticulación entre los actores.

=== DFD Nivel 0: Diagrama de Contexto de la Situación Actual

El nivel de contexto representa la interacción global del restaurante con sus entidades externas: el Cliente, la Cocina y la Administración/Caja.

#v(1em)
#figure(
  scaled-diagram(
    flow-diagram(
      node-stroke: 1pt,
      edge-stroke: 0.8pt,
      spacing: (45mm, 24mm),

      // Entidades Externas
      node((0, 0), align(center)[#text(weight: "bold")[CLIENTE]], shape: rect, fill: rgb("#e8f0fe"), stroke: 1.5pt, inset: 10pt, width: 34mm),
      node((2, 0), align(center)[#text(weight: "bold")[COCINA]], shape: rect, fill: rgb("#fff2df"), stroke: 1.5pt, inset: 10pt, width: 34mm),
      node((1, 1.8), align(center)[#text(weight: "bold")[ADMINISTRADOR / CAJERO]], shape: rect, fill: rgb("#e6f4ea"), stroke: 1.5pt, inset: 10pt, width: 48mm),

      // Proceso Central Nivel 0
      node(
        (1, 0),
        align(center)[
          #text(weight: "bold", size: 10pt)[0.0]\
          #text(weight: "bold")[Gestión Operativa]\
          #text(weight: "bold")[Tradicional Bambú]
        ],
        shape: circle,
        fill: rgb("#fffde7"),
        stroke: 1.5pt,
        inset: 14pt,
      ),

      // Flujos Cliente <-> Proceso Central (Líneas rectas con desplazamiento vertical)
      edge((0, -0.3), (1, -0.3), "->", label: [#text(size: 8pt)[1. Solicitud de reserva / Pedido]], label-pos: 0.5, label-side: left),
      edge((1, 0.3), (0, 0.3), "->", label: [#text(size: 8pt)[2. Confirmación / Nota manual]], label-pos: 0.5, label-side: left),

      // Flujos Proceso Central <-> Cocina (Líneas rectas con desplazamiento vertical)
      edge((1, -0.3), (2, -0.3), "->", label: [#text(size: 8pt)[3. Comanda física en papel]], label-pos: 0.5, label-side: left),
      edge((2, 0.3), (1, 0.3), "->", label: [#text(size: 8pt)[4. Plato preparado listo]], label-pos: 0.5, label-side: left),

      // Flujos Proceso Central <-> Admin (Líneas verticales con desplazamiento horizontal)
      edge((0.85, 0), (0.85, 1.8), "->", label: [#text(size: 8pt)[5. Efectivo / Notas]], label-pos: 0.5, label-side: right),
      edge((1.15, 1.8), (1.15, 0), "->", label: [#text(size: 8pt)[6. Fondo de caja]], label-pos: 0.5, label-side: right),
    ),
    diagram-scale: 75%,
  ),
  caption: [DFD Nivel 0 (Diagrama de Contexto) – Situación Actual],
)

#pagebreak()

=== DFD Nivel 1: Descomposición de Procesos de la Situación Actual

El nivel 1 desglosa la operativa en tres procesos independientes que interactúan con almacenes de datos manuales (cuadernos y talonarios):

#v(0.8em)
#figure(
  scaled-diagram(
    flow-diagram(
      node-stroke: 1pt,
      edge-stroke: 0.8pt,
      spacing: (32mm, 18mm),

      // -------------------------------------------------------------
      // COLUMNA 0: ENTIDAD EXTERNA CLIENTE (3 instancias lógicas para máxima claridad)
      // -------------------------------------------------------------
      node(
        (0, 0),
        align(center)[#text(weight: "bold", size: 9pt)[CLIENTE\ (Reserva)]],
        shape: rect,
        fill: rgb("#e8f0fe"),
        stroke: 1.5pt,
        inset: 8pt,
        width: 30mm,
      ),
      node(
        (0, 1.5),
        align(center)[#text(weight: "bold", size: 9pt)[CLIENTE\ (En Salón)]],
        shape: rect,
        fill: rgb("#e8f0fe"),
        stroke: 1.5pt,
        inset: 8pt,
        width: 30mm,
      ),
      node(
        (0, 3),
        align(center)[#text(weight: "bold", size: 9pt)[CLIENTE\ (Al Cobro)]],
        shape: rect,
        fill: rgb("#e8f0fe"),
        stroke: 1.5pt,
        inset: 8pt,
        width: 30mm,
      ),

      // -------------------------------------------------------------
      // COLUMNA 1: PROCESOS PRINCIPALES (1.0, 2.0, 3.0)
      // -------------------------------------------------------------
      node(
        (1.3, 0),
        align(center)[
          #text(weight: "bold", size: 9pt)[1.0]\
          #text(size: 8pt)[Toma Manual de\ Reservaciones]
        ],
        shape: circle,
        fill: rgb("#fff9c4"),
        stroke: 1.2pt,
        inset: 8pt,
      ),
      node(
        (1.3, 1.5),
        align(center)[
          #text(weight: "bold", size: 9pt)[2.0]\
          #text(size: 8pt)[Toma y Despacho\ de Comandas]
        ],
        shape: circle,
        fill: rgb("#ffe0b2"),
        stroke: 1.2pt,
        inset: 8pt,
      ),
      node(
        (1.3, 3),
        align(center)[
          #text(weight: "bold", size: 9pt)[3.0]\
          #text(size: 8pt)[Cobro y Cuadre\ de Caja Manual]
        ],
        shape: circle,
        fill: rgb("#c8e6c9"),
        stroke: 1.2pt,
        inset: 8pt,
      ),

      // -------------------------------------------------------------
      // COLUMNA 2: ALMACENES DE DATOS Y ENTIDADES DESTINO
      // -------------------------------------------------------------
      node(
        (2.8, 0),
        align(center)[#text(size: 8pt)[*D1:* Cuaderno de Reservas\ (Soporte Físico)]],
        shape: rect,
        fill: rgb("#f5f5f5"),
        stroke: 1pt,
        inset: 6pt,
        width: 44mm,
      ),
      node(
        (2.8, 1),
        align(center)[#text(weight: "bold", size: 9.5pt)[COCINA]],
        shape: rect,
        fill: rgb("#fff2df"),
        stroke: 1.5pt,
        inset: 8pt,
        width: 34mm,
      ),
      node(
        (2.8, 2.1),
        align(center)[#text(size: 8pt)[*D2:* Talonario de Comandas\ (Archivo en Papel)]],
        shape: rect,
        fill: rgb("#f5f5f5"),
        stroke: 1pt,
        inset: 6pt,
        width: 44mm,
      ),
      node(
        (2.8, 3.1),
        align(center)[#text(size: 8pt)[*D3:* Libro Manual de Caja\ (Control Diario)]],
        shape: rect,
        fill: rgb("#f5f5f5"),
        stroke: 1pt,
        inset: 6pt,
        width: 44mm,
      ),
      node(
        (2.8, 4.2),
        align(center)[#text(weight: "bold", size: 9.5pt)[ADMINISTRACIÓN]],
        shape: rect,
        fill: rgb("#e6f4ea"),
        stroke: 1.5pt,
        inset: 8pt,
        width: 38mm,
      ),

      // -------------------------------------------------------------
      // FLUJOS PROCESO 1.0 (RESERVACIONES)
      // -------------------------------------------------------------
      edge((0, -0.2), (1.3, -0.2), "->", label: [#text(size: 7.5pt)[Datos de reserva]], label-pos: 0.5, label-side: left),
      edge((1.3, 0.2), (0, 0.2), "->", label: [#text(size: 7.5pt)[Confirma mesa]], label-pos: 0.5, label-side: left),
      edge((1.3, -0.15), (2.8, -0.15), "->", label: [#text(size: 7.5pt)[Anota reserva]], label-pos: 0.5, label-side: left),
      edge((2.8, 0.15), (1.3, 0.15), "->", label: [#text(size: 7.5pt)[Consulta mesas]], label-pos: 0.5, label-side: left),

      // -------------------------------------------------------------
      // FLUJOS PROCESO 2.0 (COMANDAS Y SALÓN)
      // -------------------------------------------------------------
      edge((0, 1.3), (1.3, 1.3), "->", label: [#text(size: 7.5pt)[Orden comensal]], label-pos: 0.5, label-side: left),
      edge((1.3, 1.7), (0, 1.7), "->", label: [#text(size: 7.5pt)[Sirve pedido]], label-pos: 0.5, label-side: left),
      edge((1.3, 1.5), (2.8, 1), "->", label: [#text(size: 7.5pt)[Comanda física]], label-pos: 0.5, label-side: left),
      edge((2.8, 1), (1.3, 1.5), "->", label: [#text(size: 7.5pt)[Plato listo]], label-pos: 0.5, label-side: left),
      edge((1.3, 1.5), (2.8, 2.1), "->", label: [#text(size: 7.5pt)[Archiva copia]], label-pos: 0.5, label-side: left),

      // -------------------------------------------------------------
      // FLUJOS PROCESO 3.0 (COBRO Y CAJA)
      // -------------------------------------------------------------
      edge((0, 2.8), (1.3, 2.8), "->", label: [#text(size: 7.5pt)[Pago efectivo/QR]], label-pos: 0.5, label-side: left),
      edge((1.3, 3.2), (0, 3.2), "->", label: [#text(size: 7.5pt)[Recibo manual]], label-pos: 0.5, label-side: left),
      edge((2.8, 2.1), (1.3, 3), "->", label: [#text(size: 7.2pt)[Verifica comanda]], label-pos: 0.35, label-side: right),
      edge((1.3, 3), (2.8, 3.1), "->", label: [#text(size: 7.5pt)[Total venta]], label-pos: 0.5, label-side: left),
      edge((2.8, 3.1), (2.8, 4.2), "->", label: [#text(size: 7.5pt)[Arqueo de caja]], label-pos: 0.5, label-side: left),
    ),
    diagram-scale: 75%,
  ),
  caption: [DFD Nivel 1: Descomposición de Procesos de la Situación Actual],
)
