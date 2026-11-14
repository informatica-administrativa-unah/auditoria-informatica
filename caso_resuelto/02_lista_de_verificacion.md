# Lista de verificación llena: Comercial El Guayabo

Caso de práctica. Es la [plantilla](../plantillas/lista_de_verificacion.md) aplicada a la auditoría del [plan](01_plan_de_auditoria.md). Las referencias PT apuntan a los papeles de trabajo del programa. Las secciones D y E se revisaron solo en lo que tocaba al servidor de los sistemas auditados.

| | |
|---|---|
| Organización | Comercial El Guayabo (ficticia) |
| Sistemas | Ventas, inventario y planilla |
| Período | 1 de enero al 30 de septiembre de 2026 |
| Auditor | Auditora a cargo y auditor de apoyo |
| Fecha | 23 de octubre de 2026 |

## A. Gestión de accesos

| N.° | Pregunta | Resultado | Observaciones |
|---|---|---|---|
| A1 | ¿Existe una política o procedimiento para dar, cambiar y quitar accesos? | Cumple parcialmente | La Política de Seguridad (2022) define reglas de altas, bajas y contraseñas, pero no dice cómo se entera TI de las salidas ni quién revisa permisos. PT A.1 |
| A2 | ¿Cada alta tiene solicitud aprobada antes del alta? | Cumple | 15 de 15 altas de la muestra con solicitud del jefe del área, todas con fecha anterior al alta. PT A.4 |
| A3 | ¿Las cuentas de quienes salen se desactivan el día de la salida? | No cumple | 9 salidas en el período; 3 cuentas seguían activas al 7 de octubre; una registró 4 ingresos después de la salida. Las otras 6 se desactivaron entre 0 y 12 días después. PT A.3 |
| A4 | ¿Cada usuario es nominal? | No cumple | 31 usuarios activos; 2 cuentas genéricas ("caja1" y "caja2") en San Pedro Sula, usadas por las dos personas de la tienda según la observación del 15 de octubre. PT A.6 |
| A5 | ¿Los permisos se revisan dos veces al año? | No cumple | No hay evidencia de ninguna revisión. 4 de 31 usuarios tienen perfil de supervisor o administrador que su puesto no requiere. PT A.5 y A.7 |
| A6 | ¿Las cuentas de administrador son pocas, justificadas y separadas del uso diario? | Cumple parcialmente | 2 administradores (Jefe de Tecnología y técnico), justificados; el Jefe de Tecnología usa la misma cuenta para administrar y para su trabajo diario. PT A.5 |
| A7 | ¿Las contraseñas cumplen la política y hay doble factor en accesos remotos y de administrador? | Cumple parcialmente | Largo mínimo de 8 configurado, como pide la política. No hay doble factor en ningún acceso; la política no lo exige. Se anota como oportunidad de mejora. PT A.2 |
| A8 | ¿Se bloquea la cuenta tras intentos fallidos? | Cumple | Bloqueo a los 5 intentos, probado con el usuario de consulta. PT A.2 |
| A9 | ¿Se registran y revisan las acciones de los administradores? | Cumple parcialmente | El sistema registra ingresos y cambios de usuarios; nadie revisa los registros. Se trata con C4. PT A.5 |

## B. Gestión de cambios

| N.° | Pregunta | Resultado | Observaciones |
|---|---|---|---|
| B1 | ¿Existe un procedimiento de cambios? | No cumple | No hay procedimiento escrito; en la práctica se usa un correo de aprobación del jefe de ventas. PT C.1 |
| B2 | ¿Cada cambio tiene aprobación previa? | Cumple parcialmente | 8 de 10 cambios de la muestra con aprobación previa; 2 aprobados entre 1 y 3 días después del pase. PT C.2 |
| B3 | ¿Los cambios se prueban en un ambiente separado? | No cumple | No hay ambiente de pruebas; las pruebas se hacen en producción después del pase. PT C.1 |
| B4 | ¿Separación entre quien programa y quien pasa a producción, o control compensatorio? | No cumple | El Jefe de Tecnología hace las dos cosas; nadie revisa el registro de cambios. PT C.4 |
| B5 | ¿Los cambios de emergencia se documentan y aprueban después? | Cumple | 3 de 3 documentados y aprobados en menos de 48 horas. PT C.3 |
| B6 | ¿Hay registro de cambios y se compara con lo aprobado? | Cumple parcialmente | Existe registro (34 cambios); no se compara con las aprobaciones. PT C.4 |

## C. Respaldos y recuperación

| N.° | Pregunta | Resultado | Observaciones |
|---|---|---|---|
| C1 | ¿Existe un procedimiento de respaldos? | No cumple | No hay procedimiento ni responsable de revisar resultados. PT B.1 |
| C2 | ¿Todos los sistemas críticos están incluidos? | No cumple | La base de ventas de La Ceiba, creada en agosto, no está en la tarea de respaldo. PT B.3 |
| C3 | ¿Los respaldos se completan y los errores se atienden? | Cumple parcialmente | 85 de 92 días completos; 7 fallas sin acción registrada. PT B.2 |
| C4 | ¿Hay copia fuera del sitio o aislada? | No cumple | La única copia está en un disco externo conectado al servidor, en la misma sala. PT B.4 |
| C5 | ¿Se prueba la restauración? | No cumple | Nunca se había probado. En la prueba presenciada el 20 de octubre la restauración tardó 5 horas y faltaron los datos de La Ceiba. PT B.5 |
| C6 | ¿Hay plan de recuperación con tiempos objetivo? | No cumple | No existe. La Gerencia General indicó en entrevista que no puede estar más de un día sin facturar. PT B.1 |

## D. Operaciones y seguridad técnica (servidor de los sistemas auditados)

| N.° | Pregunta | Resultado | Observaciones |
|---|---|---|---|
| D2 | ¿Las actualizaciones de seguridad se aplican en plazo? | Cumple | Servidor con actualizaciones al día al 12 de octubre. PT B.1 |
| D3 | ¿Protección antivirus actualizada? | Cumple | Al día en el servidor. PT B.1 |
| D5 | ¿Los incidentes se registran y analizan? | Cumple parcialmente | Los dos incidentes del año se atendieron, pero no hay registro ni análisis de causa. PT B.1 |

## E. Seguridad física (sala de servidores)

| N.° | Pregunta | Resultado | Observaciones |
|---|---|---|---|
| E1 | ¿Acceso restringido y registrado? | Cumple parcialmente | Puerta con llave, pero la llave también la tiene bodega. No hay registro de entradas. PT B.4 |
| E2 | ¿UPS y control de temperatura? | Cumple | UPS con 20 minutos de autonomía y aire acondicionado. PT B.4 |
| E3 | ¿Extintor y sala despejada? | Cumple | Extintor vigente; sala despejada. PT B.4 |

## Resumen

| Sección | Cumple | Parcial | No cumple | No aplica |
|---|---:|---:|---:|---:|
| A. Accesos | 2 | 4 | 3 | 0 |
| B. Cambios | 1 | 2 | 3 | 0 |
| C. Respaldos | 0 | 1 | 5 | 0 |
| D. Operaciones (parcial) | 2 | 1 | 0 | 0 |
| E. Física | 2 | 1 | 0 | 0 |

Lo que va al informe: A3 (hallazgo 1); C1 a C6 (hallazgo 2); A4, A5 y A6 (hallazgo 3); B1 a B4 y B6 (hallazgo 4); A1 y la falta de procedimientos en general (hallazgo 5). A7, A9, D5 y E1 se comunican como oportunidades de mejora en un anexo, por su bajo riesgo.
