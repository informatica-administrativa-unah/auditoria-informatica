# Informe de auditoría: controles generales de TI de Comercial El Guayabo

Caso de práctica. La empresa, las personas y los datos son inventados.

| | |
|---|---|
| Organización | Comercial El Guayabo, S. de R. L. (ficticia) |
| Auditoría | Controles generales de TI sobre ventas, inventario y planilla |
| Período revisado | 1 de enero al 30 de septiembre de 2026 |
| Fecha del informe | 30 de octubre de 2026 |
| Dirigido a | Gerencia General. Copia: Jefe de Tecnología; firma auditora de estados financieros |
| Preparado por | Auditora a cargo y auditor de apoyo |
| Clasificación | Confidencial. Distribución solo a los destinatarios |

## Resumen ejecutivo

Evaluamos si los controles generales de TI sobre los sistemas de ventas, inventario y planilla protegieron la integridad y la disponibilidad de la información entre enero y septiembre de 2026.

Conclusión: los controles necesitan mejoras importantes. La debilidad más urgente son los respaldos: hoy la empresa no podría recuperar toda su información ante un ransomware, un robo o un incendio en la sala de servidores.

Hallazgos altos:

1. Tres personas que ya no trabajan en la empresa conservaban acceso al sistema de inventario, y una de esas cuentas se usó después de la salida de su titular.
2. Los respaldos no tienen copia fuera del sitio, nunca se habían probado y no incluyen la base de ventas de La Ceiba. En la prueba que hicimos, recuperar la base tardó 5 horas y quedó incompleta.

Hallazgos medios:

3. Los permisos nunca se revisan: 4 de 31 usuarios tienen más permisos de los que su puesto requiere y en San Pedro Sula se comparten dos cuentas de caja.
4. Los cambios a programas no se prueban antes de pasar a producción, 2 de 10 se aprobaron después del pase, y nadie revisa los cambios que hace el Jefe de Tecnología.

Hallazgo bajo:

5. Faltan procedimientos escritos de accesos, cambios y respaldos, y la política de seguridad no se actualiza desde 2022.

Aspectos positivos: todas las altas de usuarios revisadas tenían autorización previa, los cambios de emergencia se documentaron correctamente y el servidor está actualizado.

La Gerencia General aceptó los cinco hallazgos y comprometió acciones entre noviembre de 2026 y marzo de 2027. Haremos el primer seguimiento en enero de 2027.

## 1. Antecedentes

En el año hubo dos incidentes: la pérdida de un día de ventas de La Ceiba en mayo y el acceso de un exempleado al inventario en julio. La firma que audita los estados financieros pidió además una evaluación de los controles generales de TI antes del cierre, para decidir cuánto confiar en los reportes del sistema. La Gerencia General contrató esta auditoría por esas dos razones.

## 2. Objetivo, alcance, criterios y metodología

1. Objetivo: evaluar si los controles generales de TI sobre ventas, inventario y planilla están diseñados y funcionaron durante el período para proteger la integridad y la disponibilidad de la información, en tres frentes: accesos, respaldos y cambios.
2. Alcance: los tres sistemas, su base de datos y su servidor en Tegucigalpa, con visita a San Pedro Sula, del 1 de enero al 30 de septiembre de 2026. No incluyó la red, el wifi, el sitio web, el correo, el cálculo de planilla ni el proyecto del sistema de inventario en la nube.
3. Criterios: la Política de Seguridad de la Información de la empresa y, para lo que la política no cubre, CIS Controls 6 y 11 y los controles AC 2, AC 5, CM 3 de NIST SP 800 53 y la guía NIST SP 800 34, acordados con la Gerencia General el 30 de septiembre.
4. Metodología: entrevistas con Gerencia General, Jefe de Tecnología, RR. HH. y jefe de ventas; inspección de configuraciones y registros; cruce del 100 % de las salidas de personal contra los usuarios; muestras al azar de 15 de 22 altas y 10 de 34 cambios; observación en la tienda de San Pedro Sula; prueba de restauración presenciada. Las listas de usuarios se extrajeron en presencia del equipo de auditoría y se cuadraron contra la pantalla de administración.

## 3. Conclusión general

