// Anexo G: Especificación Formal y Normalización de la Base de Datos
#import "../config/diagramas.typ": *

== Anexo G: Especificación Formal y Normalización de la Base de Datos

#v(0.8em)
Este anexo presenta el diseño formal de la base de datos relacional para el Restaurante Bambú implementada sobre PostgreSQL (Supabase), demostrando el cumplimiento de la atomicidad de datos, la normalización hasta Tercera Forma Normal (3FN) y el Modelo Entidad-Relación (MER).

=== G.1 Diagrama Entrada – Proceso – Salida (E-P-S) de la Base de Datos

#v(0.4em)
#figure(
  scaled-diagram(
    flow-diagram(
      node-stroke: 1pt,
      edge-stroke: 0.8pt,
      spacing: (22mm, 10mm),

      // Cabeceras
      node((0, 0), [*ENTRADAS DE DATOS*], shape: rect, fill: rgb("#e8f0fe"), stroke: 1.2pt, inset: 6pt, width: 45mm),
      node((1.5, 0), [*PROCESAMIENTO SGBD*], shape: rect, fill: rgb("#fff2df"), stroke: 1.2pt, inset: 6pt, width: 45mm),
      node((3, 0), [*SALIDAS DE INFORMACIÓN*], shape: rect, fill: rgb("#e6f4ea"), stroke: 1.2pt, inset: 6pt, width: 45mm),

      // Bloque 1
      node(
        (0, 1),
        align(left)[#text(size: 7.5pt)[• Registro de clientes y staff\ • Capacidad y estado de mesas\ • Credenciales autenticadas]],
        shape: rect,
        fill: white,
        stroke: 0.7pt,
        inset: 6pt,
        width: 45mm,
      ),
      node(
        (1.5, 1),
        align(left)[#text(size: 7.5pt)[*Transacciones ACID*\ • Restricciones de clave foránea\ • Control de reservas en vivo\ • Índices de búsqueda primaria]],
        shape: rect,
        fill: rgb("#fff8e1"),
        stroke: 0.7pt,
        inset: 6pt,
        width: 45mm,
      ),
      node(
        (3, 1),
        align(left)[#text(size: 7.5pt)[• Disponibilidad de mesas 24/7\ • Sesiones seguras validadas\ • Control de roles y accesos]],
        shape: rect,
        fill: white,
        stroke: 0.7pt,
        inset: 6pt,
        width: 45mm,
      ),

      // Bloque 2
      node(
        (0, 2),
        align(left)[#text(size: 7.5pt)[• Menú, precios e ingredientes\ • Categorías gastronómicas\ • Textos descriptivos de platos]],
        shape: rect,
        fill: white,
        stroke: 0.7pt,
        inset: 6pt,
        width: 45mm,
      ),
      node(
        (1.5, 2),
        align(left)[#text(size: 7.5pt)[*Indexación Vectorial*\ • Extensión pgvector (1536 dim)\ • Distancia coseno HNSW\ • Búsqueda semántica RAG]],
        shape: rect,
        fill: rgb("#fff8e1"),
        stroke: 0.7pt,
        inset: 6pt,
        width: 45mm,
      ),
      node(
        (3, 2),
        align(left)[#text(size: 7.5pt)[• Catálogo digital filtrable\ • Respuestas semánticas de IA\ • Sugerencias de platillos]],
        shape: rect,
        fill: white,
        stroke: 0.7pt,
        inset: 6pt,
        width: 45mm,
      ),

      // Bloque 3
      node(
        (0, 3),
        align(left)[#text(size: 7.5pt)[• Comandas y pedidos de salón\ • Transacciones Red Enlace\ • Códigos de pago QR Simple]],
        shape: rect,
        fill: white,
        stroke: 0.7pt,
        inset: 6pt,
        width: 45mm,
      ),
      node(
        (1.5, 3),
        align(left)[#text(size: 7.5pt)[*Auditoría y Agregación*\ • Cálculo de subtotales y total\ • Actualización de estados POS\ • Consolidación histórica]],
        shape: rect,
        fill: rgb("#fff8e1"),
        stroke: 0.7pt,
        inset: 6pt,
        width: 45mm,
      ),
      node(
        (3, 3),
        align(left)[#text(size: 7.5pt)[• Tickets digitales y recibos\ • Cuadre de caja automatizado\ • Tableros de analítica histórica]],
        shape: rect,
        fill: white,
        stroke: 0.7pt,
        inset: 6pt,
        width: 45mm,
      ),

      // Flujos horizontales limpios
      edge((0, 1), (1.5, 1), "->"),
      edge((1.5, 1), (3, 1), "->"),
      edge((0, 2), (1.5, 2), "->"),
      edge((1.5, 2), (3, 2), "->"),
      edge((0, 3), (1.5, 3), "->"),
      edge((1.5, 3), (3, 3), "->"),
    ),
    diagram-scale: 75%,
  ),
  caption: [Diagrama E-P-S del Sistema de Base de Datos],
)

#pagebreak()

=== G.2 Definición y Descomposición de Datos Atómicos

El principio de atomicidad establece que un atributo debe contener un valor indivisible dentro de su contexto semántico, evitando almacenar conjuntos de datos o campos compuestos en una sola columna.

#v(0.5em)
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

#pagebreak()

=== G.4 Modelo Entidad-Relación (MER) Normalizado

El siguiente diagrama formal representa las entidades, claves primarias (PK), claves foráneas (FK) y cardinalidades de la base de datos en 3FN con su extensión vectorial:

#v(0.5em)
#figure(
  scaled-diagram(
    flow-diagram(
      node-stroke: 1pt,
      edge-stroke: 0.8pt,
      spacing: (22mm, 10mm),

      // -------------------------------------------------------------
      // COLUMNA 0: USUARIOS, PEDIDOS Y PAGOS
      // -------------------------------------------------------------
      node(
        (0, 0),
        align(left)[
          #text(weight: "bold", size: 8.5pt)[USUARIO]\
          #line(length: 100%, stroke: 0.5pt)\
          #text(size: 7.2pt)[
            *id* (PK): UUID\
            email: String (Unique)\
            nombres: String\
            apellidos: String\
            rol: Enum (Admin/Staff/Client)\
            creado_en: Timestamp
          ]
        ],
        shape: rect,
        fill: rgb("#e8f0fe"),
        stroke: 1.5pt,
        inset: 6pt,
        width: 44mm,
      ),

      node(
        (0, 1.8),
        align(left)[
          #text(weight: "bold", size: 8.5pt)[PEDIDO (POS)]\
          #line(length: 100%, stroke: 0.5pt)\
          #text(size: 7.2pt)[
            *id* (PK): UUID\
            *usuario_id* (FK): UUID\
            *mesa_id* (FK): UUID\
            total: Decimal\
            estado: Enum\
            creado_en: Timestamp
          ]
        ],
        shape: rect,
        fill: rgb("#fff2df"),
        stroke: 1.5pt,
        inset: 6pt,
        width: 44mm,
      ),

      node(
        (0, 3.4),
        align(left)[
          #text(weight: "bold", size: 8.5pt)[PAGO_TRANSACCION]\
          #line(length: 100%, stroke: 0.5pt)\
          #text(size: 7.2pt)[
            *id* (PK): UUID\
            *pedido_id* (FK): UUID\
            monto: Decimal\
            metodo: Enum (Tarj/QR/Efec)\
            pasarela: String (RedEnlace)\
            codigo_autorizacion: String\
            estado: Enum
          ]
        ],
        shape: rect,
        fill: rgb("#fff2df"),
        stroke: 1.5pt,
        inset: 6pt,
        width: 44mm,
      ),

      // -------------------------------------------------------------
      // COLUMNA 1: RESERVAS, MESAS Y DETALLE DE COMANDA
      // -------------------------------------------------------------
      node(
        (1.5, 0),
        align(left)[
          #text(weight: "bold", size: 8.5pt)[RESERVACION]\
          #line(length: 100%, stroke: 0.5pt)\
          #text(size: 7.2pt)[
            *id* (PK): UUID\
            *usuario_id* (FK): UUID\
            *mesa_id* (FK): UUID\
            fecha: Date\
            hora_inicio: Time\
            personas: Int\
            estado: Enum
          ]
        ],
        shape: rect,
        fill: rgb("#e6f4ea"),
        stroke: 1.5pt,
        inset: 6pt,
        width: 42mm,
      ),

      node(
        (1.5, 1.2),
        align(left)[
          #text(weight: "bold", size: 8.5pt)[MESA]\
          #line(length: 100%, stroke: 0.5pt)\
          #text(size: 7.2pt)[
            *id* (PK): UUID\
            numero: Int\
            capacidad: Int\
            zona: String\
            estado: Enum
          ]
        ],
        shape: rect,
        fill: rgb("#e0f2f1"),
        stroke: 1.5pt,
        inset: 6pt,
        width: 38mm,
      ),

      node(
        (1.5, 2.5),
        align(left)[
          #text(weight: "bold", size: 8.5pt)[PEDIDO_ITEM]\
          #line(length: 100%, stroke: 0.5pt)\
          #text(size: 7.2pt)[
            *id* (PK): UUID\
            *pedido_id* (FK): UUID\
            *producto_id* (FK): UUID\
            cantidad: Int\
            precio_unitario: Decimal
          ]
        ],
        shape: rect,
        fill: rgb("#fce4ec"),
        stroke: 1.5pt,
        inset: 6pt,
        width: 42mm,
      ),

      // -------------------------------------------------------------
      // COLUMNA 2: CATEGORÍAS, PRODUCTOS Y EXTENSIÓN VECTORIAL
      // -------------------------------------------------------------
      node(
        (3, 0.8),
        align(left)[
          #text(weight: "bold", size: 8.5pt)[CATEGORIA]\
          #line(length: 100%, stroke: 0.5pt)\
          #text(size: 7.2pt)[
            *id* (PK): UUID\
            nombre: String\
            descripcion: String
          ]
        ],
        shape: rect,
        fill: rgb("#ede7f6"),
        stroke: 1.5pt,
        inset: 6pt,
        width: 40mm,
      ),

      node(
        (3, 2.0),
        align(left)[
          #text(weight: "bold", size: 8.5pt)[PRODUCTO]\
          #line(length: 100%, stroke: 0.5pt)\
          #text(size: 7.2pt)[
            *id* (PK): UUID\
            *categoria_id* (FK): UUID\
            nombre: String\
            precio: Decimal\
            disponible: Boolean
          ]
        ],
        shape: rect,
        fill: rgb("#e6f4ea"),
        stroke: 1.5pt,
        inset: 6pt,
        width: 42mm,
      ),

      node(
        (3, 3.4),
        align(left)[
          #text(weight: "bold", size: 8.5pt)[PRODUCTO_EMBEDDING]\
          #line(length: 100%, stroke: 0.5pt)\
          #text(size: 7.2pt)[
            *id* (PK): UUID\
            *producto_id* (FK): UUID\
            vector: Vector(1536)\
            contenido_texto: Text
          ]
        ],
        shape: rect,
        fill: rgb("#f3e5f5"),
        stroke: 1.5pt,
        inset: 6pt,
        width: 44mm,
      ),

      // -------------------------------------------------------------
      // RELACIONES Y CARDINALIDADES LIMPIAS
      // -------------------------------------------------------------
      // Usuario -> Reservación y Pedido
      edge((0, 0), (1.5, 0), "->", label: [#text(size: 7pt)[1:N]], label-pos: 0.5, label-side: left),
      edge((0, 0), (0, 1.8), "->", label: [#text(size: 7pt)[1:N]], label-pos: 0.5, label-side: left),

      // Mesa -> Reservación y Pedido
      edge((1.5, 1.2), (1.5, 0), "->", label: [#text(size: 7pt)[1:N]], label-pos: 0.5, label-side: left),
      edge((1.5, 1.2), (0, 1.8), "->", label: [#text(size: 7pt)[1:N]], label-pos: 0.5, label-side: right),

      // Pedido -> Pago y Pedido_Item
      edge((0, 1.8), (0, 3.4), "->", label: [#text(size: 7pt)[1:1]], label-pos: 0.5, label-side: left),
      edge((0, 1.8), (1.5, 2.5), "->", label: [#text(size: 7pt)[1:N]], label-pos: 0.5, label-side: left),

      // Categoría -> Producto -> Pedido_Item & Embedding
      edge((3, 0.8), (3, 2.0), "->", label: [#text(size: 7pt)[1:N]], label-pos: 0.5, label-side: left),
      edge((3, 2.0), (1.5, 2.5), "->", label: [#text(size: 7pt)[1:N]], label-pos: 0.5, label-side: left),
      edge((3, 2.0), (3, 3.4), "->", label: [#text(size: 7pt)[1:1]], label-pos: 0.5, label-side: left),
    ),
    diagram-scale: 58%,
  ),
  caption: [Modelo Entidad-Relación (MER) Normalizado en 3FN con Extensión pgvector],
)
