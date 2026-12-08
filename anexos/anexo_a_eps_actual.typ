// Anexo A: Diagrama Entrada - Proceso - Salida (E-P-S) de la Situación Actual
#import "../config/diagramas.typ": *
#import "../config/formato.typ": *

== Anexo A: Diagrama Entrada – Proceso – Salida (E-P-S) de la Situación Actual

#v(1em)
El presente anexo documenta la dinámica operativa tradicional del Restaurante Bambú previa a la implementación del sistema web. En la actualidad, los flujos de reservaciones, comandas de pedidos y cobros se llevan a cabo mediante registros manuscritos, soporte verbal e interacciones manuales sin un canal digital centralizado.

=== Descripción de Flujos de la Situación Actual

1. *Proceso de Reservaciones:* El cliente solicita una mesa vía telefónica o presencial. El personal consulta de memoria o revisa un cuaderno de notas físico para verificar la disponibilidad, anotando manualmente los datos del cliente, lo que propicia duplicidad de registros y riesgo de sobreventa.
2. *Proceso de Pedidos y Comandas:* El mesero atiende la mesa y registra los pedidos en talonarios de papel. La comanda física se transporta hacia la cocina, generando demoras en la preparación e inconsistencias por ilegibilidad o extravío de comandas.
3. *Proceso de Cobro y Cierre de Caja:* Al finalizar el consumo, el mesero o cajero suma manualmente los ítems en calculadora. Si el cliente paga en efectivo, se entrega cambio sin emisión de comprobante digital; si solicita transferencia QR, el cliente debe mostrar su pantalla para verificación visual manual. Al finalizar el turno, el cuadre de caja se efectúa contrastando los recibos en papel contra el dinero físico, proceso propenso a descuadres.

=== Diagrama E-P-S de la Situación Actual

#figure(
  image("../diagramas_png/Diagrama 1_ E-P-S de la situación actual (Anexo A).png", width: 85%),
  caption: [Diagrama Entrada – Proceso – Salida (E-P-S) de la Situación Actual],
)
#fuente[Elaboración propia con base en relevamiento de campo (2026).]