Escala: satisfactorio (controles bien diseñados y eficaces, solo hallazgos bajos), necesita mejoras (deficiencias por corregir con riesgo contenido), insatisfactorio (deficiencias graves, riesgo no controlado).

| Frente | Calificación |
|---|---|
| Accesos | Necesita mejoras |
| Respaldos | Insatisfactorio |
| Cambios | Necesita mejoras |

Las altas de usuarios funcionan bien, pero las bajas no son oportunas y los permisos no se revisan. Los respaldos no permiten asegurar la recuperación de la información. Los cambios se aprueban casi siempre, pero sin pruebas previas ni revisión independiente. Mientras no se corrijan los hallazgos 1 y 4, recomendamos a la firma auditora de estados financieros no apoyarse solo en los controles automáticos del sistema de ventas para sus conclusiones.

## 4. Hallazgos

Niveles: alto (acción inmediata), medio (acción en plazo corto), bajo (mejora deseable).

### Hallazgo 1. Exempleados conservan acceso al sistema de inventario

Nivel: alto

Condición. De las 9 personas que salieron de la empresa entre enero y septiembre, 3 seguían con usuario activo en el sistema de inventario al 7 de octubre de 2026. Una de esas cuentas registró 4 ingresos después de la salida de su titular, entre el 2 y el 19 de septiembre. Las otras 6 cuentas se desactivaron entre 0 y 12 días después de la salida.

Criterio. La Política de Seguridad de la Información, sección 4.3, exige desactivar las cuentas el mismo día de la salida.

Causa. RR. HH. no tiene un paso para avisar a TI de las salidas, y TI no compara la lista de usuarios con la de personal. TI se entera de las salidas por comentarios o cuando el jefe del área lo pide.

Efecto. Personas que ya no trabajan en la empresa pueden consultar y modificar el inventario. Los 4 ingresos posteriores a la salida se comunicaron a la Gerencia General el 8 de octubre, durante la auditoría, para su análisis; las 3 cuentas se desactivaron ese mismo día.

Recomendación. 1) Agregar a la lista de salida de personal de RR. HH. un aviso a TI, a más tardar el día anterior a la salida, y que TI desactive las cuentas de todos los sistemas ese día y lo confirme por escrito. 2) Hacer cada mes un cruce de la lista de personal contra los usuarios de todos los sistemas.

Respuesta de la gerencia. De acuerdo. RR. HH. incluirá el aviso en la lista de salida desde el 1 de noviembre de 2026 (responsable: Encargado de RR. HH.). TI hará el primer cruce el 15 de noviembre y después cada mes (responsable: Jefe de Tecnología). La Gerencia General revisa con el Jefe de Tecnología qué se hizo con los 4 ingresos.

### Hallazgo 2. Los respaldos no garantizan la recuperación de la información

Nivel: alto

Condición. Entre el 1 de julio y el 30 de septiembre fallaron 7 de 92 respaldos nocturnos y no hay registro de ninguna acción. La única copia se guarda en un disco externo conectado al servidor, en la misma sala. La base de ventas de La Ceiba, creada en agosto, no está incluida en la tarea de respaldo. Nunca se había probado una restauración: en la prueba presenciada el 20 de octubre, restaurar la base de ventas del 15 de septiembre tardó 5 horas y faltaban los datos de La Ceiba desde agosto. La Gerencia General indicó que la empresa no puede estar más de un día sin facturar.

Criterio. CIS Control 11, acordado como criterio: respaldos automáticos de los datos críticos con revisión de resultados, una copia aislada o fuera del sitio, y pruebas periódicas de recuperación. NIST SP 800 34 para el plan de recuperación.

Causa. No existe un procedimiento de respaldos ni un responsable de revisar los resultados, y cuando se crea o se mueve una base nadie actualiza la tarea de respaldo.

Efecto. Un ransomware, un robo o un incendio en la sala destruiría el servidor y la copia al mismo tiempo. Aun sin un desastre, hoy no se pueden recuperar las ventas de La Ceiba desde agosto.

