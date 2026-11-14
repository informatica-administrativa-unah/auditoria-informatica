# 07. Ética del auditor

Un auditor informático tiene acceso a lo más sensible de una organización: planillas con salarios, datos de clientes, contraseñas de administrador, debilidades que un atacante pagaría por conocer. Y su trabajo solo vale si la gente le cree. Por eso la ética no es un tema de relleno al final del curso: es la condición para que todo lo anterior sirva. Un informe técnicamente perfecto escrito por alguien que no es independiente, o que filtró información del cliente, no vale nada.

En este tema vas a ver los principios, las amenazas que los ponen en riesgo y cómo razonar los dilemas que de verdad aparecen en el trabajo. Los colegios profesionales y las asociaciones (el IIA, ISACA, la federación internacional de contadores) tienen códigos de ética escritos; aquí los explicamos con nuestras palabras y al final están los enlaces para leerlos completos.

## Los principios

### Integridad

Ser honesto y directo en todo lo que se hace y se dice. En la práctica:

1. No escribir en un informe algo que sabés que es falso, ni omitir algo importante para que el resultado se vea mejor o peor.
2. No firmar trabajo que no hiciste o que no revisaste.
3. Reconocer los errores propios: si descubrís después del informe que un hallazgo estaba mal, lo decís.

### Objetividad

Formar las conclusiones con base en la evidencia, sin dejar que influyan intereses, presiones o simpatías. El auditor puede tener una hipótesis, pero la abandona si la evidencia no la sostiene.

### Independencia

Es la condición que permite la objetividad. Tiene dos caras:

1. Independencia de hecho: en la mente del auditor, de verdad no hay nada que afecte su juicio.
2. Independencia aparente: que un tercero razonable, viendo la situación, no tenga motivos para dudar. Aunque el auditor sea objetivo, si audita el sistema que diseñó su hermano, nadie le va a creer.

### Confidencialidad

Lo que el auditor conoce en su trabajo no se usa ni se comparte fuera de él, salvo que la ley lo obligue o el cliente lo autorice. Esto incluye:

1. No comentar hallazgos con personas que no deben saberlos, ni dentro ni fuera de la organización.
2. No usar la información para beneficio propio (por ejemplo, saber que una empresa tiene problemas y aprovecharlo).
3. Proteger los papeles de trabajo: cifrados, con acceso limitado, borrados de forma segura cuando se cumple el plazo de conservación.
4. Pedir solo los datos que se necesitan. Si para probar un control alcanza con los números de empleado, no hace falta pedir salarios ni datos personales.

### Competencia

Aceptar solo trabajos que se pueden hacer bien, con los conocimientos necesarios, y mantenerse actualizado. Si una auditoría necesita revisar la configuración de un firewall y el auditor no sabe hacerlo, pide apoyo de un especialista y lo dice, en lugar de improvisar.

### Comportamiento profesional

Cumplir las leyes, no desprestigiar la profesión, tratar con respeto al auditado. Y algo específico de TI: no hacer pruebas técnicas sin autorización. Un escaneo de puertos o una prueba de contraseñas en sistemas ajenos, sin permiso escrito, puede ser un delito aunque la intención sea buena.

## Las amenazas a la independencia

Es más fácil reconocer los problemas si se agrupan por tipo. Los códigos profesionales usan una clasificación parecida a esta:

| Amenaza | Qué es | Ejemplo en TI |
|---|---|---|
| Autorrevisión | Auditar tu propio trabajo | Auditar los controles de acceso que vos mismo configuraste como consultor el año pasado |
| Interés propio | Ganar o perder algo según el resultado | Tener acciones del proveedor del sistema que se audita; que tus honorarios dependan de "no encontrar problemas" |
| Familiaridad | Relación cercana con el auditado | Auditar el área donde trabaja tu pareja o un amigo cercano; muchos años auditando al mismo cliente |
| Intimidación | Presión para cambiar conclusiones | El gerente insinúa que el contrato no se renueva si el informe sale "negativo" |
| Defensa | Tomar partido por el auditado | Representar al cliente ante un regulador y después auditar el mismo tema |

### Salvaguardas

Cuando aparece una amenaza, se evalúa si se puede reducir a un nivel aceptable con alguna salvaguarda, y si no se puede, se renuncia a esa parte del trabajo:

1. Declarar la situación por escrito a quien dirige la auditoría.
2. Quitar a la persona de esa parte del trabajo.
3. Que otro auditor revise lo que hizo.
4. Rotar auditores cada cierto tiempo con el mismo cliente.
5. Que la función de auditoría reporte a la junta o a un comité, no a la gerencia que audita.
6. Rechazar regalos o favores más allá de lo simbólico.

## Ética en las pruebas técnicas

La auditoría informática tiene riesgos que otras auditorías no tienen:

1. Autorización escrita antes de cualquier prueba técnica: qué sistemas, qué pruebas, en qué horario, quién autoriza y a quién avisar si algo sale mal.
2. Solo lectura siempre que se pueda. El auditor no modifica datos ni configuraciones de producción.
3. No causar daño: una prueba que puede tumbar un sistema se hace fuera del horario de operación o en un ambiente de prueba.
4. Si en una prueba accedés a información que no necesitabas (por ejemplo, correos personales en un servidor), no la leés ni la copiás, y lo anotás.
5. Las herramientas y scripts que uses tienen que ser conocidos y de fuentes oficiales. Correr programas desconocidos en la red de un cliente es un riesgo para él.

