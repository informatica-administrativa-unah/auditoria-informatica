# 03. Planeación de la auditoría

La planeación decide si una auditoría sale bien. Una auditoría mal planeada revisa lo que es fácil y no lo que importa, se queda sin tiempo a la mitad, pide documentos que no existen y termina con un informe que nadie puede usar. Una bien planeada sabe desde el día uno qué va a responder, contra qué va a comparar, qué pruebas va a hacer, quién las hace y cuándo termina.

En este capítulo vas a ver cada parte de un plan de auditoría, por qué existe y cómo se escribe, con el ejemplo de Comercial El Guayabo. La plantilla para llenar está en [`plantillas/plan_de_auditoria.md`](../plantillas/plan_de_auditoria.md) y el plan completo del caso está en [`caso_resuelto/01_plan_de_auditoria.md`](../caso_resuelto/01_plan_de_auditoria.md).

## Dos niveles de planeación

1. El plan anual: qué auditorías se van a hacer en el año. Se arma con el universo auditable (todo lo que se podría auditar) y una evaluación de riesgos de alto nivel, para dedicar el tiempo a lo que más importa.
2. El plan de cada auditoría: cómo se va a hacer una auditoría concreta. Es lo que vas a armar en este tema.

### El plan anual en una tabla

El auditor interno de una empresa como Comercial El Guayabo podría ordenar así su universo auditable:

| Área auditable | Impacto si falla (1 a 5) | Probabilidad de falla (1 a 5) | Última auditoría | Riesgo | ¿Este año? |
|---|---:|---:|---|---:|---|
| Accesos a ventas e inventario | 5 | 4 | Nunca | 20 | Sí |
| Respaldos y recuperación | 5 | 4 | Nunca | 20 | Sí |
| Cambios a programas | 4 | 3 | Nunca | 12 | Sí |
| Seguridad de la red y del wifi | 4 | 3 | Hace 3 años | 12 | Próximo año |
| Proyecto de inventario en la nube | 4 | 3 | No aplica | 12 | Sí, como asesoría |
| Gestión de proveedores de TI | 3 | 2 | Nunca | 6 | Próximo año |
| Gasto y presupuesto de TI | 2 | 2 | Hace 1 año | 4 | No |

El puntaje es impacto por probabilidad. Es una forma simple; lo que importa es que la decisión de qué auditar quede razonada y escrita.

## Las partes del plan de una auditoría

### 1. Conocimiento de la entidad y del área

Antes de decidir qué revisar, el auditor tiene que entender el negocio y el área. No se puede evaluar un riesgo que no se entiende.

Qué se reúne:

1. A qué se dedica la empresa, sus sucursales, cuántos empleados y clientes, cómo gana dinero.
2. Organigrama de TI: quién hace qué, a quién reporta.
3. Inventario de sistemas: qué sistema soporta qué proceso, dónde corre, quién lo administra.
4. Diagrama de red y de dónde están los servidores.
5. Políticas y procedimientos que existen (y los que no).
6. Auditorías anteriores y qué se encontró.
7. Incidentes del último año.
8. Leyes, contratos y normas que aplican.

Cómo se obtiene: entrevistas cortas con gerencia y TI, lectura de documentos, una visita.

Cómo se escribe en el plan, en el caso de la empresa:

> Comercial El Guayabo vende equipo de cómputo, papelería y mobiliario en Tegucigalpa, San Pedro Sula y La Ceiba. TI tiene dos personas: un jefe de TI que reporta a la gerencia administrativa y un técnico. Los sistemas críticos son ventas y facturación (aplicación propia sobre una base SQL en un servidor de Tegucigalpa), inventario (misma base) y planilla (paquete comprado, en el mismo servidor). Las sucursales se conectan por enlaces WAN. En el último año hubo dos incidentes relevantes: pérdida de un día de ventas de La Ceiba por falla de disco, y acceso de un exempleado al sistema de inventario después de su salida. No hay auditorías de TI anteriores.

Fijate que es corto, concreto y menciona lo que justifica los objetivos. No es una historia de la empresa.

