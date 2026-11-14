# Tema 05. Soluciones

## Ejercicio 1

| Caso | Activo | Amenaza | Vulnerabilidad | Impacto |
|---|---|---|---|---|
| 1 | Laptop y los datos contables | Pérdida o robo | Disco sin cifrar | Exposición de información financiera y de clientes |
| 2 | Sistema de ventas de La Ceiba | Atacante que conoce la falla | Software sin actualizar | Acceso no autorizado, cambios en ventas |
| 3 | Servidores | Incendio | Sin extintor, junto a una cocina | Pérdida de equipos y datos, días sin operar |

## Ejercicio 2

1. Que un empleado de RR. HH. aproveche que puede cambiar salarios sin aprobación y cause pagos indebidos sobre la planilla.
2. Que un cambio de las tablas de deducción aproveche que no se revisan los cálculos y cause pagos y retenciones incorrectos sobre la planilla.
3. Que un atacante aproveche contraseñas débiles del sistema de planilla y cause el robo de datos personales de los empleados.
4. Que una falla del servidor aproveche la falta de respaldos probados y cause no poder pagar a tiempo.
5. Que alguien aproveche que el archivo para el banco se guarda en una carpeta compartida y cause el desvío de pagos a otra cuenta, modificando el archivo antes de subirlo.

## Ejercicio 3

Escala de impacto propuesta: 1, menos de 10 000 lempiras y sin interrupción; 2, hasta 50 000 o unas horas; 3, hasta 200 000 o un día; 4, hasta un millón o dos días; 5, más de un millón, más de dos días o un problema legal grave.

| Riesgo | Probabilidad | Impacto | Puntaje | Nivel |
|---|---:|---:|---:|---|
| 1 Cambios de salario sin aprobación | 3 | 3 | 9 | Medio |
| 2 Tablas de deducción mal | 3 | 3 | 9 | Medio |
| 3 Robo de datos personales | 3 | 4 | 12 | Medio |
| 4 No poder pagar | 2 | 4 | 8 | Medio |
| 5 Desvío en el archivo del banco | 2 | 5 | 10 | Medio |

Otras calificaciones son válidas si se justifican con la escala.

## Ejercicio 4

1. Transferir. 2. Evitar. 3. Mitigar. 4. Aceptar.

## Ejercicio 5

| Control | Función | Ejecución | Naturaleza |
|---|---|---|---|
| 1 | Preventivo | Automático | Técnico |
| 2 | Detectivo | Semiautomático | Administrativo |
| 3 | Preventivo y disuasivo | Manual | Administrativo |
| 4 | Correctivo | Manual (o semiautomático) | Técnico |
| 5 | Disuasivo y detectivo | Automático | Físico |
| 6 | Preventivo | Automático | Físico |

## Ejercicio 6

| Etapa | Control | Riesgo que reduce |
|---|---|---|
| Entrada | El RTN debe tener 14 dígitos y ser único | Clientes duplicados o facturas con datos inválidos |
| Entrada | Descuento mayor al 5 % exige clave del supervisor | Descuentos indebidos |
| Procesamiento | Venta y rebaja de inventario en una sola transacción | Inventario descuadrado si algo falla a la mitad |
| Procesamiento | El total se calcula siempre en el sistema, no se escribe a mano | Totales alterados |
| Salida | El cierre de caja compara efectivo contado contra ventas en efectivo | Faltantes no detectados |
| Salida | Reporte de márgenes solo para gerencia | Fuga de información sensible |
| Interfaz | El total de ventas del día se cuadra con contabilidad | Ventas que no llegan a contabilidad |

## Ejercicio 7

| Combinación | Riesgo |
|---|---|
| Solicitar y aprobar | Comprar lo que uno quiere sin control |
| Aprobar y registrar | Registrar compras no aprobadas como aprobadas |
| Registrar y recibir | Registrar mercadería que no llegó |
| Recibir y pagar | Pagar por algo no recibido, en complicidad con el proveedor |
| Registrar y pagar | Crear un proveedor falso y pagarle |

Cada una de las cinco tareas debería estar en manos distintas, o al menos aprobar, recibir y pagar separadas entre sí.

## Ejercicio 8

El supervisor puede anular ventas y también hacer el cierre de caja: podría anular una venta cobrada en efectivo, quedarse el dinero y el cierre cuadraría. Controles compensatorios:

1. Reporte semanal de anulaciones de La Ceiba revisado por alguien de Tegucigalpa (contabilidad), con llamada aleatoria a algunos clientes.
2. Que el sistema exija un motivo y registre la anulación con fecha y hora, y que el cierre de caja lo firmen los dos (supervisor y vendedora), con un arqueo sorpresa mensual por alguien externo a la sucursal.

## Ejercicio 9

1. Diseño: leer la configuración del sistema; hacer una prueba de recorrido: intentar un descuento del 6 % con un usuario de vendedor y comprobar que pide la clave.
2. Eficacia: como es automático, se confirma que la configuración estuvo igual todo el año (registro de cambios). También con análisis de datos sobre el 100 % de las líneas, se verifica que no haya descuentos mayores al 5 % sin registro de autorización.
3. La gestión de cambios (que nadie haya cambiado la regla sin control) y la gestión de accesos (quién conoce y usa la clave del supervisor, y que no esté compartida).

## Ejercicio 10

| Ref. | Riesgo | Control esperado | Tipo | Control que existe | Prueba de diseño | Prueba de eficacia | Resultado |
|---|---|---|---|---|---|---|---|
| C1 | Cambios sin aprobación | Aprobación del jefe de ventas antes del pase | Preventivo, manual | Correo de aprobación | Recorrido de un cambio | Muestra de 10 cambios | 8 de 10 aprobados antes; 2 aprobados después del pase: deficiente |
| C2 | Cambios sin pruebas | Prueba documentada por el usuario | Preventivo, manual | No existe | Entrevista | No aplica | Deficiencia de diseño |
| C3 | Programador con acceso a producción sin control | Revisión mensual del registro de cambios por gerencia | Detectivo, compensatorio | No existe; hay registro pero nadie lo revisa | Inspección del registro | No aplica | Deficiencia de diseño |
| C4 | Cambios de emergencia sin documentar | Registro y aprobación posterior en 48 horas | Detectivo, manual | Existe en la práctica | Entrevista | Los 3 de emergencia del período | 3 de 3 documentados: eficaz |
| C5 | No poder volver atrás | Respaldo antes de cada cambio | Correctivo | Existe | Inspección | Muestra de 10 | 10 de 10 con respaldo previo: eficaz |
