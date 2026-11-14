# 04. Ejecución: técnicas, evidencias, papeles de trabajo y hallazgos

En la ejecución se hace lo que dice el programa de trabajo. Parece la parte fácil, pero aquí se decide la calidad de todo: una conclusión vale lo que vale la evidencia que la respalda. Este capítulo cubre cómo se obtiene evidencia, qué la hace buena, cómo se documenta y cómo se convierte una observación en un hallazgo bien construido.

## Técnicas para obtener evidencia

| Técnica | Qué es | Ejemplo en Comercial El Guayabo | Fuerza de la evidencia |
|---|---|---|---|
| Entrevista (indagación) | Preguntar a las personas cómo se hace algo | El jefe de TI explica cómo se dan de baja los usuarios | Baja por sí sola: dice lo que la persona cree o quiere decir |
| Revisión documental | Leer políticas, procedimientos, contratos, actas | Leer la política de seguridad y el contrato del enlace | Media: dice lo que debería pasar, no lo que pasa |
| Observación | Ver a alguien hacer el proceso | Ver al técnico cambiar un respaldo de disco | Media: vale para ese momento; la gente trabaja mejor cuando la miran |
| Inspección | Examinar registros, configuraciones, pantallas o equipos | Revisar la lista de usuarios activos y los registros de respaldo | Alta si el auditor controla cómo se obtuvo |
| Reejecución | El auditor repite el control o el cálculo | Recalcular el IHSS de una muestra de planillas; intentar entrar con un usuario dado de baja | Muy alta |
| Prueba de recorrido | Seguir una transacción de punta a punta | Seguir una solicitud de acceso desde que el jefe la pide hasta que el usuario entra | Alta para entender el proceso y confirmar el diseño |
| Confirmación | Pedirle a un tercero que confirme algo | Pedirle al proveedor de nube que confirme qué respaldos tiene | Alta: viene de afuera |
| Análisis de datos | Revisar con consultas o programas el total de las transacciones | Buscar ventas con precio menor al costo en toda la base | Muy alta y cubre el 100 % |

La regla práctica: la entrevista orienta, pero nunca sostiene un hallazgo sola. Si el jefe de TI dice "los respaldos se prueban cada mes", se pide la evidencia de las pruebas; si no existe, eso también es evidencia.

## Qué hace buena a una evidencia

La evidencia tiene que ser:

1. Suficiente: hay bastante para sostener la conclusión. Un caso no prueba que un control falla siempre; una muestra bien elegida sí permite concluir.
2. Relevante: tiene que ver con el objetivo y el criterio. Revisar las contraseñas del wifi no dice nada sobre los accesos al sistema de ventas.
3. Confiable: se puede creer. Es más confiable cuando:
   1. Viene de una fuente independiente del auditado.
   2. La obtuvo el auditor directamente.
   3. Es un documento o un registro y no una declaración verbal.
   4. Es original y no una copia o un resumen.
   5. Se produjo en un ambiente con buenos controles.

### Integridad de la información que entrega el auditado

Cuando la evidencia es un reporte del sistema, el auditor se tiene que preguntar si el reporte está completo y es exacto. Tres prácticas:

1. Extraerlo uno mismo con acceso de solo lectura, o que lo extraigan en su presencia.
2. Anotar cómo se obtuvo: fecha, hora, quién, desde qué pantalla o con qué consulta.
3. Cuadrarlo con otra fuente: el total de usuarios del reporte contra el que muestra la pantalla del sistema, el total de ventas contra la contabilidad.

## Muestreo

Muchas veces no se puede revisar todo. Se toma una muestra, y la forma de elegirla importa tanto como el tamaño.

1. Aleatorio: cada elemento tiene la misma probabilidad. Es el que permite sacar conclusiones sobre el total. Una forma simple es numerar los elementos y usar números aleatorios de una hoja de cálculo.
2. Sistemático: uno cada cierto número, con un punto de partida al azar.
3. Por juicio: el auditor elige los casos de más riesgo (los montos más altos, los cambios de emergencia). Sirve para encontrar problemas, pero no para concluir sobre el total.

