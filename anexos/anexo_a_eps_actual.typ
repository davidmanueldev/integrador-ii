// Anexo A: Diagrama Entrada - Proceso - Salida (E-P-S) de la Situación Actual
#import "../config/diagramas.typ": *

== Anexo A: Diagrama Entrada – Proceso – Salida (E-P-S) de la Situación Actual

#v(1em)
El presente anexo documenta la dinámica operativa tradicional del Restaurante Bambú previa a la implementación del sistema web. En la actualidad, los flujos de reservaciones, comandas de pedidos y cobros se llevan a cabo mediante registros manuscritos, soporte verbal e interacciones manuales sin un canal digital centralizado.

=== Descripción de Flujos de la Situación Actual

1. *Proceso de Reservaciones:* El cliente solicita una mesa vía telefónica o presencial. El personal consulta de memoria o revisa un cuaderno de notas físico para verificar la disponibilidad, anotando manualmente los datos del cliente, lo que propicia duplicidad de registros y riesgo de sobreventa.
2. *Proceso de Pedidos y Comandas:* El mesero atiende la mesa y registra los pedidos en talonarios de papel. La comanda física se transporta hacia la cocina, generando demoras en la preparación e inconsistencias por ilegibilidad o extravío de comandas.
3. *Proceso de Cobro y Cierre de Caja:* Al finalizar el consumo, el mesero o cajero suma manualmente los ítems en calculadora. Si el cliente paga en efectivo, se entrega cambio sin emisión de comprobante digital; si solicita transferencia QR, el cliente debe mostrar su pantalla para verificación visual manual. Al finalizar el turno, el cuadre de caja se efectúa contrastando los recibos en papel contra el dinero físico, proceso propenso a descuadres.

=== Diagrama E-P-S de la Situación Actual

#figure(
  scaled-diagram(
    flow-diagram(
      node-stroke: 1pt,
      edge-stroke: 1pt,
      spacing: (20mm, 10mm),

      // Encabezados de Columna
      node((0, 0), [*ENTRADAS (Inputs)*], shape: rect, fill: rgb("#e3f2fd"), corner-radius: 4pt),
      node((1.5, 0), [*PROCESOS ACTUALES*], shape: rect, fill: rgb("#fff3e0"), corner-radius: 4pt),
      node((3, 0), [*SALIDAS (Outputs)*], shape: rect, fill: rgb("#e8f5e9"), corner-radius: 4pt),

      // Bloque 1: Reservas
      node(
        (0, 1),
        align(left)[
          - Solicitud telefónica o presencial\
          - Nombre y teléfono del cliente\
          - Fecha, hora y número de personas
        ],
        shape: rect,
        fill: rgb("#f5f5f5"),
        stroke: 0.5pt,
      ),
      node(
        (1.5, 1),
        align(left)[
          *1. Gestión Manual de Reservas*\
          - Búsqueda visual en cuaderno físico\
          - Verificación empírica de mesas\
          - Anotación manuscrita de datos
        ],
        shape: rect,
        fill: rgb("#ffe0b2"),
        corner-radius: 4pt,
      ),
      node(
        (3, 1),
        align(left)[
          - Registro manuscrito en libreta\
          - Confirmación verbal al cliente\
          - Riesgo de solapamiento de mesas
        ],
        shape: rect,
        fill: rgb("#f5f5f5"),
        stroke: 0.5pt,
      ),

      // Bloque 2: Pedidos / Salón
      node(
        (0, 2),
        align(left)[
          - Consulta verbal del menú\
          - Solicitud de platillos y bebidas\
          - Peticiones especiales verbales
        ],
        shape: rect,
        fill: rgb("#f5f5f5"),
        stroke: 0.5pt,
      ),
      node(
        (1.5, 2),
        align(left)[
          *2. Toma y Despacho de Comandas*\
          - Escritura manual en talonario\
          - Desplazamiento físico a cocina\
          - Notificación verbal de cambios
        ],
        shape: rect,
        fill: rgb("#ffe0b2"),
        corner-radius: 4pt,
      ),
      node(
        (3, 2),
        align(left)[
          - Comanda física en papel\
          - Preparación sujeta a legibilidad\
          - Tiempos muertos de atención
        ],
        shape: rect,
        fill: rgb("#f5f5f5"),
        stroke: 0.5pt,
      ),

      // Bloque 3: Cobro y Liquidación
      node(
        (0, 3),
        align(left)[
          - Solicitud de cuenta por comensal\
          - Dinero en efectivo o captura QR\
          - Datos para nota de cobro
        ],
        shape: rect,
        fill: rgb("#e3f2fd"),
        stroke: 0.5pt,
      ),
      node(
        (1.5, 3),
        align(left)[
          *3. Cobranza y Cierre de Caja*\
          - Suma manual en calculadora\
          - Verificación visual de capturas\
          - Arqueo físico al final del turno
        ],
        shape: rect,
        fill: rgb("#ffe0b2"),
        corner-radius: 4pt,
      ),
      node(
        (3, 3),
        align(left)[
          - Recibo o nota manual en papel\
          - Registro de ingresos desarticulado\
          - Cuadre de caja lento y con errores
        ],
        shape: rect,
        fill: rgb("#e8f5e9"),
        stroke: 0.5pt,
      ),

      // Conexiones de flujo
      edge((0, 1), (1.5, 1), "->"),
      edge((1.5, 1), (3, 1), "->"),
      edge((0, 2), (1.5, 2), "->"),
      edge((1.5, 2), (3, 2), "->"),
      edge((0, 3), (1.5, 3), "->"),
      edge((1.5, 3), (3, 3), "->"),
    ),
    diagram-scale: 65%,
  ),
  caption: [Diagrama Entrada – Proceso – Salida (E-P-S) de la Situación Actual],
)