### 2. Objetivo de la auditoría

Es la pregunta que la auditoría va a responder. Todo lo demás del plan se deriva de aquí, por eso tiene que estar bien escrito.

Un buen objetivo:

1. Empieza con un verbo de evaluación: evaluar, determinar, verificar.
2. Dice qué se evalúa y respecto a qué.
3. Se puede contestar con sí, no o parcialmente, con evidencia.

| Mal escrito | Bien escrito |
|---|---|
| Revisar la seguridad | Evaluar si los accesos a los sistemas de ventas e inventario se otorgan, modifican y retiran con autorización y a tiempo |
| Ver los respaldos | Determinar si los respaldos de los sistemas críticos se realizan según lo definido y si permiten restaurar la información en el tiempo que necesita el negocio |
| Auditar TI | (No se puede corregir sin saber qué preocupa: hay que volver a preguntar) |

Puede haber un objetivo general y dos o tres específicos. Más de cuatro específicos suele ser señal de que hay que partir la auditoría en dos.

### 3. Alcance

El alcance dice hasta dónde llega la auditoría. Si no se escribe, cada persona lo imagina distinto y al final hay discusiones.

Partes del alcance:

1. Qué sistemas, procesos o áreas entran.
2. Qué ubicaciones.
3. Qué período se revisa (por ejemplo de enero a septiembre).
4. Qué queda fuera, y por qué. Lo que se excluye se escribe tanto como lo que se incluye.

Ejemplo:

> Incluye los sistemas de ventas, inventario y planilla, el servidor que los aloja y su base de datos, en las tres sucursales, con transacciones y registros del 1 de enero al 30 de septiembre. No incluye la red wifi de clientes, el sitio web ni el proyecto del nuevo sistema de inventario en la nube, que se tratarán en trabajos separados.

### 4. Criterios

Los criterios son lo que "debería ser": la vara con la que se mide. Sin criterios no hay hallazgos (tema 04).

De dónde salen, en orden de preferencia:

1. Leyes y regulaciones que aplican.
2. Contratos.
3. Políticas y procedimientos de la propia empresa.
4. Marcos reconocidos (NIST, CIS, COBIT, ISO), cuando la empresa no tiene políticas o para complementarlas.
5. Buenas prácticas razonables, explicadas.

Cuando la empresa no tiene políticas, el auditor propone criterios de un marco reconocido y los acuerda con la gerencia antes de empezar. Si no, el auditado puede responder al informe "nadie nos dijo que había que hacer eso", y tendría razón.

Ejemplo de tabla de criterios:

| Objetivo | Criterio | Fuente |
|---|---|---|
| Accesos | Todo acceso se otorga con solicitud aprobada por el jefe del área | Política de seguridad de la empresa, sección 4 |
| Accesos | Las cuentas de personas que salen se desactivan a más tardar el día de su salida | Política de la empresa; CIS Control 5 (gestión de cuentas) |
| Accesos | Los accesos se revisan al menos dos veces al año | CIS Control 6; NIST SP 800 53, control de cuentas (AC 2) |
| Respaldos | Respaldo diario de las bases críticas, una copia fuera del sitio | Procedimiento de TI; CIS Control 11 |
| Respaldos | Prueba de restauración al menos dos veces al año | CIS Control 11; NIST SP 800 34 |

### 5. Evaluación preliminar de riesgos

No todo se revisa con la misma profundidad. El auditor identifica qué puede salir mal en cada objetivo, cuánto daño haría y qué tan probable es, y pone más pruebas donde el riesgo es mayor. El tema 05 explica riesgos y controles a fondo; en el plan se resume así:

| Riesgo | Impacto | Probabilidad | Nivel | Control esperado | Enfoque |
|---|---|---|---|---|---|
| Exempleados con acceso activo | Alto | Alta (ya pasó) | Alto | Baja el día de salida | Revisar el 100 % de las salidas del período |
| Usuarios con más permisos de los que necesitan | Alto | Media | Alto | Revisión periódica de permisos | Muestra de usuarios por perfil |
| Cuentas genéricas compartidas | Medio | Media | Medio | Prohibición y cuentas nominales | Revisar la lista completa de usuarios |
| Respaldo que no se puede restaurar | Alto | Media | Alto | Pruebas de restauración | Presenciar una restauración |
| Respaldo solo en el mismo servidor | Alto | Media | Alto | Copia fuera del sitio | Inspección y entrevista |