## Cómo razonar un dilema

Los dilemas reales casi nunca son "robar o no robar". Son situaciones grises, con presión y poco tiempo. Un método en cinco pasos ayuda:

1. ¿Cuáles son los hechos? Separá lo que sabés de lo que suponés.
2. ¿Qué principios están en juego?
3. ¿A quién afecta cada opción? A la organización, al auditado, a terceros, a vos.
4. ¿Qué dicen las normas o el código, y la política de tu organización?
5. Si contaras lo que hiciste en una reunión con tu jefe, el cliente y un periodista presentes, ¿te sentirías cómodo?

Y una regla práctica: cuando dudes, consultá y documentá. Hablar con quien dirige la auditoría antes de actuar casi siempre es la respuesta correcta.

### Caso resuelto 1: la presión del gerente

Durante la auditoría de Comercial El Guayabo, la gerente administrativa te dice en confianza que el hallazgo de respaldos "va a hacer quedar mal al jefe de TI, que es muy buena persona y tiene mucho trabajo", y te pide bajarlo de alto a medio.

1. Hechos: el hallazgo está validado con evidencia; la prueba de restauración falló.
2. Principios: objetividad, integridad.
3. Afectados: si se baja el nivel, la dirección no le da la prioridad que necesita y la empresa sigue expuesta. El jefe de TI quizá queda mejor hoy y peor el día del incendio.
4. Normas: el nivel se asigna con la escala del informe, no por consideraciones personales.
5. Respuesta: explicar con respeto que el nivel sale de los criterios y la evidencia; aclarar que el informe habla del proceso, no de la persona, y que la causa identificada es la falta de procedimiento y de recursos, no un descuido individual. Si la presión sigue, se informa a quien dirige la auditoría. El nivel no se cambia.

### Caso resuelto 2: el amigo en la lista

Al cruzar la lista de salidas con la de usuarios, ves que una de las cuentas activas de exempleados es de un excompañero de la universidad, y que tuvo ingresos después de su salida.

1. Hay amenaza de familiaridad.
2. Lo correcto es informar de inmediato a quien dirige la auditoría, documentar el hallazgo con los mismos criterios que los demás y pedir que el análisis de esos ingresos lo haga otra persona.
3. No se le avisa al amigo ni se le pregunta por su cuenta. Eso sería romper la confidencialidad y podría afectar una investigación.

### Caso resuelto 3: el dato que no debía ver

Revisando la configuración del servidor de archivos con autorización, encontrás una carpeta con las evaluaciones de desempeño de todo el personal, abierta para todos los usuarios.

1. No abrís los archivos más allá de lo necesario para confirmar qué son.
2. Lo anotás como hallazgo (permisos excesivos sobre información sensible).
3. Lo comunicás de inmediato al responsable, porque mientras siga abierto cualquier empleado lo puede ver.
4. En el informe describís el problema sin incluir el contenido de las evaluaciones.

## La ética fuera del trabajo

Lo que el auditor publica en redes sociales, comenta en un grupo de amigos o sube a un repositorio también cuenta. Un ejemplo cercano para esta comunidad: no se suben a GitHub configuraciones, listas de usuarios, capturas o informes reales de una empresa donde hiciste práctica, aunque sea "para el portafolio". Si querés mostrar tu trabajo, usá una empresa inventada como Comercial El Guayabo.

## Errores comunes

1. Pensar que basta con ser honesto por dentro e ignorar la independencia aparente.
2. Aceptar un trabajo sobre algo que uno mismo diseñó o implementó.
3. Cambiar el nivel de un hallazgo por presión o simpatía.
4. Pedir más datos de los necesarios, sobre todo datos personales.
5. Hacer pruebas técnicas sin autorización escrita.
6. Comentar hallazgos en el pasillo o en redes.
7. Resolver solo un dilema en lugar de consultar.

## Preguntas de repaso

1. ¿Por qué la ética es condición para que una auditoría tenga valor?
2. Explicá la diferencia entre independencia de hecho y aparente con un ejemplo.
3. Nombrá las cinco amenazas a la independencia con un ejemplo de TI para cada una.
4. ¿Qué salvaguardas se pueden usar si un auditor tiene un familiar en el área auditada?
5. ¿Qué tiene que tener una autorización para hacer pruebas técnicas?
6. ¿Qué hacés si en una prueba ves información que no necesitabas?
7. Aplicá el método de cinco pasos a este dilema: el cliente te ofrece un viaje pagado "como agradecimiento" antes de entregar el informe.
8. ¿Por qué no se deben subir a un repositorio público materiales de una práctica en una empresa real?

## Fuentes

1. [Normas Globales de Auditoría Interna del IIA](https://www.theiia.org/en/standards/2024-standards/global-internal-audit-standards/) (en), que incluyen los principios éticos de integridad, objetividad, competencia y confidencialidad
2. [Código de ética profesional de ISACA](https://www.isaca.org/credentialing/code-of-professional-ethics) (en)
3. [Consejo internacional de normas de ética para contadores (IESBA)](https://www.ethicsboard.org/) (en), donde se publica el código que trata las amenazas y salvaguardas a la independencia
