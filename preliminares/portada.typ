// Portada Personalizada UNIFRANZ (encapsulada en 1 sola página)
#page(
  paper: "us-letter",
  margin: (top: 2.5cm, bottom: 2.2cm, left: 3cm, right: 2.54cm),
  numbering: none,
  [
    #counter(page).update(0)
    #set par(leading: 0.65em, spacing: 0.8em, first-line-indent: 0pt, justify: false)
    #set text(hyphenate: false, fill: black)
    #align(center)[
      #text(weight: "bold", size: 17pt)[
        UNIVERSIDAD PRIVADA “FRANZ TAMAYO”\
        FACULTAD DE INGENIERÍA\
        CARRERA INGENIERÍA DE SISTEMAS
      ]

      #v(0.7cm)

      #image("../assets/images/logounifranz.png", width: 4.5cm)

      #v(0.7cm)

      #text(weight: "bold", size: 12pt)[
        PROYECTO INTEGRADOR INTERMEDIO III
      ]

      #v(0.6cm)

      #text(weight: "bold", size: 15pt)[
        “SISTEMA WEB PARA LA GESTIÓN DE RESERVACIONES, PEDIDOS Y VENTAS CON ASISTENTE CONVERSACIONAL BASADO EN INTELIGENCIA ARTIFICIAL GENERATIVA”
      ]

      #v(0.6cm)

      #text(weight: "bold", size: 13pt)[
        CASO: RESTAURANTE BAMBÚ
      ]

      #v(0.9cm)

      #grid(
        columns: (auto, auto),
        gutter: 10pt,
        align(right)[*AUTOR :*], align(left)[David Manuel Mamani Huanca],
        align(right)[*TUTORA :*], align(left)[M.Sc. Marisol Arguedas Balladares],
      )

      #v(1.2cm)

      #text(weight: "bold", size: 11.5pt)[
        EL ALTO – BOLIVIA\
        2026
      ]
    ]
  ],
)
