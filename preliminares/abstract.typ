#align(center)[
  #text(size: 12pt, weight: "bold")[
    ABSTRACT
  ]
]

#v(1.5em)

This Intermediate Integrative Project III designs and implements the Web System for Reservation, Order, and Sales Management with a Conversational Assistant based on Generative Artificial Intelligence for Bambú Restaurant, located in El Alto, La Paz, Bolivia. The project addresses operational bottlenecks caused by manual reservation notebooks, paper kitchen tickets between dining room and grill, slow manual verification of bank transfers, and the lack of structured sales history for administrative decision-making.

Development followed the Shape Up methodology across four incremental cycles using a modern web stack composed of Next.js 14, React 18, Tailwind CSS, MongoDB Atlas with Mongoose, and NextAuth authentication with JWT sessions and bcryptjs hashing. The web system integrates six operational modules: real-time table reservations across the restaurant's eight tables, online menu ordering with a 30% advance rule for large orders, a Point of Sale (POS) synchronized with a live Kitchen Display System (KDS), electronic payments via bank cards and QR Simple Bolivia in sandbox mode, a closed-context conversational assistant powered by Google Gemini (`gemini-3.5-flash-lite`) alongside the Bambú Rewards loyalty program, and a historical demand analytics dashboard.

Verification through black-box testing (13 of 13 routes returning HTTP 200 without errors), white-box unit testing with Vitest (21 test cases and 76% critical logic coverage), load testing (200 concurrent users at 320 ms average latency), ISO/IEC 27001, 27002, and 25010 assessments, and user acceptance testing (90% UAT) confirmed technical reliability. Economically, the projected analysis yielded a first-year benefit-cost ratio of 1.80 and a positive net present value, validating the financial sustainability of digital modernization for mid-sized restaurants in El Alto.
