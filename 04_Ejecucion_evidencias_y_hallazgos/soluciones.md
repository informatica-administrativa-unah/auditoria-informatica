# Tema 04. Soluciones

## Ejercicio 1

1. Reejecución. 2. Entrevista. 3. Revisión documental. 4. Inspección. 5. Reejecución.

De más débil a más fuerte: entrevista (2), revisión documental (3), inspección (4), reejecución (1 y 5).

## Ejercicio 2

1. No es confiable: es una declaración del propio responsable, sin el registro. Falta el registro del software de respaldos.
2. No es relevante: es de otro sistema.
3. No es suficiente: un caso no permite concluir sobre todo el año.
4. Suficiente para el período que cubre, relevante para un objetivo de respaldos y confiable porque lo obtuvo el auditor y quedó documentado cómo.

## Ejercicio 3

Unas 15 por semana y por sucursal es un control que se ejecuta muchas veces: una muestra de 25 a 60 anulaciones del año, repartidas entre las tres sucursales y los meses, elegidas al azar (por ejemplo numerando todas las anulaciones y usando números aleatorios). Si aparecen dos sin aprobación: documentarlas, preguntar por qué, ver si se concentran en una sucursal o un período, y ampliar la muestra en ese segmento para saber si es aislado o sistemático. No se reemplazan por otras para "que dé bien".

## Ejercicio 4

1. Condición: el 10 de octubre la sala de servidores de Tegucigalpa no tenía cerradura; durante dos horas de observación entraron cuatro personas que no son de TI a buscar papel de la bodega. El aire acondicionado es un equipo doméstico sin alarma de temperatura. Hay 12 cajas de papel junto al rack.
2. Criterio: la política de seguridad, sección 6, limita el acceso a la sala al personal de TI; como referencia acordada, los controles de protección física y ambiental de NIST SP 800 53 (familia PE).
3. Causa: la sala se usa también como bodega por falta de espacio y nadie tiene asignada la responsabilidad de la seguridad física de la sala.
4. Efecto: cualquier empleado o visitante puede desconectar o llevarse un equipo; el papel aumenta el riesgo de incendio; una falla del aire puede dañar el servidor sin que nadie se entere.
5. Recomendación: sacar la bodega de la sala, poner cerradura con llave solo para TI, registrar las entradas, y evaluar una alarma de temperatura.

Nivel: alto.

## Ejercicio 5

1. "No existe un procedimiento de gestión de actualizaciones con responsable y calendario, ni una revisión de que se aplicaron."
2. "El sistema permite anular sin aprobación del supervisor y no hay revisión posterior de las anulaciones."
3. "No existe un ambiente de pruebas separado ni un paso de aprobación antes del pase a producción, y el programador tiene acceso directo a producción."

## Ejercicio 6

Ventas en domingo: ¿las tiendas abren los domingos, siempre o en temporada? ¿Se registran ventas por teléfono o por correo con la fecha de la llamada? ¿Quién registró esas ventas y desde qué caja? ¿El vendedor tenía turno ese día según RR. HH.?

Duplicados: ¿las facturas físicas o electrónicas existen para las dos ventas? ¿El cliente pagó dos veces o fue una compra en dos pagos? ¿Por qué dos vendedores distintos registraron ventas al mismo cliente el mismo día en San Pedro Sula? ¿Coinciden con los cierres de caja y los estados de cuenta del crédito?

## Ejercicio 7

Ejemplos:

```sql
-- Productos inactivos que se siguen vendiendo
SELECT p.id, p.nombre, COUNT(*) AS lineas
FROM detalle_ventas d JOIN productos p ON p.id = d.producto_id
WHERE p.activo = 0
GROUP BY p.id, p.nombre;

-- Inventario por debajo del mínimo en productos activos
SELECT p.nombre, i.sucursal, i.existencia, i.stock_minimo
FROM inventario i JOIN productos p ON p.id = i.producto_id
WHERE p.activo = 1 AND i.existencia < i.stock_minimo;

-- Vendedores con ventas totales mayores al doble del promedio
WITH por_vendedor AS (
    SELECT v.empleado_id, SUM(d.cantidad * d.precio_unitario - d.descuento) AS total
    FROM ventas v JOIN detalle_ventas d ON d.venta_id = v.id
    GROUP BY v.empleado_id
)
SELECT empleado_id, ROUND(total, 2) AS total
FROM por_vendedor
WHERE total > 2 * (SELECT AVG(total) FROM por_vendedor);
```

Objetivos: el primero verifica que el sistema no permita vender lo dado de baja; el segundo, la gestión de inventario; el tercero busca concentraciones que conviene entender (puede ser un vendedor muy bueno o una cuenta usada por varios).

## Ejercicio 8

| Parte | Contenido |
|---|---|
| Referencia | PT V.6 |
| Título | Posibles ventas duplicadas |
| Objetivo | Identificar ventas registradas dos veces al mismo cliente el mismo día |
| Fuente | Base de ventas, copia de la base de producción entregada el [fecha] por TI en presencia del auditor; cuadrada contra el total de ventas del período en contabilidad |
| Procedimiento | Consulta de la prueba 6 de `01_pruebas_con_sql.sql` sobre el 100 % de las ventas de enero a junio |
| Resultado | 2 pares: ventas 44 y 45, y ventas 48 y 49 |
| Validación | Se revisaron las facturas y los cierres de caja. 44 y 45: una compra pagada parte por transferencia y parte en efectivo, con dos facturas legítimas. 48 y 49: dos pedidos distintos del mismo cliente empresa, uno para cada departamento, con órdenes de compra distintas |
| Conclusión | Sin excepciones: no hay ventas duplicadas |
| Preparado y revisado | [nombres y fechas] |

## Ejercicio 9

1. Alto: no se sabe quién hizo cada venta o anulación; anula la trazabilidad y facilita el fraude.
2. Bajo o medio, según su contenido: si las reglas siguen siendo válidas, es una mejora; si ya no reflejan la operación, medio.
3. Medio: aumenta el riesgo de que un error o un programa malicioso actúe con todos los privilegios; se corrige con una cuenta separada para administrar.
4. Bajo: documentación desactualizada, salvo que provoque errores en la operación.

## Ejercicio 10

1. Empezar por los hechos, no por la conclusión: mostrar los registros (7 fallas sin acción), la foto del disco conectado en el mismo cuarto y el resultado de la prueba de restauración (5 horas, base de La Ceiba faltante).
2. Preguntar si tiene información que no viste: otra copia, otro procedimiento.
3. Explicar el criterio acordado en la planeación y el riesgo concreto: un ransomware o un incendio afectan servidor y disco a la vez. Que "nunca ha pasado nada" no reduce la probabilidad; la prueba ya mostró una pérdida real.
4. Si aporta evidencia nueva válida, ajustar el hallazgo.
5. Si mantiene su desacuerdo sin evidencia nueva, el hallazgo se queda, y su posición se incluye textual en la respuesta de la gerencia del informe. La decisión de aceptar el riesgo es de la gerencia, no del auditor ni del jefe de TI, y si se acepta, debe quedar por escrito.