Recomendación. 1) Escribir un procedimiento de respaldos con responsable, lista de bases a respaldar y revisión diaria de resultados. 2) Incluir de inmediato la base de La Ceiba. 3) Tener una copia fuera del sitio y desconectada de la red (por ejemplo, un servicio en la nube con versiones o un disco que se rota y se guarda en otro lugar). 4) Probar una restauración cada trimestre y documentarla. 5) Definir con la Gerencia General cuánto tiempo puede estar detenida la facturación y cuántos datos se pueden perder, y ajustar los respaldos a eso.

Respuesta de la gerencia. De acuerdo. La base de La Ceiba se incluyó el 21 de octubre. El Jefe de Tecnología contratará un servicio de respaldo en la nube antes del 30 de noviembre de 2026, escribirá el procedimiento antes del 15 de diciembre y hará la primera prueba de restauración trimestral en enero de 2027. La Gerencia General definirá los tiempos objetivo antes del 30 de noviembre.

### Hallazgo 3. Los permisos nunca se revisan y hay cuentas compartidas

Nivel: medio

Condición. No hay evidencia de ninguna revisión de permisos en el período. De 31 usuarios activos, 4 tienen perfil de supervisor o administrador que su puesto no requiere (2 vendedores con perfil de supervisor y 2 usuarios de bodega con permiso para ajustar inventario sin aprobación). En San Pedro Sula, las cuentas "caja1" y "caja2" las usan las dos personas de la tienda indistintamente, según la observación del 15 de octubre. El Jefe de Tecnología usa la misma cuenta para administrar y para su trabajo diario.

Criterio. La Política de Seguridad, sección 4.2, exige una cuenta por persona. CIS Control 6 y NIST SP 800 53, AC 2, piden revisar los permisos periódicamente; acordamos como criterio dos veces al año.

Causa. Nadie tiene asignada la revisión de permisos, y los perfiles se copian de otro usuario al crear uno nuevo. Las cuentas de caja de San Pedro Sula se crearon así cuando abrió la tienda y nunca se cambiaron.

Efecto. Usuarios pueden hacer ajustes de inventario o anulaciones que no les corresponden, y en San Pedro Sula no se puede saber quién hizo cada venta o anulación, lo que impide investigar un faltante.

Recomendación. 1) Corregir los 4 perfiles. 2) Reemplazar las cuentas de caja por cuentas nominales. 3) Que cada jefe de área revise y firme los permisos de su gente cada seis meses, con una lista que prepara TI. 4) Crear una cuenta de administración separada para el Jefe de Tecnología.

Respuesta de la gerencia. De acuerdo. Los perfiles y las cuentas de caja se corregirán antes del 15 de noviembre de 2026. La primera revisión semestral será en enero de 2027 (responsable: Jefe de Tecnología con cada jefe de área).

### Hallazgo 4. Los cambios a programas no se prueban antes del pase y nadie los revisa

Nivel: medio

Condición. No hay ambiente de pruebas: los 10 cambios de la muestra se probaron en producción después del pase. 2 de los 10 se aprobaron entre 1 y 3 días después de pasar a producción. El Jefe de Tecnología programa y pasa los cambios, y nadie compara el registro de cambios (34 en el período) con las aprobaciones.

Criterio. NIST SP 800 53, CM 3: los cambios se aprueban y prueban antes de implementarse. Como no es posible separar funciones en un equipo de dos personas, se acordó como criterio un control compensatorio: revisión independiente del registro de cambios (NIST SP 800 53, AC 5).

Causa. No hay procedimiento de cambios ni ambiente de pruebas, y la revisión de cambios no está asignada a nadie fuera de TI.

Efecto. Un cambio con errores puede afectar facturas o existencias antes de que alguien lo note, y un cambio no autorizado podría pasar sin que nadie lo detecte.

Recomendación. 1) Escribir un procedimiento de cambios: solicitud, aprobación del jefe de ventas antes del pase, prueba documentada. 2) Crear un ambiente de pruebas con una copia de la base (puede ser una máquina virtual en el mismo servidor). 3) Que la Gerencia Administrativa revise cada mes el registro de cambios contra las aprobaciones y lo firme.

Respuesta de la gerencia. De acuerdo con 1 y 3, desde el 1 de diciembre de 2026. Para el punto 2, el Jefe de Tecnología presentará una propuesta con costo antes del 31 de enero de 2027; mientras tanto, cada cambio se probará en una copia de la base en su equipo, con evidencia.

