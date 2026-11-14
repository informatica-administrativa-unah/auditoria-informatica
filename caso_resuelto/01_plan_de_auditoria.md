# Plan de auditoría: controles generales de TI de Comercial El Guayabo

Caso de práctica. La empresa, las personas y los datos son inventados.

| | |
|---|---|
| Organización | Comercial El Guayabo, S. de R. L. (ficticia) |
| Área o sistema auditado | Tecnología de la información: sistemas de ventas, inventario y planilla |
| Tipo de auditoría | Externa, de controles generales de TI, de aseguramiento |
| Preparado por | Auditora a cargo |
| Aprobado por | Socia de la firma de auditoría |
| Fecha | 2 de octubre de 2026 |
| Clasificación | Confidencial |

## 1. Conocimiento de la entidad y del área

Comercial El Guayabo vende equipo de cómputo, papelería y mobiliario de oficina en Tegucigalpa, San Pedro Sula y La Ceiba. Tiene 16 empleados en planilla administrativa y de ventas, unos 20 clientes empresariales y venta al detalle en las tres tiendas.

TI la forman dos personas: el Jefe de Tecnología, que reporta a la Gerencia General, y un técnico de soporte. El Jefe de Tecnología programa los cambios al sistema de ventas, administra el servidor y la base de datos, y da y quita los accesos.

Sistemas críticos:

| Sistema | Proceso | Dónde corre | Administra |
|---|---|---|---|
| Ventas y facturación | Ventas en las tres tiendas, cierres de caja | Aplicación propia sobre una base SQL en el servidor de Tegucigalpa | Jefe de Tecnología |
| Inventario | Existencias, traslados y ajustes | Misma base que ventas, módulo aparte | Jefe de Tecnología |
| Planilla | Cálculo y pago mensual, IHSS, RAP, ISR | Paquete comprado, en el mismo servidor | Jefe de Tecnología, con RR. HH. como usuario |

Las sucursales se conectan por enlaces WAN a Tegucigalpa, donde están el servidor y la salida a internet.

Incidentes relevantes del año: en mayo se perdió un día de ventas de La Ceiba por falla del disco del equipo local; en julio se supo que un exempleado de bodega siguió entrando al sistema de inventario dos meses después de su salida.

No hay auditorías de TI anteriores. El auditor de estados financieros pidió una evaluación de controles generales de TI antes del cierre del año para decidir cuánto puede apoyarse en los reportes del sistema.

## 2. Objetivos

Objetivo general: evaluar si los controles generales de TI sobre los sistemas de ventas, inventario y planilla están diseñados y funcionaron durante el período de forma que protejan la integridad y la disponibilidad de la información.

Objetivos específicos:

1. Evaluar si los accesos a los sistemas se otorgan, revisan y retiran con autorización y a tiempo.
2. Determinar si los respaldos se realizan según lo definido y permiten restaurar la información en el tiempo que necesita el negocio.
3. Evaluar si los cambios a los programas y a la base de datos se aprueban, prueban y registran antes de pasar a producción.

## 3. Alcance

1. Incluye: los sistemas de ventas, inventario y planilla, su base de datos y el servidor que los aloja; los procesos de altas, bajas y revisión de usuarios; respaldos; cambios a programas y base de datos.
2. Ubicaciones: oficina de TI y sala de servidores de Tegucigalpa; visita a la tienda de San Pedro Sula para revisar el uso de usuarios en cajas.
3. Período revisado: del 1 de enero al 30 de septiembre de 2026.
4. No incluye: la red y el wifi (se propone auditarlos el próximo año), el sitio web, el correo, ni el proyecto del sistema de inventario en la nube (se atenderá como asesoría aparte). Tampoco se audita el cálculo de planilla (control de aplicación).

## 4. Criterios

La empresa tiene una Política de Seguridad de la Información aprobada en 2022, de seis páginas, que cubre accesos y contraseñas. No tiene procedimientos escritos de respaldos ni de cambios. Para esos temas, el 30 de septiembre se acordaron con la Gerencia General como criterio los marcos públicos indicados.

