#import "../config/formato.typ": *

== Marco Legal Boliviano y Pagos Electrónicos

=== Normativa Nacional Aplicable al Sistema Web

El desarrollo y operación de un sistema web transaccional en el Estado Plurinacional de Bolivia debe ajustarse a cuatro instrumentos normativos fundamentales:

+ *Constitución Política del Estado (Artículo 130):* Reconoce la Acción de Protección de Privacidad, garantizando que toda persona pueda conocer, actualizar o suprimir datos personales almacenados en registros informáticos y exigiendo resguardo sobre la información de clientes @cpe2009.
+ *Ley N.º 164 (Ley General de Telecomunicaciones, Tecnologías de Información y Comunicación):* Establece el marco jurídico para la validez de los documentos digitales, el comercio electrónico y la confidencialidad en el tratamiento de datos en redes públicas @ley164.
+ *Ley N.º 1080 (Ley de Ciudadanía Digital):* Promueve el ejercicio de derechos y transacciones mediante medios digitales seguros, respaldando la autenticación electrónica y el acceso equitativo a servicios en línea @ley1080.
+ *Reglamento ASFI para Servicios de Pago Móvil e Interoperabilidad mediante Códigos QR:* Define los requisitos técnicos y de seguridad que permiten a cualquier entidad bancaria boliviana escanear y liquidar un código QR interoperable estándar @asfi2021.

=== Comercio Electrónico y Medios de Pago en Bolivia

El comercio electrónico exige mecanismos de cobro seguros que minimicen la fricción en el cierre de la compra @laudon2022ecommerce. En el mercado boliviano, los pagos digitales en restaurantes se articulan principalmente mediante dos canales formales: la red bancaria de tarjetas operada por *Red Enlace (ATC S.A.)* junto a su pasarela *CyberSource* (bajo el estándar internacional *PCI DSS v4.0*, que prohíbe almacenar números de tarjeta en el servidor del comercio @pcidss2022), y el sistema nacional *QR Simple*, interoperable entre bancos y billeteras móviles reguladas por la ASFI.

=== Funcionamiento del QR Simple y Regla Operativa de Adelanto

El código *QR Simple dinámico* encapsula el identificador del comercio, el monto exacto en bolivianos (`BOB`), la referencia única del pedido y un periodo de vigencia acotado (30 minutos), evitando errores de digitación y comprobantes reutilizados @asfi2021.

En el sistema web del Restaurante Bambú, los pagos electrónicos operan en *entorno sandbox* verificable mediante los endpoints `/api/payments/qr` y `/api/payments/qr/verify`, que generan una carga estructurada (`BO.QRSIMPLE|BAMBU|<referencia>|BOB|<monto>|<pedido>`). Asimismo, para proteger al restaurante frente a cancelaciones en órdenes voluminosas, el sistema aplica una regla de negocio calculada siempre en servidor: los pedidos de tres o más platos requieren pago electrónico completo o un adelanto obligatorio del 30% antes de pasar a preparación. La activación de credenciales comerciales definitivas de Red Enlace EON queda documentada como trámite administrativo posterior de puesta en marcha comercial.
