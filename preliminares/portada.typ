// Portada Personalizada UNIFRANZ
#page(paper: "us-letter", 
  margin: (top: 3cm, bottom: 2.5cm, left: 3cm, right: 2.5cm),
  [
    #align(center)[
      #text(weight: "bold", size: 20pt)[
        UNIVERSIDAD PRIVADA "FRANZ TAMAYO"\
        FACULTAD DE INGENIERÍA\
        CARRERA INGENIERÍA DE SISTEMAS
      ]

      #v(1cm)

      // Logo
      #image("../assets/images/logounifranz.png", width: 5cm)

      #v(1cm)

      #text(weight: "bold", size: 12pt)[
        PROYECTO INTEGRADOR INTERMEDIO II
      ]

      #v(1cm)

      #text(weight: "bold", size: 18pt)[
        "SISTEMA WEB DE GESTIÓN DE RESERVACIONES, PEDIDOS Y PUNTO DE VENTA CON INTEGRACIÓN DE RED ENLACE, IA GENERATIVA Y ANALÍTICA DE DEMANDA PARA EL RESTAURANTE BAMBÚ"
      ]

      #v(1cm)

      #text(weight: "bold", size: 16pt)[
        CASO: Restaurante Bambú
      ]

      #align(center)[
        #grid(
          columns: (auto, auto),
          gutter: 10pt,
          align(right)[*AUTOR :*], align(left)[David Manuel Mamani Huanca],
          align(right)[*TUTOR :*], align(left)[Ing. Juan Gabriel Lazcano Balanza],
        )
      ]

      #text(weight: "bold", size: 12pt)[
        EL ALTO – BOLIVIA\
        2025
      ]
    ]
  ],
)

#pagebreak()
