// Portada del Capítulo III: Marco Práctico
#import "../config/formato.typ": *

#portada-capitulo("CAPÍTULO III.", "MARCO PRÁCTICO")
#set page(numbering: "1", number-align: right + top)

== Introducción

Este capítulo documenta la ingeniería aplicada del sistema web del Restaurante Bambú a partir del diagnóstico de la situación actual (Anexos A, B y E) y la propuesta tecnológica de contexto (Anexo H). Comprende la especificación de actores, módulos y requerimientos funcionales y no funcionales, la ejecución por ciclos bajo la metodología Shape Up, los diagramas de flujo y UML 2.5, la arquitectura y esquemas reales en MongoDB Atlas, las capturas de las interfaces implementadas y la verificación mediante pruebas de software y auditorías ISO/IEC 27001, 27002 y 25010.

// 3.2 Ingeniería de Requerimientos y Ejecución Shape Up
#include "ingenieria_requerimientos.typ"

// 3.2 Diagramas de Flujo y Actividades
#include "diagrama_flujo.typ"

// 3.3 Diagramas UML de Desarrollo y Despliegue
#include "diagramas_desarrollo.typ"

// 3.4 Arquitectura General, API REST y Esquema de Base de Datos
#include "modelado_proyecto.typ"

// 3.5 Desarrollo del Sistema Web e Interfaces Implementadas
#include "desarrollo_proyecto.typ"

// 3.6 Pruebas de Software, Seguridad ISO 27001/27002 y Calidad ISO 25010
#include "monitoreo_evaluacion.typ"
