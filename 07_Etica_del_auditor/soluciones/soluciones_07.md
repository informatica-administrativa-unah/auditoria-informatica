# Tema 07. Soluciones

Los dilemas tienen más de una respuesta razonable. Lo que se evalúa es el razonamiento.

## Ejercicio 1

1. Integridad. 2. Confidencialidad. 3. Competencia. 4. Objetividad.

## Ejercicio 2

1. Autorrevisión. Salvaguarda: no aceptar la auditoría, o hacerla con un equipo totalmente distinto y declararlo; lo más sano es que la haga otra firma.
2. Familiaridad. Salvaguarda: rotar al auditor a cargo.
3. Interés propio (y presión). No hay salvaguarda razonable: los honorarios no pueden depender del resultado. Se rechaza esa condición.
4. Intimidación y falta de independencia organizacional. Salvaguarda: que la auditoría interna reporte a la junta o a un comité de auditoría.

## Ejercicio 3

> Autorización de prueba técnica
>
> Organización: Comercial El Guayabo. Autoriza: [Gerente General], con conocimiento del Jefe de TI.
> Prueba: escaneo de puertos TCP de los servidores 192.168.20.10 y 192.168.20.30, desde una laptop del equipo de auditoría conectada a la VLAN de administración.
> Herramienta: [nombre y versión de una herramienta conocida y de su sitio oficial].
> Fecha y horario: sábado [fecha], de 8:00 a 12:00, fuera del horario de mayor venta.
> Lo que no se hará: no se intentará explotar ninguna falla, no se probarán contraseñas, no se modificará nada.
> Contacto en caso de problema: Jefe de TI, teléfono [número], disponible durante la prueba.
> Manejo de resultados: se guardan cifrados en los papeles de trabajo y se borran según la política de conservación.
> Firmas y fecha.

## Ejercicio 4

Hechos: el auditor sabe hacerlo y la empresa lo necesita. Principio en juego: independencia (autorrevisión). Si lo configurás, después no podés evaluar objetivamente esa misma copia en el seguimiento, y la responsabilidad de la operación pasa a ser tuya. Respuesta: no lo configurás. Podés recomendar qué debe cumplir la solución (en el informe), y TI la implementa o contrata a alguien. Si la empresa insiste, se consulta con quien dirige la auditoría y, si se acepta hacerlo, otro auditor hace el seguimiento de ese hallazgo.

## Ejercicio 5

Hay amenaza de interés propio (podrías haber encontrado hallazgos para generar trabajo) y de autorrevisión en el futuro (si después auditás lo que corregiste). Respuesta razonable: declarar la situación, no aceptarlo mientras la auditoría no esté cerrada, y si se acepta después, no volver a auditar esa área. Muchas firmas tienen políticas que lo prohíben directamente para el mismo cliente; hay que revisarlas.

## Ejercicio 6

Hay una amenaza de familiaridad para tu compañero. Lo correcto: informar a quien dirige la auditoría antes de que tu compañero se entere, para que lo saquen de esa parte del trabajo. No se lo comentás a él. El patrón se documenta como cualquier otro, sin conclusiones sobre la persona, y si hay indicios de fraude se sigue el procedimiento del tema 02 (comunicar, preservar evidencia, investigación aparte).

## Ejercicio 7

No se entrega. Las contraseñas descubiertas en una prueba se tratan como información confidencial que no debería existir fuera del sistema; entregarlas crea un riesgo nuevo. Lo correcto: informar cuántas contraseñas son débiles y qué usuarios afecta (en un anexo restringido), pedir que se cambien de inmediato, y borrar de forma segura los resultados que contengan contraseñas, documentando que se borraron. La gerencia no las necesita para nada legítimo.

## Ejercicio 8

No se confirma ni se niega nada. La información de una auditoría es confidencial y solo se comparte con quien el cliente autoriza o la ley obliga; una "confirmación sin nombres" igual revela información. Se responde con cortesía que no se puede comentar y se informa a quien dirige la auditoría y al cliente del contacto, si la política lo indica.

## Ejercicio 9

No se puede subir: configuraciones, direcciones, nombres de equipos, usuarios, capturas, diagramas reales ni el informe, aunque se quite el nombre de la cooperativa, porque los detalles técnicos la pueden identificar y le muestran sus debilidades a cualquiera. También el trabajo puede pertenecer a la cooperativa según el convenio de práctica. Sí se puede: describir en el portafolio qué tipo de trabajo hiciste y qué aprendiste, en términos generales, y rehacer el ejercicio completo sobre una empresa inventada (como Comercial El Guayabo) con datos inventados. Si querés mencionar a la cooperativa, pedí permiso por escrito.

## Ejercicio 10

Ejemplo:

1. Solo auditamos empresas inventadas o con permiso escrito del responsable, porque probar sistemas ajenos sin permiso puede ser delito.
2. Nunca subimos datos reales de personas o empresas al repositorio, porque una vez publicados no se pueden recuperar.
3. Pedimos y guardamos solo la información que necesitamos, porque cada dato que guardamos es uno que podemos perder.
4. Si una práctica nos pone frente a algo grave (un posible fraude, una filtración), avisamos al docente o al responsable y no investigamos por nuestra cuenta, porque podemos dañar la evidencia o a personas inocentes.
5. Escribimos hallazgos sobre procesos, no sobre personas, porque el objetivo es mejorar, no exhibir a nadie.