| Objetivo | Criterio | Fuente |
|---|---|---|
| 1 | Todo acceso se otorga con solicitud aprobada por el jefe del área antes del alta | Política de Seguridad, sección 4.1 |
| 1 | Las cuentas de quienes salen se desactivan el día de la salida | Política de Seguridad, sección 4.3 |
| 1 | Una cuenta por persona; no se comparten cuentas | Política de Seguridad, sección 4.2 |
| 1 | Los permisos se revisan al menos dos veces al año | CIS Control 6; NIST SP 800 53, AC 2 |
| 2 | Respaldo automático diario de los datos críticos, con revisión de resultados | CIS Control 11 |
| 2 | Al menos una copia aislada o fuera del sitio | CIS Control 11 |
| 2 | Prueba de restauración al menos dos veces al año | CIS Control 11; NIST SP 800 34 |
| 3 | Aprobación del dueño del sistema y pruebas antes del pase a producción; registro de cambios | NIST SP 800 53, CM 3 |
| 3 | Si quien programa también pasa a producción, revisión independiente del registro de cambios | NIST SP 800 53, AC 5 (separación de funciones), como control compensatorio |

## 5. Evaluación preliminar de riesgos

| Riesgo | Impacto | Probabilidad | Nivel | Control esperado | Enfoque |
|---|---|---|---|---|---|
| Que una persona que salió de la empresa use su cuenta activa para modificar el inventario | Alto | Alta (ya ocurrió) | Alto | Baja el día de la salida | 100 % de las salidas del período |
| Que un usuario con permisos mayores a su puesto haga operaciones no autorizadas | Alto | Media | Alto | Revisión semestral de permisos | Lista completa de usuarios y perfiles |
| Que cuentas compartidas impidan saber quién hizo una venta o anulación | Medio | Media | Medio | Cuentas nominales | Lista completa; visita a San Pedro Sula |
| Que una falla, un ransomware o un incendio destruya los datos y no se puedan recuperar | Alto | Media | Alto | Respaldo diario, copia fuera del sitio, pruebas | Registros de 92 días; prueba presenciada |
| Que un cambio no aprobado o no probado altere cálculos de ventas o inventario | Alto | Media | Alto | Aprobación y pruebas antes del pase | Muestra de 10 cambios; todos los de emergencia |
| Que el Jefe de Tecnología introduzca cambios sin que nadie lo detecte | Alto | Baja | Medio | Revisión independiente del registro | Entrevista e inspección |

## 6. Enfoque y técnicas

1. Accesos: diseño por entrevista y recorrido de un alta y una baja; eficacia con muestra de 15 altas (de 22 del período, al azar) y cruce del 100 % de las salidas.
2. Respaldos: diseño por entrevista e inspección de la configuración; eficacia con los registros del 1 de julio al 30 de septiembre (los anteriores no se conservan) y una prueba de restauración presenciada.
3. Cambios: diseño por entrevista y recorrido; eficacia con muestra de 10 cambios al azar de 34 registrados, y los 3 de emergencia.
4. Toda lista del sistema se extrae en presencia del equipo de auditoría con un usuario de consulta creado para la auditoría, y se cuadra contra el conteo de la pantalla de administración.

## 7. Programa de trabajo

