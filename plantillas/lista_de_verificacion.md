# Lista de verificación de controles generales de TI

Plantilla para copiar y adaptar. Cada pregunta se responde con evidencia, no con lo que alguien dice. La columna "Resultado" lleva una de estas marcas:

| Marca | Significado |
|---|---|
| Cumple | Se vio evidencia de que el control existe y funcionó en el período |
| Cumple parcialmente | Existe pero con excepciones; explicar cuántas y cuáles |
| No cumple | No existe o no funcionó |
| No aplica | Explicar por qué |

La lista es una guía: no reemplaza el programa de trabajo ni el juicio del auditor. Las preguntas se basan en ideas de NIST SP 800 53 y CIS Controls, redactadas con nuestras palabras. Un ejemplo lleno está en [`caso_resuelto/02_lista_de_verificacion.md`](../caso_resuelto/02_lista_de_verificacion.md).

| | |
|---|---|
| Organización | [Nombre] |
| Sistema o área | [Nombre] |
| Período | [Desde, hasta] |
| Auditor | [Nombre] |
| Fecha | [Fecha] |

## A. Gestión de accesos

| N.° | Pregunta | Evidencia que se pide | Resultado | Observaciones y referencia al papel de trabajo |
|---|---|---|---|---|
| A1 | ¿Existe una política o procedimiento escrito para dar, cambiar y quitar accesos? | Documento aprobado | | |
| A2 | ¿Cada alta tiene una solicitud aprobada por el jefe del área antes de la fecha del alta? | Muestra de altas con sus solicitudes | | |
| A3 | ¿Las cuentas de quienes salen se desactivan a más tardar el día de la salida? | Cruce de salidas de RR. HH. contra usuarios | | |
| A4 | ¿Cada usuario es nominal (una persona, una cuenta), sin cuentas compartidas? | Lista completa de usuarios | | |
| A5 | ¿Los permisos se revisan al menos dos veces al año por los jefes de cada área? | Revisiones firmadas con fecha | | |
| A6 | ¿Las cuentas con privilegios de administrador son pocas, justificadas y distintas de las cuentas de uso diario? | Lista de administradores y su justificación | | |
| A7 | ¿Las contraseñas cumplen la política (largo, no comunes) y se pide doble factor en accesos remotos y de administrador? | Configuración del sistema; prueba | | |
| A8 | ¿Se bloquea la cuenta después de varios intentos fallidos? | Configuración; prueba | | |
| A9 | ¿Se registran los ingresos y las acciones de los administradores, y alguien revisa esos registros? | Registros y evidencia de revisión | | |

## B. Gestión de cambios

| N.° | Pregunta | Evidencia que se pide | Resultado | Observaciones |
|---|---|---|---|---|
| B1 | ¿Existe un procedimiento de cambios a programas, bases de datos y configuraciones? | Documento | | |
| B2 | ¿Cada cambio tiene solicitud y aprobación del dueño del sistema antes de pasar a producción? | Muestra de cambios | | |
| B3 | ¿Los cambios se prueban en un ambiente separado de producción y la prueba queda documentada? | Evidencia de pruebas | | |
| B4 | ¿Quien programa el cambio es distinto de quien lo pasa a producción, o existe un control compensatorio? | Permisos; registros; revisión | | |
| B5 | ¿Los cambios de emergencia se documentan y aprueban después en un plazo definido? | Lista de cambios de emergencia | | |
| B6 | ¿Hay un registro de todos los cambios hechos a producción y alguien lo compara con los cambios aprobados? | Registro y comparación | | |

## C. Respaldos y recuperación

| N.° | Pregunta | Evidencia que se pide | Resultado | Observaciones |
|---|---|---|---|---|
| C1 | ¿Existe un procedimiento de respaldos con responsable, frecuencia y lo que se respalda? | Documento | | |
| C2 | ¿Todos los sistemas críticos están incluidos en el respaldo? | Configuración contra inventario de sistemas | | |
| C3 | ¿Los respaldos se completan sin errores y los errores se atienden? | Registros del período | | |
| C4 | ¿Hay al menos una copia fuera del sitio o aislada de la red? | Inspección | | |
| C5 | ¿Se prueba la restauración al menos dos veces al año y se documenta el resultado? | Actas de pruebas; prueba presenciada | | |
| C6 | ¿Existe un plan de recuperación con tiempos objetivo acordados con el negocio? | Plan; tiempos | | |

## D. Operaciones y seguridad técnica

| N.° | Pregunta | Evidencia que se pide | Resultado | Observaciones |
|---|---|---|---|---|
| D1 | ¿Existe un inventario actualizado de equipos y programas? | Inventario | | |
| D2 | ¿Las actualizaciones de seguridad se aplican en un plazo definido? | Reporte de actualizaciones; muestra de equipos | | |
| D3 | ¿Todos los equipos tienen antivirus o protección equivalente actualizada? | Consola de antivirus | | |
| D4 | ¿Los procesos programados (cierres, interfaces) se vigilan y sus fallas se atienden? | Registros | | |
| D5 | ¿Los incidentes de TI se registran, se atienden y se analizan? | Registro de incidentes | | |

## E. Seguridad física y del entorno

| N.° | Pregunta | Evidencia que se pide | Resultado | Observaciones |
|---|---|---|---|---|
| E1 | ¿La sala de servidores tiene acceso restringido y registrado? | Inspección; registro de entradas | | |
| E2 | ¿Hay protección eléctrica (UPS) y control de temperatura? | Inspección | | |
| E3 | ¿Hay extintor adecuado y la sala está libre de materiales que no corresponden? | Inspección | | |

## Resumen

| Sección | Cumple | Parcial | No cumple | No aplica |
|---|---:|---:|---:|---:|
| A. Accesos | | | | |
| B. Cambios | | | | |
| C. Respaldos | | | | |
| D. Operaciones | | | | |
| E. Física | | | | |
