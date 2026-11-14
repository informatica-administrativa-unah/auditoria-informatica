# 01. Qué es la auditoría informática y para qué sirve

Imaginá que sos el gerente general de Comercial El Guayabo. El sistema de ventas factura millones de lempiras al año, la planilla se paga desde un archivo que genera TI, y los respaldos "se hacen todas las noches", según te dicen. ¿Cómo sabés que eso es cierto? ¿Cómo sabés que nadie puede cambiar un precio sin permiso, que el respaldo de verdad se puede restaurar o que el empleado que renunció en marzo ya no entra al sistema? Lo podés preguntar, pero la persona que te responde es la misma que hace el trabajo. Necesitás a alguien que lo revise con independencia, con un método, y que te diga con evidencia qué funciona y qué no. Eso es una auditoría informática.

## Una definición que se pueda usar

La auditoría informática es un examen independiente y sistemático de los sistemas de información, la tecnología y la forma en que se gestionan, para dar una opinión con base en evidencia sobre si cumplen con criterios definidos: que protejan los activos, que los datos sean íntegros, que la operación sea eficaz y eficiente, y que se cumplan las leyes, contratos y políticas que aplican.

Cada palabra de esa definición está por algo:

1. Examen: se revisa algo que ya existe. El auditor no diseña ni opera el sistema.
2. Independiente: quien audita no puede auditar su propio trabajo ni depender de quien es auditado.
3. Sistemático: sigue un método planeado (tema 03), no es una revisión improvisada.
4. Opinión con base en evidencia: cada conclusión se puede respaldar con algo que se vio, se probó o se obtuvo (tema 04).
5. Criterios: se compara lo que hay contra lo que debería haber. Sin criterio no hay hallazgo, solo opinión personal.

## Para qué sirve

La auditoría informática le da a la dirección de una organización algo que no puede obtener de otra forma: una seguridad razonable, de alguien independiente, sobre cómo funciona su tecnología.

En la práctica sirve para:

1. Proteger activos. Información, equipos, dinero que pasa por sistemas.
2. Asegurar la integridad de la información. Que lo que dice el sistema sea lo que pasó: que las ventas registradas sean ventas reales, completas y correctas.
3. Revisar la eficacia y la eficiencia. Que la tecnología haga lo que la empresa necesita, sin desperdiciar recursos.
4. Comprobar el cumplimiento. Leyes de protección de datos, requisitos fiscales, contratos con clientes o con bancos, políticas internas.
5. Apoyar a la auditoría financiera. Si las cifras de los estados financieros salen de un sistema, el auditor financiero necesita saber si puede confiar en ese sistema.
6. Mejorar. Un buen informe no solo dice qué está mal; recomienda cómo arreglarlo, y eso hace que la organización aprenda.

"Seguridad razonable" quiere decir que no es absoluta. Una auditoría revisa una parte, en un período, con muestras. Puede no detectar un fraude bien escondido. Lo que da es una confianza fundada, no una garantía.

## Lo que no es

Hay cuatro confusiones frecuentes:

| No es | Por qué |
|---|---|
| Soporte técnico o consultoría | El consultor diseña e implementa soluciones. El auditor evalúa; si diseña lo que después audita, pierde su independencia |
| Control interno | El control interno son las medidas que la propia organización pone (contraseñas, aprobaciones, respaldos). La auditoría evalúa si esos controles existen y funcionan |
| Una búsqueda de culpables | Se buscan causas y mejoras. Si aparece un posible fraude, se sigue un proceso aparte (investigación o auditoría forense), con otras reglas |
| Una prueba de penetración | La prueba de penetración intenta entrar a los sistemas como lo haría un atacante. Puede ser una técnica dentro de una auditoría de seguridad, pero la auditoría es más amplia: revisa también procesos, documentación y gestión |

## Quién la hace: interna y externa

