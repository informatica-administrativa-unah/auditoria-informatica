# 05. Riesgos y controles

La auditoría informática gira alrededor de dos ideas: el riesgo (lo que puede salir mal) y el control (lo que se hace para que no salga mal, o para darse cuenta y corregirlo). Un auditor que domina estas dos ideas puede auditar cualquier cosa, aunque no conozca la tecnología a fondo, porque sabe qué preguntar: ¿qué puede fallar aquí?, ¿qué lo evita?, ¿funciona de verdad?

## Los conceptos de riesgo

| Concepto | Qué es | Ejemplo en Comercial El Guayabo |
|---|---|---|
| Activo | Algo que tiene valor para la organización | La base de datos de ventas |
| Amenaza | Algo o alguien que puede causar daño | Un ransomware, un empleado deshonesto, un incendio |
| Vulnerabilidad | Una debilidad que la amenaza puede aprovechar | El servidor no tiene las actualizaciones; el respaldo está en el mismo cuarto |
| Probabilidad | Qué tan posible es que la amenaza aproveche la vulnerabilidad | Media: el ransomware ataca empresas de todo tamaño todos los días |
| Impacto | El daño si pasa | La empresa no puede facturar por días y pierde datos |
| Riesgo | La combinación de probabilidad e impacto de que una amenaza aproveche una vulnerabilidad sobre un activo | Pérdida de la base de ventas por ransomware |

Una forma útil de escribir un riesgo, para que no quede vago, es: "Que [amenaza] aproveche [vulnerabilidad] y cause [impacto] sobre [activo]". Por ejemplo: "Que un exempleado use su cuenta, que no fue desactivada, para modificar el inventario y ocultar faltantes".

## Riesgo inherente y riesgo residual

1. Riesgo inherente: el que existe por la naturaleza de la actividad, antes de cualquier control. Manejar efectivo en una caja tiene un riesgo inherente alto de faltantes.
2. Riesgo residual: el que queda después de aplicar los controles. Con arqueos diarios, cámaras y cierre de caja por sistema, el riesgo residual baja.

La gerencia decide cuánto riesgo residual acepta (su apetito de riesgo). El auditor evalúa si los controles bajan el riesgo hasta ese nivel.

## Qué hacer con un riesgo

Hay cuatro respuestas:

1. Mitigar: poner controles. Es lo más común.
2. Transferir: pasar parte del impacto a otro, por ejemplo con un seguro o un contrato con un proveedor. El riesgo no desaparece: si el proveedor falla, el problema sigue siendo de la empresa frente a sus clientes.
3. Evitar: dejar de hacer la actividad. Si guardar los números de tarjeta es muy riesgoso, no se guardan.
4. Aceptar: decidir conscientemente vivir con él, porque mitigarlo cuesta más que el daño posible. Se acepta por escrito, y lo acepta alguien con autoridad, no el técnico.

## La matriz de riesgos

Una matriz de 5 por 5 ordena los riesgos para decidir dónde poner atención:

| Probabilidad e impacto | 1 Mínimo | 2 Menor | 3 Moderado | 4 Mayor | 5 Grave |
|---|---:|---:|---:|---:|---:|
| 5 Casi seguro | 5 | 10 | 15 | 20 | 25 |
| 4 Probable | 4 | 8 | 12 | 16 | 20 |
| 3 Posible | 3 | 6 | 9 | 12 | 15 |
| 2 Improbable | 2 | 4 | 6 | 8 | 10 |
| 1 Raro | 1 | 2 | 3 | 4 | 5 |

Una escala común: de 15 a 25 alto, de 8 a 14 medio, de 1 a 7 bajo. Lo importante es que la empresa defina qué significa cada número (por ejemplo, impacto 5 es "pérdida mayor a un millón de lempiras o detener la facturación más de dos días") para que dos personas califiquen igual.

## El riesgo de auditoría

El auditor también corre un riesgo: concluir que todo está bien cuando no lo está. Ese riesgo de auditoría tiene tres partes:

1. Riesgo inherente: que exista un error importante por la naturaleza del área.
2. Riesgo de control: que los controles de la empresa no lo eviten ni lo detecten.
3. Riesgo de detección: que las pruebas del auditor no lo encuentren.

El auditor no puede cambiar los dos primeros, solo evaluarlos. Lo que controla es el tercero: si el riesgo inherente y el de control son altos, hace más pruebas y más profundas para que el de detección sea bajo. Por eso la evaluación de riesgos del tema 03 decide cuánto probar.

## Qué es un control

Un control es cualquier medida que reduce un riesgo: una política, un procedimiento, una configuración, una revisión, un candado. Hay muchas formas de clasificarlos, y conviene saberlas todas porque se combinan.

### Por su función

