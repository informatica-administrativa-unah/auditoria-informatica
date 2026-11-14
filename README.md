# Auditoría informática

Curso de auditoría informática, teoría y práctica, armado por estudiantes de Informática Administrativa de la UNAH para estudiantes. Cubre qué es la auditoría y para qué sirve, sus tipos, cada fase (planeación, ejecución, informe y seguimiento), evidencias y hallazgos, riesgos y controles, y la ética del auditor. La parte práctica trae plantillas listas para usar y una auditoría completa resuelta sobre el área de TI de Comercial El Guayabo, la empresa inventada que usan todos los repos de la organización.

Este repo es de una comunidad estudiantil. No es material oficial de la UNAH ni de ninguna clase. El texto es propio. Los marcos que citamos (NIST, CIS Controls, IIA, ISACA) son públicos o tienen páginas públicas, y están enlazados al final de cada tema; no copiamos texto de normas con derechos de autor.

## Información del curso

| | |
|---|---|
| Carrera | Informática Administrativa, UNAH |
| Nivel | Para la clase de auditoría informática y su planeación, o para tu primer trabajo en auditoría o control interno |
| Lo que necesitás | Leer con calma y escribir mucho. Para el análisis de datos del tema 04, Python y la base del [curso de SQL](https://github.com/informatica-administrativa-unah/sql-de-cero-a-avanzado) |
| Recomendado antes | Haber visto SQL básico y algo de redes; ayuda, no es obligatorio |

## Contenido

| Tema | De qué trata |
|---|---|
| [01 Qué es la auditoría informática](01_Que_es_la_auditoria_informatica/teoria.md) | Definición, para qué sirve, lo que no es, las tres líneas, marcos de referencia |
| [02 Tipos de auditoría](02_Tipos_de_auditoria/teoria.md) | Por quién la hace, por su objeto, propósito y momento; cómo elegir |
| [03 Planeación](03_Planeacion_de_la_auditoria/teoria.md) | Plan anual y plan de cada auditoría, parte por parte: objetivo, alcance, criterios, riesgos, programa |
| [04 Ejecución, evidencias y hallazgos](04_Ejecucion_evidencias_y_hallazgos/teoria.md) | Técnicas, calidad de la evidencia, muestreo, análisis de datos con SQL, papeles de trabajo, los cinco atributos del hallazgo |
| [05 Riesgos y controles](05_Riesgos_y_controles/teoria.md) | Riesgo inherente y residual, matriz de riesgos, tipos de controles, controles generales y de aplicación, segregación de funciones |
| [06 Informe y seguimiento](06_Informe_y_seguimiento/teoria.md) | Estructura del informe, cómo redactar hallazgos, respuesta de la gerencia, seguimiento con evidencia |
| [07 Ética del auditor](07_Etica_del_auditor/teoria.md) | Principios, amenazas a la independencia, ética en pruebas técnicas, dilemas resueltos |

Cada carpeta tiene lo mismo:

```
03_Planeacion_de_la_auditoria/
├── teoria.md          el capítulo: explicación, casos resueltos, errores comunes y preguntas de repaso
├── ejemplos/          un documento de ejemplo listo para leer
├── ejercicios/        10 ejercicios de dificultad creciente
└── soluciones/        respuestas modelo (en auditoría hay más de una respuesta correcta)
```

## La parte práctica

| Carpeta | Qué tiene |
|---|---|
| [`plantillas/plan_de_auditoria.md`](plantillas/plan_de_auditoria.md) | Plan de auditoría con sus once secciones y la solicitud de información |
| [`plantillas/lista_de_verificacion.md`](plantillas/lista_de_verificacion.md) | Lista de verificación de controles generales de TI: accesos, cambios, respaldos, operaciones y seguridad física |
| [`plantillas/informe_de_hallazgos.md`](plantillas/informe_de_hallazgos.md) | Informe con resumen ejecutivo, hallazgos con sus cinco atributos y plan de acción |
| [`caso_resuelto/`](caso_resuelto/) | La auditoría completa del área de TI de Comercial El Guayabo: plan, lista llena e informe final |

Las plantillas son Markdown: copialas a tu carpeta, llenalas en cualquier editor y, si te piden Word o PDF, convertilas al final. Así podés tener tu trabajo en Git con su historial.

## Cómo estudiar con esto

1. Leé los temas en orden. Cada uno tiene casos resueltos; intentá resolverlos vos antes de leer la solución del texto.
2. Contestá las preguntas de repaso del final de cada tema.
3. Hacé los ejercicios. En auditoría hay muchas respuestas correctas: compará tu razonamiento con la solución, no solo el resultado.
4. Cuando termines el tema 06, leé el caso resuelto completo siguiendo la guía de su README.
5. Para practicar en serio: elegí un área de Comercial El Guayabo que el caso no cubrió (la red, el wifi, el sitio web) y hacé tu propio plan, lista e informe con las plantillas. Inventá los datos de forma coherente.

## Cómo contribuir

Un caso nuevo, un ejercicio, una corrección o un tema que falta (auditoría de bases de datos, de la nube, de protección de datos). Dale:

1. Hacé fork del repo y creá una rama: `git checkout -b tema-04-ejercicio-muestreo`
2. Escribí con tus palabras. Podés citar marcos y normas, pero no copiar su texto si tiene derechos de autor, ni subir material de clases, presentaciones de docentes o informes reales.
3. Todo dato tiene que ser inventado. Nunca subás información de una empresa real donde hiciste práctica, ni siquiera sin el nombre.
4. Abrí un pull request contando qué cambiaste y por qué.

Para dudas sobre el material, usá Discussions de la organización. Para errores, abrí un issue.

## Licencia

[MIT](LICENSE). Podés usar, copiar y adaptar el material, también en tus clases o tutorías, siempre que dejés el aviso de la licencia.
