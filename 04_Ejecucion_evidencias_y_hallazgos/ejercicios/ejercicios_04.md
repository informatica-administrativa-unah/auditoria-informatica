# Tema 04. Ejercicios

Para los ejercicios 6 y 7 necesitás la base del curso de SQL de la organización (`python datos/crear_bd.py` en ese repo).

## Ejercicio 1

¿Qué técnica es cada una? Ordenalas de la evidencia más débil a la más fuerte.

1. El auditor intenta entrar al sistema con el usuario de una persona que renunció.
2. La jefa de RR. HH. cuenta cómo avisa las salidas.
3. El auditor lee el procedimiento de altas y bajas.
4. El auditor extrae la lista de usuarios con un usuario de consulta.
5. El auditor recalcula la deducción del RAP de 25 planillas.

## Ejercicio 2

Para cada evidencia, decí si es suficiente, relevante y confiable, y qué le falta si algo falla:

1. Un correo del técnico que dice "todos los respaldos de septiembre salieron bien".
2. La lista de usuarios del sistema de planilla, para un objetivo sobre accesos al sistema de ventas.
3. Una sola solicitud de acceso aprobada, para concluir que todas las altas del año se aprobaron.
4. Los registros del software de respaldos exportados por el auditor, con fecha y hora.

## Ejercicio 3

El control "el supervisor de sucursal aprueba cada anulación de factura" se ejecuta unas 15 veces por semana en cada sucursal. ¿Qué tamaño de muestra usarías para el año y cómo la elegirías? Si en la muestra aparecen dos anulaciones sin aprobación, ¿qué hacés?

## Ejercicio 4

Convertí esta observación en un hallazgo con sus cinco atributos. Inventá los datos que falten, de forma coherente.

> En la sala de servidores de Tegucigalpa la puerta no tiene llave, el aire acondicionado es doméstico y hay cajas de papel de la bodega guardadas junto al rack.

## Ejercicio 5

Estas causas son síntomas. Reescribilas como causas raíz.

1. "El técnico olvidó aplicar la actualización."
2. "La cajera no pidió autorización."
3. "El programador subió el cambio sin probarlo."

## Ejercicio 6

Corré las pruebas de [`ejemplos/01_pruebas_con_sql.sql`](../ejemplos/01_pruebas_con_sql.sql). Para las ventas en domingo y los posibles duplicados, escribí qué preguntas le harías a la empresa antes de decidir si hay un hallazgo.

## Ejercicio 7

Escribí tres pruebas nuevas de análisis de datos con SQL sobre la base del curso, cada una con su objetivo de auditoría y la consulta. Ideas: productos inactivos que se siguen vendiendo, inventario por debajo del mínimo, empleados que venden mucho más que el promedio.

## Ejercicio 8

Armá el papel de trabajo completo (con todas sus partes) de la prueba 6 del ejemplo de SQL, suponiendo que ya validaste con la empresa que los dos casos son compras legítimas.

## Ejercicio 9

Calificá como alto, medio o bajo y justificá:

1. Dos cuentas genéricas ("caja1", "caja2") que usan varias cajeras en San Pedro Sula.
2. La política de seguridad no se actualiza desde hace cuatro años.
3. El administrador de la base de datos usa la misma cuenta para su trabajo diario y para administrar.
4. El diagrama de red tiene un switch que ya no existe.

## Ejercicio 10

El jefe de TI no está de acuerdo con tu hallazgo de respaldos: dice que el disco externo "es suficiente" y que nunca ha pasado nada. Escribí cómo conducirías la reunión de validación y qué harías con su posición.
