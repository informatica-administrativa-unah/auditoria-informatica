# Ejemplo: matriz de segregación de funciones del proceso de ventas

Cada fila es un rol y cada columna una tarea sensible. Una X marca que el rol puede hacer la tarea en el sistema. Las combinaciones en conflicto se explican abajo.

| Rol | Registrar venta | Anular venta | Descuento mayor al 5 % | Cierre de caja | Ajustar inventario | Crear usuarios |
|---|:-:|:-:|:-:|:-:|:-:|:-:|
| Vendedor | X | | | | | |
| Supervisor de tienda | X | X | X | X | | |
| Encargado de bodega | | | | | X | |
| Jefe de Tecnología | X | X | X | X | X | X |

Conflictos:

1. Supervisor de tienda: anular y hacer el cierre de caja. Puede anular una venta en efectivo y cuadrar el cierre. Control compensatorio: reporte semanal de anulaciones revisado por contabilidad y arqueos sorpresa.
2. Jefe de Tecnología: puede hacer todo, incluso crearse usuarios. Es normal que el administrador tenga acceso técnico, pero no debería usarlo para operar. Control compensatorio: no usar su cuenta para operaciones de negocio, registro de sus acciones y revisión mensual por la Gerencia Administrativa.

Cómo se arma: se pide al sistema la lista de perfiles con sus permisos, se cruza con la lista de usuarios y se marca cada combinación que la empresa haya definido como incompatible.
