-- Pruebas de auditoría con análisis de datos sobre la base de Comercial El Guayabo.
-- La base está en el repo sql-de-cero-a-avanzado de esta organización. Desde la carpeta de ese repo:
--   python datos/crear_bd.py
--   python datos/correr.py RUTA/A/ESTE/ARCHIVO.sql
-- Cada consulta es una prueba. Un resultado vacío quiere decir "sin excepciones".
-- Una excepción no es un hallazgo hasta que se valida con el área.

-- Prueba 1. Completitud: ventas sin ninguna línea de detalle.
SELECT v.id, v.fecha, v.sucursal
FROM ventas v
WHERE NOT EXISTS (SELECT 1 FROM detalle_ventas d WHERE d.venta_id = v.id);

-- Prueba 2. Exactitud: líneas vendidas a un precio menor que el costo.
SELECT d.venta_id, p.nombre, d.precio_unitario, p.costo
FROM detalle_ventas d
JOIN productos p ON p.id = d.producto_id
WHERE d.precio_unitario < p.costo;

-- Prueba 3. Política de descuentos: líneas con descuento mayor al 5 % del valor bruto.
SELECT d.venta_id, d.descuento,
       d.cantidad * d.precio_unitario AS valor_bruto,
       ROUND(d.descuento * 100.0 / (d.cantidad * d.precio_unitario), 1) AS porcentaje
FROM detalle_ventas d
WHERE d.descuento > 0.05 * d.cantidad * d.precio_unitario;

-- Prueba 4. Acceso: ventas registradas en una sucursal distinta a la del vendedor.
SELECT v.id, v.sucursal AS sucursal_venta, e.nombre, e.apellido, e.sucursal AS sucursal_vendedor
FROM ventas v
JOIN empleados e ON e.id = v.empleado_id
WHERE v.sucursal <> e.sucursal;

-- Prueba 5. Horario: ventas en domingo (strftime('%w') devuelve 0 para domingo).
SELECT sucursal, COUNT(*) AS ventas_en_domingo
FROM ventas
WHERE strftime('%w', fecha) = '0'
GROUP BY sucursal;

-- Prueba 6. Posibles duplicados: mismo cliente y misma fecha, con sus montos para comparar.
SELECT v.id, v.cliente_id, v.fecha, v.sucursal, v.empleado_id, v.metodo_pago,
       ROUND(SUM(d.cantidad * d.precio_unitario - d.descuento), 2) AS total
FROM ventas v
JOIN detalle_ventas d ON d.venta_id = v.id
WHERE (v.cliente_id, v.fecha) IN (
    SELECT cliente_id, fecha FROM ventas GROUP BY cliente_id, fecha HAVING COUNT(*) > 1
)
GROUP BY v.id
ORDER BY v.cliente_id, v.fecha, v.id;

-- Prueba 7. Planilla: pagos cuyo salario base no coincide con el salario del maestro de empleados.
SELECT p.empleado_id, p.periodo, p.salario_base, e.salario_mensual
FROM planilla p
JOIN empleados e ON e.id = p.empleado_id
WHERE p.salario_base <> e.salario_mensual;

-- Prueba 8. Planilla: pagos de períodos anteriores a la fecha de ingreso del empleado.
SELECT p.empleado_id, p.periodo, e.fecha_ingreso
FROM planilla p
JOIN empleados e ON e.id = p.empleado_id
WHERE e.fecha_ingreso > p.periodo || '-31';