### 6. Enfoque y técnicas

Para cada objetivo se dice cómo se va a obtener la evidencia. Las técnicas se explican en el tema 04: entrevista, revisión documental, observación, inspección, reejecución, prueba de recorrido, análisis de datos. Un buen plan combina varias, porque una entrevista sola es evidencia débil.

También se decide si se prueba el diseño del control (si está bien pensado), su implementación (si existe) y su eficacia operativa durante el período (si funcionó siempre, no solo el día de la visita).

### 7. Programa de trabajo

Es el corazón del plan: la lista de procedimientos concretos que se van a ejecutar, cada uno con su objetivo, quién lo hace y dónde va a quedar la evidencia. Cuando alguien del equipo no sabe qué hacer, abre el programa.

Un procedimiento bien escrito dice qué hacer con suficiente detalle para que otro auditor lo pueda repetir:

| Ref. | Procedimiento | Técnica | Responsable | Papel de trabajo |
|---|---|---|---|---|
| A.1 | Obtener de Recursos Humanos la lista de personas que salieron de la empresa entre el 1 de enero y el 30 de septiembre, con su fecha de salida | Revisión documental | Auditor 1 | PT A.1 |
| A.2 | Obtener de TI la lista de usuarios de ventas e inventario con su estado y la fecha de su último ingreso, extraída en presencia del auditor | Inspección | Auditor 1 | PT A.2 |
| A.3 | Cruzar A.1 con A.2 e identificar cuentas activas de personas que salieron, y cuentas usadas después de la fecha de salida | Análisis de datos | Auditor 2 | PT A.3 |
| A.4 | Para una muestra de 15 altas del período, verificar que exista una solicitud aprobada por el jefe del área antes de la fecha de alta | Inspección | Auditor 2 | PT A.4 |

Lo de "extraída en presencia del auditor" no es un detalle: si TI manda la lista por correo, no sabés si está completa o si alguien quitó algo. El tema 04 explica por qué.

### 8. Equipo, independencia y recursos

1. Quién participa y con qué rol: auditor a cargo, auditores, especialista técnico si hace falta.
2. Declaración de independencia: que nadie del equipo haya tenido responsabilidad sobre lo que se audita en el período, ni tenga conflictos de interés (tema 07).
3. Lo que se necesita del auditado: un enlace (contacto), accesos de solo lectura, una sala, tiempo de las personas para entrevistas.
4. Herramientas: hoja de cálculo, una herramienta de consultas SQL de solo lectura, etc.

### 9. Cronograma

Por semanas, con hitos. Un ejemplo para una auditoría de cuatro semanas:

| Semana | Actividades | Hito |
|---|---|---|
| 1 | Reunión de apertura, solicitud de información, entrevistas iniciales | Información recibida |
| 2 y 3 | Ejecución del programa de trabajo | Papeles de trabajo completos |
| 4, primera mitad | Validación de hallazgos con los responsables, borrador del informe | Borrador entregado |
| 4, segunda mitad | Respuesta de la gerencia, reunión de cierre, informe final | Informe final |

Siempre se deja margen. La información casi nunca llega a tiempo.

### 10. Comunicación con el auditado

1. Carta o memorando de inicio: a quién va dirigida la auditoría, objetivo, alcance, período, equipo, fechas, qué se va a necesitar y a quién se le va a informar.
2. Reunión de apertura: se explica todo lo anterior a los responsables y se resuelven dudas. Se acuerda un contacto.
3. Solicitud de información: una lista numerada de documentos y datos, con fecha de entrega.
4. Durante el trabajo: avisar pronto si aparece algo grave, no esperar al informe.

### 11. Limitaciones y supuestos