| Tipo | Qué hace | Ejemplo |
|---|---|---|
| Preventivo | Evita que pase | El sistema no deja vender por debajo del costo |
| Detectivo | Avisa cuando pasó | Reporte semanal de anulaciones que revisa el supervisor |
| Correctivo | Repara después | Restaurar la base desde el respaldo |
| Disuasivo | Desanima a quien lo intente | Aviso de que la caja tiene cámara |
| Compensatorio | Reemplaza a otro control que no se puede aplicar | Si el técnico es el único que puede administrar el sistema (no hay separación de funciones), la gerencia revisa cada mes el registro de sus cambios |

Un buen sistema de control mezcla preventivos y detectivos. Solo preventivos falla cuando alguien los salta; solo detectivos se entera tarde.

### Por cómo se ejecuta

1. Manual: lo hace una persona (una aprobación firmada). Depende de que la persona lo haga siempre y bien.
2. Automático: lo hace el sistema (una validación). Si está bien configurado, se cumple siempre; por eso basta probarlo una vez, si los cambios al sistema están controlados.
3. Semiautomático: el sistema genera algo y una persona lo revisa (un reporte de excepciones).

### Por su naturaleza

1. Administrativos: políticas, procedimientos, capacitación, contratos.
2. Técnicos o lógicos: contraseñas, permisos, cifrado, firewall, registros.
3. Físicos: cerraduras, cámaras, control de temperatura.

## Controles generales de TI y controles de aplicación

Esta división es la que más se usa en auditoría de sistemas.

### Controles generales de TI

Afectan a todos los sistemas. Si fallan, ningún control automático es confiable, porque cualquiera podría haberlo cambiado.

| Área | Controles típicos |
|---|---|
| Gestión de accesos | Altas con autorización, bajas a tiempo, revisión periódica de permisos, contraseñas y doble factor, cuentas privilegiadas controladas |
| Gestión de cambios | Solicitud, aprobación, pruebas en ambiente separado, pase a producción por alguien distinto de quien programó, registro |
| Operaciones | Respaldos y pruebas de restauración, monitoreo de procesos programados, gestión de incidentes |
| Desarrollo y adquisición | Requisitos, pruebas, aprobación antes de producción, migración de datos controlada |
| Seguridad física y del entorno | Acceso a la sala de servidores, energía, temperatura |

### Controles de aplicación

Son los de cada sistema. Se ordenan según el flujo de los datos:

| Etapa | Qué buscan | Ejemplos en el sistema de ventas |
|---|---|---|
| Entrada | Que entren datos válidos, completos y autorizados | El RTN debe tener 14 dígitos; la cantidad tiene que ser mayor que cero; el descuento mayor al 5 % pide clave del supervisor |
| Procesamiento | Que se calcule bien y no se pierda nada | El total es la suma de las líneas menos los descuentos; el inventario se rebaja en la misma transacción que la venta (tema 12 del curso de SQL) |
| Salida | Que los reportes sean correctos y lleguen solo a quien deben | El cierre de caja cuadra con las ventas en efectivo; el reporte de márgenes solo lo ve gerencia |
| Interfaz | Que lo que pasa de un sistema a otro llegue completo | El total de planilla del sistema cuadra con lo que el banco recibe para pagar |

Fijate que muchos controles de aplicación son restricciones en la base de datos: los `CHECK`, las llaves foráneas y las transacciones que viste en el curso de SQL son controles de aplicación.

## Segregación de funciones

Ninguna persona debería poder hacer sola todas las partes de una operación sensible, porque podría cometer un error o un fraude y ocultarlo. Se separan cuatro tipos de tareas: autorizar, ejecutar o registrar, custodiar el activo y revisar.

Ejemplos de conflictos en TI:

| Si la misma persona puede... | Y también... | El riesgo es |
|---|---|---|
| Programar cambios | Pasarlos a producción | Meter código no aprobado sin que nadie se entere |
| Crear usuarios | Aprobar los accesos | Darse permisos a sí mismo o a un cómplice |
| Administrar la base de datos | Revisar los registros de auditoría de la base | Borrar el rastro de lo que hizo |
| Registrar ventas | Anular ventas sin aprobación | Cobrar en efectivo, anular y quedarse el dinero |

### Caso resuelto 1: una empresa chica sin separación posible

TI de Comercial El Guayabo son dos personas. El jefe de TI programa los cambios al sistema de ventas y también los pasa a producción; no hay otra persona que pueda hacerlo. ¿Es un hallazgo?

La falta de separación es un riesgo real, pero exigir contratar a alguien solo para separar funciones no es razonable para el tamaño de la empresa. El auditor evalúa si hay controles compensatorios:

1. ¿El sistema registra cada cambio en producción (quién, cuándo, qué)?
2. ¿Alguien que no es de TI (la gerencia administrativa) revisa ese registro cada mes contra las solicitudes aprobadas?
3. ¿El dueño del proceso (jefe de ventas) prueba y aprueba por escrito antes de cada cambio?

