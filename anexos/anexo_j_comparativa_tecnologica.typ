// Anexo J: Tablas Comparativas de Selección Tecnológica
#import "../config/formato.typ": *

== Anexo J: Tablas Comparativas de Selección Tecnológica

Para fundamentar con criterios objetivos cada herramienta elegida en el sistema web del Restaurante Bambú, se presentan cuatro matrices comparativas que contrastan las alternativas evaluadas durante la etapa de diseño.

=== J.1 Comparativa de Motores de Base de Datos en la Nube

#figure(
  table(
    columns: (1.5fr, 1.5fr, 1.5fr, 1.5fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 8.3pt)[Criterio]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[MongoDB Atlas (Elegida)]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[PostgreSQL (Supabase)]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Firebase Firestore]],
    ),
    [Modelo de datos], [Documental JSON/BSON flexible para pedidos con extras y guarniciones.], [Relacional estricto con migraciones rígidas para ítems compuestos.], [Documental propietario con consultas agregadas limitadas.],
    [Integración Node/Next], [Nativa con Mongoose ODM y `@auth/mongodb-adapter`.], [Requiere ORM adicional (Prisma/Drizzle) y cliente dedicado.], [SDK acoplado a infraestructura de Google Cloud.],
    [Escalabilidad y costo], [Nivel gratuito generoso y escalado gestionado sin pausa automática.], [Pausa automática en plan gratuito tras inactividad.], [Cobro por lectura/escritura variable bajo alta consulta.],
    [Decisión], [*Seleccionada* para operación ágil actual.], [Documentada como ruta futura de escalado con `pgvector`.], [Descartada por rigidez en consultas analíticas.],
  ),
  caption: [Matriz Comparativa de Motores de Base de Datos en la Nube],
  kind: table,
)
#fuente[Elaboración propia (2026).]

=== J.2 Comparativa de Marcos de Trabajo Web Full-Stack

#figure(
  table(
    columns: (1.5fr, 1.5fr, 1.5fr, 1.5fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 8.3pt)[Criterio]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Next.js 14 (Elegido)]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Laravel (PHP)]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Django (Python)]],
    ),
    [Arquitectura], [Full-stack unificado (React SSR + API REST en un solo repositorio).], [MVC monolítico; exige framework JS aparte para POS/KDS reactivo.], [MVT sólido, pero requiere DRF + frontend separado para UI reactiva.],
    [Despliegue cloud], [Serverless inmediato en Vercel con CDN y HTTPS automático.], [Requiere VPS o hosting PHP gestionado con mayor configuración.], [Requiere contenedores o PaaS dedicado (Render/Railway).],
    [Ecosistema IA / Auth], [SDK oficial `@google/genai` y NextAuth v4 integrados.], [Integración REST manual para modelos generativos.], [Muy bueno en IA, pero con mayor latencia en vistas interactivas.],
    [Decisión], [*Seleccionado* por velocidad de desarrollo y despliegue serverless.], [Descartado por doble pila (PHP + JS).], [Descartado por separación frontend/backend innecesaria.],
  ),
  caption: [Matriz Comparativa de Frameworks Web Full-Stack],
  kind: table,
)
#fuente[Elaboración propia (2026).]

=== J.3 Comparativa de Modelos de Inteligencia Artificial Generativa

#figure(
  table(
    columns: (1.5fr, 1.5fr, 1.5fr, 1.5fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 8.3pt)[Criterio]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Google Gemini (Elegido)]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[OpenAI GPT-4o-mini]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Modelo Local (Llama)]],
    ),
    [Latencia y costo], [Muy baja latencia (`gemini-3.5-flash-lite`) y tarifa competitiva.], [Buen rendimiento, costo superior en volumen sostenido.], [Exige servidor GPU propio inviable para una PYME.],
    [Contexto cerrado], [Soporte nativo de `systemInstruction` para inyectar la carta completa.], [Soporte nativo mediante rol `system`.], [Menor adherencia a restricciones estrictas en modelos pequeños.],
    [Accesibilidad Bolivia], [API key directa sin restricciones de facturación regional.], [Requiere tarjeta internacional habilitada para recarga USD.], [Sin costo API pero alto gasto eléctrico y de hardware.],
    [Decisión], [*Seleccionado* por costo, velocidad y disponibilidad directa.], [Alternativa secundaria viable.], [Descartado por costo de infraestructura GPU.],
  ),
  caption: [Matriz Comparativa de Proveedores de Modelos de Lenguaje (LLM)],
  kind: table,
)
#fuente[Elaboración propia (2026).]

=== J.4 Comparativa de Medios de Pago Electrónicos en Bolivia

#figure(
  table(
    columns: (1.5fr, 1.6fr, 1.5fr, 1.4fr),
    stroke: apa-stroke,
    fill: white,
    inset: 4.5pt,
    align: left,
    table.header(
      [#text(fill: black, weight: "bold", size: 8.3pt)[Criterio]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[QR Simple + Red Enlace (Elegido)]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Billeteras Cerradas]],
      [#text(fill: black, weight: "bold", size: 8.3pt)[Stripe / PayPal]],
    ),
    [Operación en Bolivia], [100% interoperable en moneda local (`BOB`) bajo normativa ASFI.], [Limitado a clientes registrados en una sola operadora.], [Sin soporte bancario directo para comercios locales en Bolivia.],
    [Adopción en El Alto], [81,6% de preferencia combinada (55,4% QR + 26,2% tarjeta).], [Adopción menor frente a banca móvil tradicional.], [Casi nula en consumo gastronómico presencial.],
    [Costos comerciales], [Mantenimiento accesible (aprox. Bs. 70/mes) y comisiones reguladas.], [Comisiones por retiro y transferencia entre redes.], [Comisiones internacionales y retenciones cambiarias.],
    [Decisión], [*Seleccionado* (validado en entorno sandbox).], [Descartado por falta de interoperabilidad.], [Descartado por incompatibilidad legal/bancaria local.],
  ),
  caption: [Matriz Comparativa de Pasarelas y Medios de Pago para Bolivia],
  kind: table,
)
#fuente[Elaboración propia con base en normativa ASFI (2021) y encuesta diagnóstica (2026).]