| Ref. | Procedimiento | Técnica | Responsable | PT |
|---|---|---|---|---|
| A.1 | Obtener de RR. HH. la lista de altas y salidas del 1 de enero al 30 de septiembre con fechas | Revisión documental | Auditor de apoyo | A.1 |
| A.2 | Extraer en presencia del equipo la lista de usuarios de ventas, inventario y planilla, con perfil, estado y último ingreso | Inspección | Auditor de apoyo | A.2 |
| A.3 | Cruzar A.1 con A.2: cuentas activas de personas que salieron e ingresos posteriores a la salida | Análisis de datos | Auditor de apoyo | A.3 |
| A.4 | Para 15 altas al azar, verificar solicitud aprobada por el jefe del área con fecha anterior al alta | Inspección | Auditor de apoyo | A.4 |
| A.5 | Comparar el perfil de cada usuario con su puesto según RR. HH.; identificar perfiles de administrador y supervisor no justificados | Inspección | Auditora a cargo | A.5 |
| A.6 | Identificar cuentas no nominales; en San Pedro Sula observar el uso de usuarios en caja | Inspección y observación | Auditora a cargo | A.6 |
| A.7 | Pedir evidencia de revisiones de permisos del período | Revisión documental | Auditor de apoyo | A.7 |
| B.1 | Entrevistar al Jefe de Tecnología sobre los respaldos e inspeccionar la configuración de la tarea | Entrevista e inspección | Auditora a cargo | B.1 |
| B.2 | Revisar los registros de respaldo del 1 de julio al 30 de septiembre: días completos, fallas y acción tomada | Inspección | Auditor de apoyo | B.2 |
| B.3 | Comparar las bases incluidas en el respaldo con las bases existentes en el servidor | Inspección | Auditora a cargo | B.3 |
| B.4 | Inspeccionar dónde se guardan las copias | Observación | Auditora a cargo | B.4 |
| B.5 | Presenciar la restauración de la base de ventas del 15 de septiembre en un equipo de prueba; medir tiempo y completitud | Reejecución | Auditora a cargo | B.5 |
| C.1 | Entrevistar al Jefe de Tecnología sobre el proceso de cambios; recorrido de un cambio | Entrevista y recorrido | Auditora a cargo | C.1 |
| C.2 | Para 10 cambios al azar del registro, verificar solicitud, aprobación previa del jefe de ventas, evidencia de prueba y fecha de pase | Inspección | Auditor de apoyo | C.2 |
| C.3 | Para los 3 cambios de emergencia, verificar documentación y aprobación posterior | Inspección | Auditor de apoyo | C.3 |
| C.4 | Verificar si alguien distinto del Jefe de Tecnología revisa el registro de cambios | Entrevista e inspección | Auditora a cargo | C.4 |

## 8. Equipo, independencia y recursos

| Rol | Declaración de independencia |
|---|---|
| Auditora a cargo | Firmada el 2 de octubre. Sin relación previa con la empresa |
| Auditor de apoyo | Firmada el 2 de octubre. Sin relación previa con la empresa |

Se necesita de la empresa: un contacto (Jefe de Tecnología), un usuario de consulta en los tres sistemas para la duración de la auditoría, un equipo de prueba para la restauración, y una hora con RR. HH. y con el jefe de ventas.

## 9. Cronograma

| Semana | Actividades | Hito |
|---|---|---|
| Del 5 al 9 de octubre | Reunión de apertura, solicitud de información, entrevistas, extracción de listas | Información recibida |
| Del 12 al 23 de octubre | Ejecución de A, B y C; visita a San Pedro Sula el 15 | Papeles de trabajo completos |
| Del 26 al 28 de octubre | Validación de hallazgos y borrador | Borrador entregado |
| Del 29 al 30 de octubre | Respuesta de la gerencia, reunión de cierre, informe final | Informe final |

## 10. Comunicación

1. Destinatarios: Gerencia General; copia al Jefe de Tecnología y a la firma que audita los estados financieros (autorizado por la Gerencia General).
2. Reunión de apertura: 5 de octubre.
3. Borrador: 28 de octubre.
4. Reunión de cierre y respuesta: 29 de octubre.
5. Informe final: 30 de octubre.

## 11. Limitaciones y supuestos

1. El software de respaldos solo conserva registros de los últimos 90 días; la eficacia de los respaldos se evalúa de julio a septiembre.
2. El trabajo se basa en muestras para altas y cambios; las salidas se revisan en su totalidad.

## Anexo. Solicitud de información

| N.° | Documento o dato | Entrega | Fecha límite |
|---:|---|---|---|
| 1 | Política de Seguridad de la Información vigente | Jefe de Tecnología | 7 de octubre |
| 2 | Inventario de sistemas y bases de datos del servidor | Jefe de Tecnología | 7 de octubre |
| 3 | Lista de altas y salidas de personal del período, con fechas | Encargado de RR. HH. | 7 de octubre |
| 4 | Solicitudes de acceso del período | Jefe de Tecnología | 9 de octubre |
| 5 | Usuario de consulta en los tres sistemas | Jefe de Tecnología | 6 de octubre |
| 6 | Registros del software de respaldos disponibles | Jefe de Tecnología | 9 de octubre |
| 7 | Registro de cambios del período y sus aprobaciones | Jefe de Tecnología | 9 de octubre |
| 8 | Evidencia de revisiones de permisos y de pruebas de restauración, si existen | Jefe de Tecnología | 9 de octubre |