Si existen y funcionan, el riesgo residual es aceptable y no hay hallazgo, o hay uno bajo. Si no existen, el hallazgo es sobre la falta de controles compensatorios, con esas tres medidas como recomendación. Recomendar lo imposible quita credibilidad; recomendar lo factible mejora la empresa.

## Diseño y eficacia operativa

Un control se evalúa en dos pasos:

1. Diseño: si el control, tal como está pensado, reduciría el riesgo si se ejecuta bien. Se prueba con revisión documental, entrevista y una prueba de recorrido (seguir un caso). Un control mal diseñado no se sigue probando: ya es un hallazgo.
2. Eficacia operativa: si el control funcionó siempre durante el período. Se prueba con muestras de todo el período (manuales) o comprobando la configuración y que no cambió (automáticos).

Ejemplo: "el jefe de cada área aprueba por escrito cada solicitud de acceso". Diseño: tiene sentido, quien conoce el trabajo decide. Eficacia: en una muestra de 15 altas del año, ¿todas tienen la aprobación, y la aprobación es anterior a la fecha del alta? Una aprobación firmada después de dar el acceso no cumple el control.

## La matriz de riesgos y controles

Es la herramienta que une todo. Se arma en la planeación, se completa en la ejecución y alimenta el informe.

### Caso resuelto 2: matriz para accesos y respaldos

| Ref. | Riesgo | Control esperado | Tipo | Control que existe | Prueba de diseño | Prueba de eficacia | Resultado |
|---|---|---|---|---|---|---|---|
| R1 | Accesos sin autorización | Solicitud aprobada por el jefe antes del alta | Preventivo, manual | Formulario de solicitud | Recorrido de una alta | Muestra de 15 altas | 15 de 15 con aprobación previa: eficaz |
| R2 | Exempleados con acceso | Baja el día de la salida, con aviso de RR. HH. | Preventivo, manual | No existe aviso formal | Entrevistas RR. HH. y TI | Cruce del 100 % de salidas | 3 de 9 activas: deficiente (hallazgo) |
| R3 | Permisos excesivos | Revisión semestral de permisos por cada jefe | Detectivo, manual | No existe | Entrevista | No aplica | Deficiencia de diseño (hallazgo) |
| R4 | Pérdida de datos | Respaldo diario automático de bases críticas | Correctivo, automático | Tarea de respaldo nocturna | Revisión de la configuración | Registros de 92 días | 7 fallas sin acción; base de La Ceiba excluida (hallazgo) |
| R5 | Respaldo inútil ante un desastre | Copia fuera del sitio y prueba de restauración | Correctivo, manual | No existe | Inspección | Prueba presenciada | Falla (hallazgo, se une al de R4) |

## Errores comunes

1. Escribir riesgos vagos como "riesgo de seguridad". Usá la forma amenaza, vulnerabilidad, impacto, activo.
2. Confundir el control con el objetivo: "que los accesos estén bien" no es un control; "el jefe aprueba cada alta" sí.
3. Probar la eficacia de un control mal diseñado.
4. Probar un control automático muchas veces y no revisar si alguien podía cambiarlo.
5. Exigir separación de funciones imposible en empresas chicas, sin pensar en controles compensatorios.
6. Considerar que transferir un riesgo lo elimina.
7. Aceptar riesgos sin que quede escrito ni lo decida alguien con autoridad.

## Preguntas de repaso

1. Escribí un riesgo con la forma amenaza, vulnerabilidad, impacto y activo para el sistema de planilla.
2. ¿Qué diferencia hay entre riesgo inherente y residual?
3. ¿Cuáles son las cuatro respuestas al riesgo? Dá un ejemplo de cada una.
4. Explicá las tres partes del riesgo de auditoría y cuál controla el auditor.
5. Dá un ejemplo de control preventivo, detectivo y correctivo para las anulaciones de facturas.
6. ¿Por qué los controles generales de TI son condición para confiar en los controles de aplicación?
7. ¿Qué es un control compensatorio y cuándo se acepta?
8. ¿Qué diferencia hay entre probar el diseño y probar la eficacia operativa?

## Fuentes

1. [NIST SP 800 30 rev. 1, guía para evaluar riesgos](https://csrc.nist.gov/pubs/sp/800/30/r1/final) (en)
2. [NIST SP 800 53 rev. 5](https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final) (en), catálogo de controles, incluido el de separación de funciones (AC 5)
3. [NIST SP 800 53A rev. 5](https://csrc.nist.gov/pubs/sp/800/53/a/r5/final) (en)
4. [INCIBE, gestión de riesgos para empresas](https://www.incibe.es/empresas/que-te-interesa/gestion-riesgos) (es)
5. [Glosario del NIST](https://csrc.nist.gov/glossary) (en), para las definiciones de amenaza, vulnerabilidad y riesgo
