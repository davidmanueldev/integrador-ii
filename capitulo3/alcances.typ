== Alcances y Límites

=== Alcances

#v(1em)
El desarrollo del sistema web estará circunscrito a los siguientes módulos funcionales:

- *Módulo de Reservaciones:* Autogestión de reserva de mesas por parte de los clientes, visualización de disponibilidad en tiempo real y panel administrativo para la asignación y confirmación.
- *Módulo de Pedidos y Punto de Venta (POS):* Interfaz para el registro de comandas, seguimiento del estado del pedido y gestión del cobro en caja.
- *Integración de Pagos (Red Enlace):* Conexión mediante API con la pasarela de pagos Red Enlace para el procesamiento de cobros electrónicos.
- *Asistente Conversacional (IA Generativa):* Integración de un modelo de lenguaje (LLM) configurado específicamente para responder consultas sobre el menú, horarios, ubicación y disponibilidad del restaurante en lenguaje natural.
- *Módulo de Analítica de Demanda:* Generación de reportes descriptivos y visualizaciones gráficas basadas en el historial de datos transaccionales, identificando platos más vendidos, horarios pico y frecuencia de visitas.

=== Límites

#v(1em)
Para acotar el proyecto a un esfuerzo realizable y alineado al objetivo general, se establecen las siguientes limitantes:

- *Gestión de Inventarios y Almacenes:* El sistema no controlará el stock de ingredientes, mermas ni registrará el ingreso de insumos de proveedores.
- *Gestión de Recursos Humanos y Nóminas:* No se incluirá control de asistencia, pago de salarios ni expedientes del personal.
- *Contabilidad General:* El sistema registrará los ingresos (ventas), pero no funcionará como un sistema contable integral (no gestionará impuestos, pago a proveedores ni libros mayores).
- *Predicción Avanzada (Machine Learning Predictivo):* La "analítica de demanda" se basará estrictamente en estadística descriptiva histórica. No se entrenarán modelos predictivos del clima o estacionalidad futura que requieran algoritmos complejos fuera del alcance.
- *Restricciones de la IA:* El asistente conversacional estará limitado por un contexto cerrado (prompt engineering) para responder *únicamente* sobre el Restaurante Bambú, evitando que sea utilizado para consultas generales o fuera de propósito.