1. Auditoría interna: la hace personal de la propia organización, que reporta a un nivel alto (normalmente un comité de auditoría o la junta directiva), no a TI. Conoce bien la empresa y puede trabajar todo el año.
2. Auditoría externa: la hace una firma o un profesional de afuera, contratado. Su independencia es mayor y su opinión suele tener más peso ante terceros (bancos, reguladores). Las auditorías financieras externas casi siempre incluyen una revisión de los controles generales de TI.
3. En el sector público hondureño también existen las auditorías que hace el ente de control del Estado sobre las instituciones públicas. Se rigen por sus propias normas.

El tema 02 profundiza en los tipos.

## Las tres líneas: dónde encaja la auditoría

Un modelo muy usado para explicar quién hace qué con los riesgos es el de las tres líneas, del Instituto de Auditores Internos (IIA):

1. Primera línea: quienes operan y son dueños de los riesgos día a día. En TI, el administrador de sistemas que da y quita accesos, el que configura los respaldos.
2. Segunda línea: quienes ayudan a gestionar el riesgo y vigilan: el oficial de seguridad de la información, el área de cumplimiento, el encargado de riesgos.
3. Tercera línea: la auditoría interna, que da una evaluación independiente sobre cómo trabajan las dos primeras.

Por encima está el órgano de gobierno (la junta directiva) y por fuera, los auditores externos y los reguladores.

## Qué se audita en TI

Una forma de ordenar el universo de cosas auditables:

| Área | Preguntas típicas |
|---|---|
| Gobierno de TI | ¿TI apoya los objetivos del negocio? ¿Hay un plan, presupuesto, políticas y responsables? |
| Seguridad de la información | ¿Quién puede entrar a qué? ¿Se protegen los datos? ¿Se detectan y atienden los incidentes? |
| Gestión de accesos | ¿Se dan los accesos con autorización? ¿Se quitan al salir el empleado? ¿Se revisan? |
| Gestión de cambios | ¿Los cambios a programas y configuraciones se aprueban, prueban y documentan? |
| Operaciones | ¿Se hacen y prueban los respaldos? ¿Se vigila que los procesos programados terminen bien? |
| Continuidad | ¿Hay un plan si se cae el centro de datos? ¿Se probó? |
| Aplicaciones | ¿Los datos que entran son válidos, se procesan completos y correctos, y la salida es confiable? |
| Infraestructura y redes | ¿Los equipos están configurados de forma segura y actualizados? |
| Proveedores y nube | ¿Lo que hace un tercero por la empresa está controlado y en el contrato? |
| Proyectos y adquisiciones | ¿Un sistema nuevo se compra o desarrolla con control de costos, requisitos y pruebas? |

Los cuatro primeros, junto con operaciones, se conocen como controles generales de TI: afectan a todos los sistemas. Los controles de aplicación son los propios de cada sistema. El tema 05 los trata a fondo.

## Los marcos de referencia

El auditor necesita criterios contra los cuales comparar. Algunos los pone la propia organización (sus políticas) y otros vienen de marcos reconocidos. Los más usados, y los que vas a escuchar en la carrera:

| Marco | De quién | Para qué se usa | Acceso |
|---|---|---|---|
| COBIT | ISACA | Gobierno y gestión de TI completa, con objetivos de control | Resumen público, el marco completo es de ISACA |
| Normas Globales de Auditoría Interna | IIA | Cómo debe trabajar una función de auditoría interna | Publicadas por el IIA |
| ISO/IEC 27001 y 27002 | ISO | Sistema de gestión de seguridad de la información y sus controles | Normas pagadas; en el repo de ciberseguridad explicamos su estructura con palabras propias |
| NIST SP 800 53 y 800 53A | NIST, Estados Unidos | Catálogo de controles de seguridad y cómo evaluarlos | Gratis y público |
| NIST Cybersecurity Framework 2.0 | NIST | Marco de alto nivel para gestionar el riesgo de ciberseguridad | Gratis y público |
| CIS Controls | Center for Internet Security | Lista priorizada de controles de seguridad prácticos | Gratis con registro |

En este repo usamos sobre todo los marcos públicos (NIST y CIS) para que puedas leer la fuente original. Cuando un trabajo o una empresa te pida COBIT o ISO, la lógica de auditoría es la misma; cambia el catálogo de criterios.

## El proceso en una página

