# Tema 02. Soluciones

## Ejercicio 1

1. Interna, de seguridad (gestión de accesos) o de controles generales.
2. Externa, de aplicación.
3. De terceros, de cumplimiento (contrato o estándar de la industria de tarjetas).
4. Forense, especial.

## Ejercicio 2

| Tipo | Pregunta |
|---|---|
| Seguridad | ¿Las laptops de gerencia tienen el disco cifrado? |
| Controles generales | ¿Cada alta de usuario tiene una solicitud aprobada por el jefe del área? |
| Aplicación | ¿El sistema de ventas impide vender con existencia cero? |
| Base de datos | ¿Quién tiene permisos para modificar directamente la tabla de ventas? |
| Redes | ¿El wifi de clientes está separado de la red de cajas? |
| Continuidad | ¿Cuánto tarda en recuperarse el sistema de ventas si se pierde el servidor? ¿Se probó? |
| Gestión de TI | ¿Los proyectos de TI del año terminaron dentro del presupuesto? |
| Proyecto | ¿El sistema nuevo de inventario tiene requisitos de control definidos antes de comprarlo? |
| Cumplimiento | ¿Las facturas cumplen los requisitos fiscales vigentes? |

## Ejercicio 3

1. Auditoría de proyecto o de adquisición, más revisión de controles del proveedor.
2. Auditoría especial de continuidad y operaciones: causa, tiempo de recuperación, planes y su prueba.
3. Auditoría de gestión o desempeño de TI.
4. Auditoría de cumplimiento, con el criterio de la ley de protección de datos que aplique.

## Ejercicio 4

Una prueba de penetración intenta explotar fallas técnicas como lo haría un atacante, en un alcance y un tiempo acordados. Una auditoría de seguridad evalúa todo el sistema de gestión: políticas, procesos, accesos, configuraciones, monitoreo, respuesta a incidentes, contra criterios. Sí: una prueba de penetración puede ser una técnica dentro de una auditoría de seguridad, pero no la reemplaza. Una empresa puede pasar una prueba de penetración y no tener respaldos ni proceso de bajas de usuarios.

## Ejercicio 5

1. Anotar el dato con su evidencia (consulta, fecha, origen de los datos) en los papeles de trabajo.
2. No acusar ni comentar con la cajera ni con sus compañeros.
3. No seguir investigando por tu cuenta ni modificar nada en el sistema.
4. Comunicarlo de inmediato y por escrito a quien define el procedimiento (jefe de auditoría, comité), con los datos objetivos.
5. Sugerir preservar la evidencia: registros del sistema, cierres de caja, videos.
6. Dejar que la instancia correspondiente decida si se abre una investigación forense. Puede haber una explicación legítima (errores de capacitación, un cliente que devolvió mucho), y eso también lo establece la investigación.

## Ejercicio 6

1. Ventas mayores a cierto monto pagadas en efectivo: tabla `ventas`, campo `metodo_pago`, junto con el total de `detalle_ventas`.
2. Ventas con precio unitario menor que el costo: `detalle_ventas.precio_unitario` contra `productos.costo`.
3. Ventas registradas por un empleado fuera de su sucursal: `ventas.sucursal` contra `empleados.sucursal`.

## Ejercicio 7

Respuesta modelo: "La certificación dice que la empresa tiene un sistema de gestión de seguridad que cumplió la norma en lo que el certificador revisó, en un momento. Es un buen punto de partida, pero el certificador mira el sistema de gestión, por muestras, una vez al año, y no necesariamente los riesgos que más le importan a la junta, como un sistema concreto o un incidente reciente. Una auditoría interna o especial de seguridad puede entrar a esos riesgos con la profundidad que se necesite y dar seguimiento durante el año."

## Ejercicio 8

| | Interna | Externa |
|---|---|---|
| Ventajas | Conoce el negocio, seguimiento continuo, costo fijo | Independencia, especialistas, peso ante bancos y terceros |
| Limitaciones | En una empresa chica cuesta mantener a alguien dedicado e independiente | Costo por trabajo, menos conocimiento del negocio, tiempo limitado |

Para una empresa de ese tamaño lo más común es no tener un área de auditoría interna de TI y contratar auditorías externas acotadas por riesgo, una vez al año o cuando pasa algo importante. Si la empresa crece, un auditor interno con apoyo externo puntual.

## Ejercicio 9

Una auditoría de controles generales de TI con tres objetivos: gestión de accesos (altas, bajas y revisión periódica), respaldos y restauración (incluida una prueba presenciada), y preparación de la migración (plan, migración de datos, pruebas, controles del proveedor). Se justifica porque los tres riesgos son de controles generales, comparten personas y documentos, y la migración en seis meses hace urgente revisar ahora lo que después va a ser más caro corregir.

## Ejercicio 10

Es un informe que emite un auditor independiente sobre los controles de un proveedor de servicios (un centro de datos, un servicio en la nube, una procesadora de planillas). Le sirve al auditor de la empresa cliente porque no puede entrar a auditar al proveedor por su cuenta: con ese informe sabe qué controles existen, si se probaron, en qué período y con qué excepciones, y qué controles le tocan a la empresa cliente (los llamados controles complementarios del usuario). En el sector se conocen como informes SOC; un ejemplo de fuente pública es la información que publican los propios proveedores de nube sobre sus informes de cumplimiento.
