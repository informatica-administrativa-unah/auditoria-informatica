# Tema 06. Soluciones

## Ejercicio 1

1. Las contraseñas del sistema de planilla nunca vencen y aceptan seis caracteres.
2. Personas ajenas a TI entran sin control a la sala de servidores.
3. Los cambios de emergencia no se documentan ni se aprueban después.
4. El wifi de clientes llega a la red interna de la sucursal.
5. No existe un inventario actualizado de los equipos de la empresa.

## Ejercicio 2

> Hallazgo A. Los respaldos no garantizan la recuperación de la información. Nivel: alto.
>
> Condición: entre julio y septiembre fallaron 7 de 92 respaldos nocturnos sin acción registrada; la única copia está en un disco conectado al servidor, en el mismo cuarto; nunca se ha probado una restauración.
> Criterio: CIS Control 11, acordado como criterio: respaldos automáticos, copia aislada y pruebas periódicas.
> Causa: no hay procedimiento de respaldos ni responsable de revisar los resultados.
> Efecto: un ransomware, robo o incendio destruiría datos y respaldos a la vez.
> Recomendación: procedimiento con responsable, revisión diaria, copia fuera del sitio y desconectada, prueba de restauración trimestral.
> Respuesta: de acuerdo; el Jefe de TI contratará respaldo en la nube y hará la primera prueba antes del 31 de diciembre.

> Hallazgo B. El antivirus está desactualizado en 9 de 30 computadoras. Nivel: medio.
>
> Condición: el 8 de octubre, 9 de las 30 PC revisadas tenían firmas de más de 30 días; 4 de ellas son cajas.
> Criterio: la política de seguridad, sección 7, exige antivirus actualizado en todos los equipos.
> Causa: las PC de las sucursales no se conectan a la consola central y nadie revisa su estado.
> Efecto: mayor probabilidad de infección, incluida la de las cajas que procesan ventas.
> Recomendación: conectar todas las PC a la consola central y revisar semanalmente un reporte de equipos desactualizados.
> Respuesta: de acuerdo; el técnico lo hará antes del 30 de noviembre.

## Ejercicio 3

1. "No existe una revisión periódica de los resultados de los respaldos."
2. "Recomendamos atender este hallazgo antes del [fecha], por su nivel alto."
3. "Dos usuarios tienen permisos de administrador que su puesto no requiere (detalle en el anexo, de distribución restringida)." La contraseña nunca va en un informe, y conviene pedir que se cambie de inmediato.
4. "Recomendamos activar el doble factor de autenticación en el correo y en el acceso remoto antes del [fecha]." Cualquier recomendación concreta que ataque la causa.

## Ejercicio 4

> Resumen ejecutivo
>
> Evaluamos los controles generales de TI sobre los sistemas de ventas, inventario y planilla, de enero a septiembre. Conclusión: necesitan mejoras importantes; los respaldos son la debilidad más urgente.
>
> Hallazgos altos: (1) tres personas que ya no trabajan en la empresa conservaban acceso al sistema de inventario, y una de esas cuentas se usó después de la salida; (2) los respaldos no tienen copia fuera del sitio ni se han probado, por lo que no se puede asegurar la recuperación ante un ransomware o un incendio.
>
> Hallazgo medio: dos de diez cambios revisados se aprobaron después de pasar a producción.
>
> Hallazgo bajo: la política de seguridad no se actualiza desde hace cuatro años.
>
> Aspecto positivo: todas las altas de usuarios revisadas tenían autorización previa.
>
> La gerencia aceptó los cinco hallazgos y comprometió acciones con fecha antes del 31 de diciembre. Daremos seguimiento en enero.

## Ejercicio 5

1. De acuerdo con plan. El auditor lo registra para el seguimiento.
2. En desacuerdo. Se incluye tal cual; el auditor puede agregar un comentario explicando por qué mantiene el hallazgo (el disco está en el mismo cuarto y la prueba falló).
3. Riesgo aceptado, con control compensatorio. Se registra, y en el seguimiento se verifica que la revisión mensual se haga.
4. No es una respuesta válida: no dice qué, quién ni cuándo. Se pide un plan concreto antes de cerrar el informe.

## Ejercicio 6

No se espera. Se comunica de inmediato al jefe de TI (y, según la gravedad, a quien dirige la auditoría) para que cambie la contraseña y retire el papel. Se documenta en papeles de trabajo con la fecha, sin escribir la contraseña. En el informe aparece como hallazgo (contraseñas de administrador no protegidas, o gestión de cuentas privilegiadas), indicando que fue comunicado y corregido durante la auditoría, y la recomendación apunta a la causa (por ejemplo, un gestor de contraseñas y cuentas nominales).

## Ejercicio 7

| Hallazgo | Nivel | Acción | Responsable | Fecha | Estado al primer seguimiento |
|---|---|---|---|---|---|
| Exempleados con acceso | Alto | Aviso de RR. HH. y revisión mensual | RR. HH. y Jefe de TI | 15 de noviembre | Implementado (evidencia de noviembre y diciembre) |
| Respaldos | Alto | Copia en la nube y prueba trimestral | Jefe de TI | 31 de diciembre | En proceso |
| Cambios aprobados después | Medio | Aprobación obligatoria antes del pase, revisada por gerencia | Jefe de TI | 30 de noviembre | Implementado |
| Política desactualizada | Bajo | Actualizar y aprobar | Jefe de TI y Gerencia | 31 de marzo | En proceso |
| (Altas, sin hallazgo) | | | | | |

## Ejercicio 8

No alcanza. Una captura muestra un respaldo de un día y no dice qué incluyó, dónde se guardó ni si se puede restaurar. Se pide: la configuración completa (qué bases incluye), el registro de varias semanas, dónde está la copia fuera del sitio, y se presencia una restauración de prueba. Además se verifica la causa: que exista el procedimiento y alguien revise los resultados.

## Ejercicio 9

Se documenta como no implementado, se pide al responsable una nueva fecha con un plan realista y se reporta a la dirección (Gerencia General o comité) en el informe de seguimiento, porque un hallazgo que no se atiende es un riesgo que la dirección está asumiendo sin saberlo. Si la causa es falta de recursos, eso también se dice: la decisión de dar recursos o aceptar el riesgo es de la dirección.

## Ejercicio 10

> Seguimiento del hallazgo 2, respaldos. Estado: en proceso.
>
> TI contrató un servicio de respaldo en la nube que copia todas las noches las bases de ventas e inventario. Presenciamos una restauración de ventas desde la nube: funcionó y tardó 2 horas. Con eso queda resuelta la falta de copia fuera del sitio.
>
> Sin embargo, la base de planilla no está incluida: en diciembre se movió a otra carpeta y la tarea de respaldo no se actualizó. Es la misma causa del hallazgo original: no existe un procedimiento que asegure que cada base se incluya en el respaldo ni una revisión de lo que se respalda.
>
> El Jefe de TI se comprometió a incluir planilla esta semana y a tener el procedimiento escrito, con una revisión mensual de la lista de bases respaldadas, antes del 28 de febrero. Volveremos a verificar en marzo.