Toda auditoría sigue cuatro fases, que son los temas 03 a 06 de este repo:

1. Planeación: entender la organización, definir objetivo, alcance y criterios, evaluar riesgos y armar el programa de trabajo.
2. Ejecución: aplicar las pruebas, reunir evidencia y documentarla en papeles de trabajo.
3. Informe: comunicar los hallazgos, con su causa, efecto y recomendación, y la respuesta de la gerencia.
4. Seguimiento: verificar que lo que se acordó corregir se corrigió.

### Caso resuelto: el pedido de la gerencia de Comercial El Guayabo

La gerencia general pide "una auditoría de TI" porque en el último año pasaron tres cosas: se perdió un día de ventas de La Ceiba cuando falló un disco, un exempleado de bodega siguió entrando al sistema de inventario dos meses después de renunciar, y el auditor financiero externo dijo que no puede confiar en los reportes del sistema sin revisar sus controles.

¿Qué haría un auditor con ese pedido?

1. Aclarar el objetivo. "Una auditoría de TI" es demasiado amplio. Con lo que pasó, los objetivos razonables son: evaluar la gestión de accesos a los sistemas de ventas e inventario, evaluar los respaldos y su restauración, y evaluar los controles generales de TI que le interesan al auditor financiero.
2. Definir el alcance: sistemas de ventas, inventario y planilla; las tres sucursales; el período de enero a septiembre del año en curso.
3. Elegir criterios: las políticas internas de la empresa (si existen) y, como referencia, los controles de NIST SP 800 53 sobre control de acceso y respaldos, y los CIS Controls 5, 6 y 11 (cuentas, accesos y recuperación de datos).
4. Confirmar la independencia: el auditor no puede ser el mismo técnico que administra los accesos.
5. Escribir todo eso en un plan, que es lo que vas a hacer en el tema 03.

El caso completo, ya resuelto, está en [`caso_resuelto/`](../caso_resuelto/).

## Errores comunes

1. Creer que auditar es "revisar que todo esté bien". Es comparar contra criterios y respaldar cada conclusión con evidencia.
2. Auditar sin criterio: "me parece que la contraseña es débil" no es un hallazgo; "la política exige 12 caracteres y el sistema acepta 6" sí lo es.
3. Mezclar papeles: el auditor que también arregla lo que encontró pierde la independencia para auditarlo después.
4. Querer abarcar todo. Una auditoría sin alcance claro no termina nunca o termina superficial.
5. Confundir seguridad razonable con garantía.
6. Ver al auditado como enemigo. La auditoría funciona mejor cuando el área auditada entiende que el objetivo es mejorar.

## Preguntas de repaso

1. Explicá con tus palabras la definición de auditoría informática y por qué importa cada una de sus cinco partes.
2. ¿Qué diferencia hay entre control interno y auditoría?
3. ¿Por qué un consultor que implementó un sistema no debería auditarlo?
4. Dá dos ventajas de la auditoría interna y dos de la externa.
5. ¿En cuál de las tres líneas está un oficial de seguridad de la información? ¿Y el auditor interno?
6. ¿Qué son los controles generales de TI y por qué le interesan al auditor financiero?
7. Nombrá dos marcos públicos que se pueden usar como criterio y para qué sirve cada uno.
8. ¿Qué quiere decir "seguridad razonable"? ¿Por qué no es absoluta?

## Fuentes

1. [Normas del Instituto de Auditores Internos (IIA)](https://www.theiia.org/en/standards/) (en)
2. [COBIT, de ISACA](https://www.isaca.org/resources/cobit) (en), página de presentación del marco
3. [NIST SP 800 53 rev. 5, controles de seguridad y privacidad](https://csrc.nist.gov/pubs/sp/800/53/r5/upd1/final) (en)
4. [NIST SP 800 53A rev. 5, cómo evaluar esos controles](https://csrc.nist.gov/pubs/sp/800/53/a/r5/final) (en)
5. [NIST Cybersecurity Framework](https://www.nist.gov/cyberframework) (en)
6. [CIS Controls v8.1](https://www.cisecurity.org/controls/v8-1) (en)
