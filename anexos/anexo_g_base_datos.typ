// Anexo G: Especificación Formal y Normalización de la Base de Datos
#import "../config/diagramas.typ": *

== Anexo G: Especificación Formal y Normalización de la Base de Datos

#v(0.8em)
Este anexo presenta el diseño formal de la base de datos relacional para el Restaurante Bambú implementada sobre PostgreSQL (Supabase), demostrando el cumplimiento de la atomicidad de datos, la normalización hasta Tercera Forma Normal (3FN) y el Modelo Entidad-Relación (MER).

=== G.1 Diagrama Entrada – Proceso – Salida (E-P-S) de la Base de Datos

#v(0.4em)
#figure(
  image("../diagramas_png/Diagrama 6_ E-P-S de la base de datos (Anexo G.1).png", width: 85%),
  caption: [Diagrama Entrada – Proceso – Salida (E-P-S) de la Base de Datos],
)

#pagebreak()

=== G.2 Definición y Descomposición de Datos Atómicos

El principio de atomicidad establece que un atributo debe contener un valor indivisible dentro de su contexto semántico, evitando almacenar conjuntos de datos o campos compuestos en una sola columna.

#v(0.8em)
#figure(
  image("../diagramas_png/Diagrama 7_ Datos atómicos y normalización (Anexo G.2 y G.3).png", width: 65%),
  caption: [Esquema de Descomposición de Atributos hacia Datos Atómicos],
)

#v(0.8em)
#figure(
  table(
    columns: (1.4fr, 1.8fr, 2.3fr),
    stroke: 0.5pt,
    fill: (_, row) => if row == 0 { rgb("#f5f5f5") } else { white },
    [*Concepto / Entidad*], [*Atributo No Atómico (Evitado)*], [*Atributos Atómicos Normalizados (Aplicados)*],
    [Usuario], [NombreCompleto: "David Manuel Mamani"], [`nombres` (VARCHAR), `apellidos` (VARCHAR)],
    [Mesa en Salón], [UbicacionMesa: "Mesa 4 Salón Principal"], [`numero_mesa` (INT), `zona_salon` (VARCHAR), `capacidad` (INT)],
    [Reserva de Mesa], [MomentoReserva: "15/11/2025 19:30"], [`fecha` (DATE), `hora_inicio` (TIME), `hora_fin` (TIME)],
    [Detalle de Comanda], [PlatosPedidos: "2 Pique Macho, 3 Refrescos"], [Tabla asociativa `PEDIDO_ITEM` con: `pedido_id`, `producto_id`, `cantidad`, `precio_unitario`],
    [Transacción Pago], [PagoInfo: "Tarjeta 150 BOB RedEnlace Aprobado"], [`monto_total` (DECIMAL), `metodo_pago` (ENUM), `codigo_autorizacion` (VARCHAR), `estado` (ENUM)],
  ),
  caption: [Descomposición de Atributos hacia Datos Atómicos],
)

#v(0.5em)
=== G.3 Demostración del Proceso de Normalización (1FN, 2FN y 3FN)

El diseño de la base de datos se sometió al proceso formal de normalización:

1. *Primera Forma Normal (1FN):*
   - *Regla:* Todos los atributos deben contener valores escalares atómicos, existir una clave primaria definida y no haber grupos repetitivos.
   - *Aplicación:* En lugar de almacenar listas de platillos dentro de `PEDIDO`, se formalizó la entidad `PEDIDO_ITEM`. Cada columna (`cantidad`, `precio_unitario`) alberga un único valor escalar indivisible.

2. *Segunda Forma Normal (2FN):*
   - *Regla:* Debe encontrarse en 1FN y ningún atributo no clave debe depender parcialmente de una clave primaria compuesta (dependencia funcional completa).
   - *Aplicación:* En la tabla `PEDIDO_ITEM`, cuya clave primaria es `(pedido_id, producto_id)`, los datos descriptivos del platillo (`nombre`, `descripcion`) dependen solo de `producto_id`. Por ende, se aíslan en la tabla `PRODUCTO`. En `PEDIDO_ITEM` solo residen los atributos que dependen de la combinación completa: `cantidad` y `precio_unitario_historico`.

3. *Tercera Forma Normal (3FN):*
   - *Regla:* Debe encontrarse en 2FN y no deben existir dependencias funcionales transitivas (ningún atributo no clave depende de otro atributo no clave: $A -> B$ y $B -> C$).
   - *Aplicación:* En `PRODUCTO`, la descripción de categoría dependía de `categoria_id`. Se creó la tabla `CATEGORIA` (`id`, `nombre`, `descripcion`) para erradicar la transitividad. En `RESERVACION`, no se duplican nombres del cliente, sino que se referencia la clave foránea `usuario_id`.

#v(0.8em)
#figure(
  image("../diagramas_png/Proceso de normalización.png", height: 18.5cm, fit: "contain"),
  caption: [Diagrama Secuencial del Proceso de Normalización Relacional (1FN, 2FN y 3FN)],
)

#pagebreak()

=== G.4 Modelo Entidad-Relación (MER) Normalizado

El siguiente diagrama formal representa las entidades, claves primarias (PK), claves foráneas (FK) y cardinalidades de la base de datos en 3FN con su extensión vectorial:

#v(0.5em)
#figure(
  image("../diagramas_png/Diagrama 8 (versión con 1_N en las relaciones).png", width: 100%),
  caption: [Modelo Entidad-Relación (MER) Físico Normalizado con Cardinalidades 1:N],
)