Para controles que se ejecutan muchas veces, una guía común en la práctica es más o menos: control anual, 1 caso; trimestral, 2; mensual, 2 a 5; semanal, 5 a 15; diario, 20 a 40; muchas veces al día, 25 a 60. Son referencias de trabajo, no una ley: la firma o el área de auditoría define su propia tabla y la justifica.

Si en la muestra aparece una falla, no se "completa" con otro caso para que dé bien. Se analiza: ¿es un caso aislado o un síntoma? A veces se amplía la muestra para saberlo.

## Análisis de datos con SQL

El análisis de datos permite revisar el 100 % de las transacciones. Con la base de práctica del curso [`sql-de-cero-a-avanzado`](https://github.com/informatica-administrativa-unah/sql-de-cero-a-avanzado) podés hacer las mismas pruebas que haría un auditor. Las consultas están en [`ejemplos/01_pruebas_con_sql.sql`](ejemplos/01_pruebas_con_sql.sql) y se corren con `python datos/correr.py` del repo de SQL.

### Caso resuelto 1: seis pruebas sobre ventas y planilla

| Prueba | Qué busca | Resultado sobre la base del curso |
|---|---|---|
| Ventas sin líneas de detalle | Ventas registradas sin productos (incompletas o manipuladas) | 0 |
| Líneas con precio menor al costo | Ventas con pérdida, posible error o favor | 0 |
| Descuento mayor al 5 % de la línea | Descuentos fuera de política | El máximo es 5 %: 0 excepciones |
| Ventas registradas en otra sucursal que la del vendedor | Usuarios usados desde donde no deberían | 0 |
| Ventas en domingo | Ventas fuera del horario de la tienda | 16 ventas: 8 en Tegucigalpa, 4 en San Pedro Sula, 4 en La Ceiba |
| Mismo cliente, misma fecha, dos ventas | Posibles duplicados | 2 casos: ventas 44 y 45, ventas 48 y 49 |

Lo importante de este caso es lo que se hace con las excepciones. Una excepción de un análisis no es un hallazgo todavía: es una pregunta.

1. Ventas en domingo. Si la política dice que las tiendas abren de lunes a sábado, 16 ventas en domingo son raras. Antes de escribir nada se pregunta: ¿abren algunos domingos?, ¿hay ventas por teléfono que se registran ese día? Si la empresa abre los domingos en temporada, no hay hallazgo. Si no abre, el hallazgo podría ser sobre quién registra ventas y desde dónde.
2. Posibles duplicados. Las ventas 44 y 45 son del mismo cliente, el mismo día, en La Ceiba, pero con distinto método de pago y distinto monto (una por transferencia y otra en efectivo): lo más probable es una compra pagada en dos partes. Las 48 y 49 las registraron dos vendedores distintos, a crédito, por montos distintos. Se revisan las facturas y se confirma con la sucursal. Si las dos son legítimas, se documenta y se cierra.

Un auditor que escribe "se encontraron 2 ventas duplicadas" sin validar, se equivoca y pierde credibilidad.

## Papeles de trabajo

Los papeles de trabajo son la documentación de todo lo que hizo el auditor: qué revisó, cómo, qué encontró y qué concluyó. Sirven para que otro auditor (el supervisor, el de la próxima auditoría, un revisor de calidad) pueda entender y repetir el trabajo sin preguntarle nada a quien lo hizo.

Cada papel de trabajo tiene:

| Parte | Ejemplo |
|---|---|
| Referencia | PT A.3 |
| Título | Cruce de bajas de personal contra usuarios activos |
| Objetivo | Identificar cuentas activas de personas que salieron de la empresa |
| Fuente de la información y cómo se obtuvo | Lista de salidas de RR. HH. (correo del 6 de octubre, PT A.1); lista de usuarios extraída por el auditor el 7 de octubre a las 10:15 con el usuario de consulta (PT A.2) |
| Procedimiento | Cruce por número de empleado; para cada coincidencia, revisión del último ingreso |
| Resultado | 9 salidas en el período; 3 cuentas siguen activas; 1 con ingresos después de la salida |
| Conclusión | El control de bajas no funcionó en 3 de 9 casos (ver hallazgo 1) |
| Preparado por y fecha | Auditor 2, 8 de octubre |
| Revisado por y fecha | Auditora a cargo, 9 de octubre |

Se guardan protegidos: contienen información sensible (usuarios, configuraciones, datos de personas). Y se guardan el tiempo que defina la política de la organización.

## El hallazgo y sus atributos

Un hallazgo es una diferencia entre lo que es y lo que debería ser, con evidencia y con importancia suficiente para comunicarlo. Se construye con cinco atributos:

| Atributo | Pregunta que responde | En el caso de los accesos |
|---|---|---|
| Condición | ¿Qué encontramos? | 3 de las 9 personas que salieron entre enero y septiembre seguían con usuario activo en el sistema de inventario al 7 de octubre. Uno de esos usuarios registró 4 ingresos después de la salida de su titular |
| Criterio | ¿Qué debería ser? | La política de seguridad (sección 4.3) exige desactivar las cuentas el día de la salida |
| Causa | ¿Por qué pasó? | Recursos Humanos no tiene un procedimiento para avisar a TI de las salidas; TI se entera por casualidad |
| Efecto | ¿Qué consecuencia tiene o podría tener? | Personas que ya no trabajan en la empresa pueden ver y modificar el inventario. En un caso hubo ingresos reales, que aún se están analizando |
| Recomendación | ¿Qué hay que hacer? | Establecer un aviso formal de RR. HH. a TI en cada salida, con baja el mismo día, y una revisión mensual cruzada entre la lista de personal y la lista de usuarios |

### Cómo escribir cada atributo

1. Condición: hechos y números, sin adjetivos. "3 de 9" y no "varias". Con fechas y fuente.
2. Criterio: citar la fuente exacta. Si es un marco externo, que haya sido acordado en la planeación.
3. Causa: la raíz, no el síntoma. "El técnico se olvidó" es síntoma; "no existe un aviso formal" es causa. Si arreglás la causa, el problema no vuelve. Preguntar "¿por qué?" varias veces ayuda.
4. Efecto: realista y concreto. Mejor si se puede medir (lempiras, horas, registros afectados). No exagerar: "la empresa puede quebrar" quita credibilidad.
5. Recomendación: que ataque la causa, que sea factible para esa empresa, y que diga qué, no cómo hasta el último detalle (el cómo lo decide la gerencia).

### Calificar los hallazgos

No todos pesan igual. Una escala simple:

| Nivel | Cuándo |
|---|---|
| Alto | Expone a pérdidas importantes, fraude o incumplimiento legal; requiere acción inmediata |
| Medio | Debilita un control relevante; requiere acción en un plazo corto |
| Bajo | Mejora deseable; el riesgo es limitado |

El hallazgo de los accesos es alto: el control falló en un tercio de los casos y hubo un ingreso real.

### Validar antes de escribir

Antes del informe, cada hallazgo se conversa con el responsable del área. No es negociar el hallazgo; es confirmar que los hechos son correctos y que no falta información. Si el responsable muestra evidencia nueva válida, el hallazgo se ajusta. Si no está de acuerdo con la conclusión, su posición va en el informe como respuesta de la gerencia (tema 06).

## Caso resuelto 2: de una observación a un hallazgo de respaldos

Observación inicial: en la entrevista, el técnico dice que "los respaldos se hacen todas las noches y se guardan en un disco externo".

1. Inspección: los registros del software de respaldos de julio a septiembre muestran 92 días; 85 con respaldo terminado, 7 con error. Ninguno de los 7 tiene anotada una acción.
2. Observación: el disco externo está conectado permanentemente al servidor, en el mismo cuarto.
3. Revisión documental: no hay procedimiento escrito ni registro de pruebas de restauración.
4. Reejecución: con el técnico, se intenta restaurar la base de ventas del 15 de septiembre en un equipo de prueba. Tarda 5 horas y la base queda sin los últimos 3 días de detalle de ventas de La Ceiba, porque esa base no estaba incluida en la tarea de respaldo desde que se creó en agosto.

Hallazgo:

1. Condición: entre julio y septiembre, 7 de 92 respaldos nocturnos fallaron sin que se registrara ninguna acción; la copia se guarda en un disco conectado al mismo servidor, en el mismo cuarto; nunca se ha probado una restauración; en la prueba hecha durante la auditoría, la base de ventas de La Ceiba no estaba incluida en el respaldo.
2. Criterio: el procedimiento acordado como criterio (CIS Control 11) pide respaldos automáticos de los datos críticos, una copia aislada o fuera del sitio y pruebas de recuperación periódicas.
3. Causa: no existe un procedimiento de respaldos ni un responsable de revisar los resultados; los cambios en las bases no se reflejan en la configuración del respaldo.
4. Efecto: ante una falla del servidor, un robo, un incendio o un ransomware, se perderían también los respaldos; y aun sin eso, una parte de las ventas de La Ceiba no se puede recuperar.
5. Recomendación: definir un procedimiento con responsable, revisión diaria de resultados, copia fuera del sitio y desconectada, inclusión obligatoria de cada base nueva y una prueba de restauración por trimestre.

Nivel: alto.

## Errores comunes

1. Sostener un hallazgo solo con una entrevista.
2. Usar reportes del auditado sin saber cómo se obtuvieron.
3. Escribir excepciones del análisis de datos como hallazgos sin validarlas.
4. Confundir causa con síntoma.
5. Exagerar el efecto o poner recomendaciones imposibles para el tamaño de la empresa.
6. Papeles de trabajo que solo entiende quien los hizo.
7. Cambiar la muestra cuando sale un caso malo.
8. Dejar información sensible de los papeles de trabajo en una carpeta compartida sin protección.

## Preguntas de repaso

1. Ordená de menor a mayor fuerza de evidencia: entrevista, reejecución, revisión documental, inspección de un registro extraído por el auditor.
2. ¿Qué significan suficiente, relevante y confiable? Dá un ejemplo de evidencia que falle en cada una.
3. ¿Qué tres prácticas aseguran la integridad de un reporte que entrega el auditado?
4. ¿Cuándo usás un muestreo aleatorio y cuándo uno por juicio?
5. ¿Por qué una excepción de un análisis de datos no es todavía un hallazgo?
6. ¿Qué tiene que tener un papel de trabajo para que otro lo pueda repetir?
7. Explicá los cinco atributos de un hallazgo con un ejemplo propio.
8. ¿Qué diferencia hay entre causa y síntoma? ¿Por qué importa en la recomendación?

## Fuentes

1. [NIST SP 800 53A rev. 5](https://csrc.nist.gov/pubs/sp/800/53/a/r5/final) (en): define los métodos de evaluación examinar, entrevistar y probar, y cómo elegir profundidad y cobertura
2. [Normas del IIA](https://www.theiia.org/en/standards/) (en), sobre evidencia, documentación y comunicación de resultados
3. [CIS Controls v8.1](https://www.cisecurity.org/controls/v8-1) (en), control 11 de recuperación de datos
4. [Curso SQL de cero a avanzado](https://github.com/informatica-administrativa-unah/sql-de-cero-a-avanzado), de esta misma organización, para practicar el análisis de datos
