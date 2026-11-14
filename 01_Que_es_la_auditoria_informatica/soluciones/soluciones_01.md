# Tema 01. Soluciones

## Ejercicio 1

1. Control interno (lo hace la primera línea como parte de su trabajo).
2. Auditoría (externa).
3. Consultoría.
4. Control interno.
5. Soporte.
6. Auditoría (interna): evalúa si el control del punto 4 funciona.

## Ejercicio 2

1. Opinión. Le falta el criterio (¿débiles comparadas con qué?) y la evidencia (¿cómo lo comprobaste?).
2. Hallazgo bien planteado: tiene criterio (la política) y condición comprobable (el sistema acepta 6). Le faltaría la evidencia en los papeles de trabajo, la causa y el efecto, pero la base es correcta.
3. Opinión. Lo que importa no es cómo se ve sino, por ejemplo, si el fabricante todavía da soporte y actualizaciones de seguridad, contra una política o buena práctica.
4. Opinión sobre personas. Se convierte en hallazgo si se compara un hecho con un criterio: "no existe un procedimiento escrito de respaldos y en los últimos 12 meses no se hizo ninguna prueba de restauración, contra lo que pide la política X".

## Ejercicio 3

| Persona | Línea |
|---|---|
| Gerente de TI | Primera |
| Oficial de seguridad | Segunda |
| Jefe de auditoría interna | Tercera |
| Administrador de base de datos | Primera |
| Encargada de cumplimiento | Segunda |
| Firma de auditoría financiera | Ninguna: es un proveedor externo de aseguramiento, por fuera de las tres líneas |

## Ejercicio 4

Esa persona estaría auditando su propio trabajo: no es independiente y, aunque quiera ser honesta, va a tener puntos ciegos. Además nadie le reportaría a ella las fallas que ella misma causó. Alternativas:

1. Contratar una auditoría externa de TI acotada a los riesgos más importantes.
2. Si existe auditoría interna, que la haga esa área, aunque tenga que pedir apoyo técnico puntual (un especialista externo).

El técnico de TI participa como auditado: entrega información y explica, pero no evalúa.

## Ejercicio 5

1. Gestión de cambios. ¿Existe un procedimiento que exija aprobación y pruebas antes de pasar a producción? ¿Quién tiene permiso para modificar directamente en producción?
2. Continuidad (y operaciones). ¿Existe un plan de recuperación con tiempos objetivo? ¿Cuándo se probó por última vez la restauración de planilla?
3. Proveedores y nube. ¿El contrato define disponibilidad, respaldo y qué pasa con los datos al terminar? ¿La empresa revisa algún informe independiente sobre los controles del proveedor?

## Ejercicio 6

Porque los números que audita salen del sistema. Si cualquiera puede entrar y cambiar ventas o precios, o si quedan usuarios de personas que ya se fueron, el auditor financiero no puede confiar en que los reportes reflejen lo que pasó. Si los controles de acceso funcionan, puede apoyarse en ellos y hacer menos pruebas sobre los datos; si no funcionan, tiene que revisar mucho más.

## Ejercicio 7

Respuesta modelo: "La auditoría revisa una parte de la operación durante un período, usando muestras, y compara lo que encuentra contra criterios. Eso da una confianza fundada en que los controles funcionan, pero no una certeza total: una muestra puede no incluir justo el caso con problema, y alguien que quiere esconder algo a propósito puede lograrlo por un tiempo. Por eso decimos seguridad razonable. Que no hayamos encontrado problemas quiere decir que, con lo que revisamos, los controles funcionaron; no que sea imposible que algo falle."

## Ejercicio 8

Preguntas para acotar: ¿qué lo motiva (un incidente, un regulador, un auditor financiero)? ¿Qué sistemas son críticos para el negocio? ¿Qué le preocupa más? ¿Hubo auditorías antes y qué encontraron? ¿Qué regulaciones aplican a la cooperativa? ¿Quién va a recibir el informe?

Propuesta: en dos semanas no se puede auditar todo con profundidad. Proponer una auditoría acotada a dos o tres áreas de más riesgo (por ejemplo accesos al sistema de ahorros y préstamos, respaldos y continuidad, y cambios a programas), con un plan escrito, y dejar el resto en un plan anual de auditoría basado en riesgos.

## Ejercicio 9

Ejemplo con NIST CSF: lo publica el NIST de Estados Unidos; sirve para que cualquier organización gestione su riesgo de ciberseguridad; la versión 2.0 se organiza en seis funciones (gobernar, identificar, proteger, detectar, responder y recuperar) que se parten en categorías y subcategorías con resultados esperados; sirve como criterio porque es público, gratuito, reconocido y está escrito en términos de resultados que se pueden comprobar, sin exigir una tecnología concreta.

## Ejercicio 10

Ejemplo con un sistema de matrícula:

| Riesgo | Control esperado | Cómo lo comprobaría |
|---|---|---|
| Alguien cambia notas sin autorización | Solo docentes asignados pueden registrar notas, con registro de quién cambió qué | Revisar la lista de usuarios con ese permiso contra la asignación de cursos; revisar el registro de cambios de una muestra de notas |
| El sistema se cae en el día de matrícula | Capacidad probada y plan de contingencia | Pedir los resultados de las pruebas de carga y el historial de caídas |
| Datos personales expuestos | Acceso cifrado y permisos mínimos | Verificar que use HTTPS, revisar quién puede exportar listas de estudiantes |