### Hallazgo 5. Faltan procedimientos escritos y la política está desactualizada

Nivel: bajo

Condición. La Política de Seguridad de la Información es de 2022 y no se ha revisado. No existen procedimientos escritos de bajas de usuarios, revisión de permisos, respaldos ni cambios.

Criterio. Buena práctica de gestión: las políticas se revisan al menos cada dos años o cuando hay cambios importantes, y los controles clave se documentan.

Causa. No hay un responsable ni un calendario para revisar la política.

Efecto. Los controles dependen de lo que recuerda cada persona; si el Jefe de Tecnología se ausenta, nadie sabe cómo se hacen.

Recomendación. Actualizar la política e incluir los procedimientos de los hallazgos 1 a 4, con fecha de revisión cada dos años.

Respuesta de la gerencia. De acuerdo. Antes del 31 de marzo de 2027 (responsable: Jefe de Tecnología; aprueba: Gerencia General).

## 5. Aspectos positivos

1. Las 15 altas de usuarios revisadas tenían solicitud aprobada por el jefe del área antes de la fecha del alta.
2. Los 3 cambios de emergencia del período se documentaron y aprobaron en menos de 48 horas.
3. El servidor tiene las actualizaciones de seguridad y el antivirus al día, UPS, aire acondicionado y extintor vigente.
4. El Jefe de Tecnología colaboró en todo momento y corrigió durante la auditoría las 3 cuentas de exempleados y la exclusión de la base de La Ceiba.

## 6. Limitaciones

1. El software de respaldos conserva solo 90 días de registros; la eficacia de los respaldos se evaluó de julio a septiembre.
2. Altas y cambios se revisaron por muestras al azar; las conclusiones sobre esos controles tienen el alcance de una muestra.
3. No analizamos el contenido de los 4 ingresos posteriores a la salida; ese análisis lo lleva la Gerencia General.

## 7. Plan de acción y seguimiento

| Hallazgo | Nivel | Acción | Responsable | Fecha compromiso |
|---|---|---|---|---|
| 1 | Alto | Aviso de salidas de RR. HH. a TI | Encargado de RR. HH. | 1 de noviembre de 2026 |
| 1 | Alto | Cruce mensual personal contra usuarios | Jefe de Tecnología | 15 de noviembre de 2026 |
| 2 | Alto | Tiempos objetivo de recuperación | Gerencia General | 30 de noviembre de 2026 |
| 2 | Alto | Copia en la nube | Jefe de Tecnología | 30 de noviembre de 2026 |
| 2 | Alto | Procedimiento de respaldos | Jefe de Tecnología | 15 de diciembre de 2026 |
| 2 | Alto | Primera prueba trimestral de restauración | Jefe de Tecnología | Enero de 2027 |
| 3 | Medio | Corregir perfiles y cuentas de caja | Jefe de Tecnología | 15 de noviembre de 2026 |
| 3 | Medio | Revisión semestral de permisos | Jefe de Tecnología y jefes de área | Enero de 2027 |
| 4 | Medio | Procedimiento de cambios y revisión mensual | Jefe de Tecnología y Gerencia Administrativa | 1 de diciembre de 2026 |
| 4 | Medio | Propuesta de ambiente de pruebas | Jefe de Tecnología | 31 de enero de 2027 |
| 5 | Bajo | Política y procedimientos actualizados | Jefe de Tecnología | 31 de marzo de 2027 |

Primer seguimiento: segunda quincena de enero de 2027.

## Anexos

1. Personas entrevistadas: Gerente General (5 de octubre), Jefe de Tecnología (5, 12 y 20 de octubre), Encargado de RR. HH. (7 de octubre), Jefe de Ventas (13 de octubre), Supervisora de la tienda de San Pedro Sula (15 de octubre).
2. Detalle de muestras: altas (15 de 22, al azar), cambios (10 de 34, al azar), cambios de emergencia (3 de 3), salidas (9 de 9).
3. Oportunidades de mejora de bajo riesgo: doble factor para accesos de administrador y remotos; revisión de los registros de administración; registro y análisis de causa de incidentes; llave de la sala de servidores solo para TI y registro de entradas.
4. Lista de cuentas y perfiles corregidos: anexo de distribución restringida, entregado solo al Jefe de Tecnología.