Se escribe lo que puede afectar la conclusión: "la auditoría se basa en muestras", "el sistema de planilla no guarda registros de cambios anteriores a junio, por lo que el período revisado para ese sistema es de junio a septiembre". Si aparece una limitación nueva durante el trabajo, se documenta y se refleja en el informe.

## La solicitud de información, un ejemplo

> 1. Organigrama de TI vigente.
> 2. Inventario de sistemas y servidores.
> 3. Políticas o procedimientos escritos de accesos, respaldos y cambios.
> 4. Lista de empleados que ingresaron y salieron entre el 1 de enero y el 30 de septiembre, con fechas (Recursos Humanos).
> 5. Acceso de solo lectura a la consola de usuarios de ventas e inventario, o una sesión para extraer la lista en presencia del auditor.
> 6. Registros del software de respaldos de los últimos 3 meses.
> 7. Evidencia de las pruebas de restauración realizadas en el período, si existen.
>
> Fecha de entrega: viernes de la semana 1. Contacto: jefe de TI.

## Caso resuelto: armar el plan paso a paso

Con el pedido de la gerencia del tema 01, el plan completo se arma así:

1. Conocimiento: se escribe el párrafo de arriba después de dos entrevistas y la lectura del inventario de sistemas.
2. Objetivo general: evaluar los controles generales de TI sobre los sistemas de ventas, inventario y planilla. Objetivos específicos: accesos, respaldos y restauración, y cambios a programas.
3. Alcance: el de la sección 3.
4. Criterios: como la empresa tiene una política de seguridad corta pero no tiene procedimiento de respaldos ni de cambios, se acuerdan con la gerencia CIS Controls 5, 6 y 11 y los controles de NIST SP 800 53 de gestión de cuentas (AC 2), respaldo (CP 9) y control de cambios (CM 3) como referencia.
5. Riesgos: la tabla de la sección 5, más los de cambios.
6. Programa: procedimientos A (accesos), B (respaldos) y C (cambios).
7. Equipo: una auditora a cargo y un auditor, ninguno trabajó en TI de la empresa.
8. Cronograma: cuatro semanas.

El resultado está escrito completo en [`caso_resuelto/01_plan_de_auditoria.md`](../caso_resuelto/01_plan_de_auditoria.md).

## Errores comunes

1. Objetivos vagos que no se pueden contestar.
2. Alcance sin período o sin exclusiones.
3. Empezar a auditar sin criterios acordados.
4. Programa con procedimientos como "revisar los accesos", que no dicen qué hacer.
5. Dedicar el mismo esfuerzo a todo, sin mirar el riesgo.
6. Confiar en información que entrega el auditado sin saber cómo se obtuvo.
7. Cronograma sin margen.
8. No escribir las limitaciones.

## Preguntas de repaso

1. ¿Qué diferencia hay entre el plan anual y el plan de una auditoría?
2. ¿Por qué el conocimiento de la entidad va primero?
3. Escribí un objetivo bien formulado para una auditoría de la red wifi de una empresa.
4. ¿Por qué hay que escribir lo que queda fuera del alcance?
5. ¿Qué hace el auditor si la empresa no tiene políticas escritas?
6. ¿Cómo usa el auditor la evaluación de riesgos para decidir cuánto probar?
7. ¿Qué tiene que tener un procedimiento del programa de trabajo para que otro lo pueda repetir?
8. ¿Qué va en la carta de inicio y para qué sirve la reunión de apertura?

## Fuentes

1. [Normas del IIA](https://www.theiia.org/en/standards/) (en), sobre planificación de los trabajos
2. [NIST SP 800 53A rev. 5](https://csrc.nist.gov/pubs/sp/800/53/a/r5/final) (en): cada control trae objetivos de evaluación y métodos (examinar, entrevistar, probar) que sirven para escribir procedimientos
3. [NIST SP 800 53 rev. 5](https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final) (en), catálogo de controles (AC 2, CP 9, CM 3 y los demás)
4. [Lista de CIS Controls](https://www.cisecurity.org/controls/cis-controls-list) (en)
