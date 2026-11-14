# 06. Informe y seguimiento

Todo el trabajo de planear y ejecutar se juega en el informe. Una auditoría excelente con un informe confuso no cambia nada: la gerencia no entiende qué pasa, no sabe qué es urgente y archiva el documento. Un buen informe lo lee una gerente ocupada en cinco minutos y sabe qué decidir; lo lee el jefe de TI y sabe exactamente qué corregir.

Y el informe no es el final. Si nadie verifica después que se corrigió lo que se acordó, la auditoría se queda en papel. Por eso este tema cubre las dos cosas.

La plantilla está en [`plantillas/informe_de_hallazgos.md`](../plantillas/informe_de_hallazgos.md) y el informe completo del caso en [`caso_resuelto/03_informe_de_hallazgos.md`](../caso_resuelto/03_informe_de_hallazgos.md).

## Para quién se escribe

Un informe tiene al menos dos lectores con necesidades distintas:

1. La dirección (gerencia general, junta, comité de auditoría): quiere saber en una página qué tan bien está, qué es grave y qué se va a hacer. No va a leer los detalles técnicos.
2. Los responsables de corregir (jefe de TI, RR. HH.): necesitan el detalle de cada hallazgo para actuar.

Por eso el informe se arma de lo general a lo particular: primero un resumen ejecutivo, después los hallazgos completos, y al final los anexos con datos.

## Estructura del informe

| Sección | Qué lleva | Largo típico |
|---|---|---|
| Portada | Título, organización, área auditada, fecha, clasificación de confidencialidad, destinatarios | Media página |
| Resumen ejecutivo | Objetivo en una oración, conclusión general, hallazgos principales por nivel, lo que se acordó | Una página |
| Antecedentes | Por qué se hizo la auditoría | Un párrafo |
| Objetivo, alcance, criterios y metodología | Lo del plan, resumido, incluyendo período y técnicas | Media página |
| Conclusión general | La respuesta al objetivo | Un párrafo |
| Hallazgos | Cada uno con condición, criterio, causa, efecto, recomendación, nivel y respuesta de la gerencia | Media página a una por hallazgo |
| Aspectos positivos | Lo que funciona bien | Unas líneas |
| Limitaciones | Lo que no se pudo revisar y por qué | Unas líneas |
| Anexos | Tablas de datos, lista de personas entrevistadas, detalle de muestras | Lo necesario |

## La conclusión general

Es la respuesta directa a la pregunta del objetivo. Tiene que poder leerse sola. Suele usar una escala, que se define y se explica en el informe:

| Calificación | Significado |
|---|---|
| Satisfactorio | Los controles están bien diseñados y funcionaron; solo hay hallazgos bajos |
| Necesita mejoras | Hay deficiencias que hay que corregir, pero el riesgo está contenido |
| Insatisfactorio | Hay deficiencias graves; el riesgo no está controlado |

Ejemplo:

> Los controles generales de TI sobre los sistemas de ventas, inventario y planilla necesitan mejoras importantes. Las altas de usuarios se autorizan de forma adecuada, pero las bajas no son oportunas y nunca se revisan los permisos; los respaldos no permiten asegurar la recuperación de la información, y los cambios a programas se aprueban, aunque no siempre antes de pasar a producción. Calificación: insatisfactorio en respaldos, necesita mejoras en accesos y en cambios.

## Cómo se redacta un hallazgo en el informe

El tema 04 explicó los cinco atributos. En el informe se agregan tres cosas: el nivel, la respuesta de la gerencia (con responsable y fecha) y un título que diga el problema.

### El título

Un buen título dice el problema, no el tema:

| Mal | Bien |
|---|---|
| Accesos | Exempleados conservan acceso al sistema de inventario |
| Respaldos | Los respaldos no garantizan la recuperación de la información |

### El estilo

1. Frases cortas, voz activa, verbos concretos.
2. Hechos con números: "3 de 9", "7 de 92 días".
3. Nada de adjetivos que juzguen a personas: el informe habla de procesos y controles. "El técnico es descuidado" no va; "no existe una revisión diaria de los resultados" sí.
4. Sin palabras técnicas que el lector no conoce, o explicadas la primera vez.
5. Sin datos que no necesita el lector: el nombre de la cuenta afectada sí, la contraseña o datos personales no.

### Caso resuelto 1: reescribir un hallazgo mal escrito

Versión de un auditor apurado:

> Se verificó que existen debilidades en la gestión de usuarios ya que algunos usuarios de personas que ya no laboran en la empresa todavía estaban activos lo cual representa un riesgo importante para la seguridad de la información de la organización, por lo que se recomienda mejorar el proceso.

Problemas: no dice cuántos, ni de qué sistema, ni contra qué criterio, ni la causa; el efecto es genérico; la recomendación no dice qué hacer.

Versión corregida:

> Hallazgo 1. Exempleados conservan acceso al sistema de inventario. Nivel: alto.
>
> Condición. De las 9 personas que salieron de la empresa entre enero y septiembre, 3 seguían con usuario activo en el sistema de inventario al 7 de octubre. Uno de esos usuarios registró 4 ingresos después de la salida de su titular.
>
> Criterio. La Política de Seguridad de la Información, sección 4.3, exige desactivar las cuentas el mismo día de la salida.
>
> Causa. Recursos Humanos no tiene un procedimiento para avisar a TI de las salidas, y TI no compara la lista de usuarios con la de personal.
>
> Efecto. Personas ajenas a la empresa pueden consultar y modificar el inventario. Los 4 ingresos posteriores a la salida se reportaron a la Gerencia General para su análisis.
>
> Recomendación. 1) Establecer que RR. HH. notifique a TI cada salida, a más tardar el día anterior, y que TI desactive las cuentas ese día y lo confirme por escrito. 2) Hacer una revisión mensual cruzada de la lista de personal contra los usuarios de todos los sistemas.
>
> Respuesta de la gerencia. De acuerdo. RR. HH. incluirá el aviso a TI en su lista de salida de personal desde el 1 de noviembre (responsable: Encargado de RR. HH.). TI hará la primera revisión cruzada el 15 de noviembre y luego cada mes (responsable: Jefe de TI).

## La respuesta de la gerencia

Cada hallazgo lleva la respuesta del área responsable, que puede ser:

1. De acuerdo, con un plan de acción: qué se va a hacer, quién y para cuándo.
2. De acuerdo parcialmente, explicando qué parte y por qué.
3. En desacuerdo, con sus razones. El auditor no la borra ni la cambia; puede agregar un comentario final si cree que los argumentos no cambian el hallazgo.
4. Riesgo aceptado: la gerencia decide no hacer nada. Tiene que ser alguien con autoridad, por escrito, sabiendo el riesgo.

El auditor no negocia el hallazgo para que la gerencia "lo acepte". Si los hechos están validados, el hallazgo se queda.

## Comunicación del informe

1. Durante la auditoría: lo grave se avisa en el momento. Si encontrás que un exempleado está entrando al sistema, no esperás tres semanas para el informe.
2. Borrador: se entrega a los responsables para que revisen los hechos y den su respuesta en un plazo acordado (por ejemplo cinco días hábiles).
3. Reunión de cierre: se presentan los hallazgos, se escuchan comentarios y se acuerdan los planes de acción.
4. Informe final: se distribuye a quienes se definió en el plan. Es confidencial: describe debilidades de la empresa que un atacante aprovecharía. Se marca así y se comparte solo con quien lo necesita.

## Seguimiento

El seguimiento verifica que los planes de acción se cumplieron y que de verdad resolvieron el problema. Las normas de auditoría interna piden que exista un proceso para esto.

### El registro de seguimiento

| Hallazgo | Nivel | Acción acordada | Responsable | Fecha compromiso | Estado | Evidencia verificada |
|---|---|---|---|---|---|---|
| 1. Exempleados con acceso | Alto | Aviso de RR. HH. a TI en cada salida | Encargado de RR. HH. | 1 de noviembre | Implementado | Lista de salida de personal con el paso nuevo; las 2 salidas de noviembre se desactivaron el mismo día |
| 1. Exempleados con acceso | Alto | Revisión mensual cruzada | Jefe de TI | 15 de noviembre | En proceso | Revisión de noviembre hecha; falta la de diciembre para ver que se sostiene |
| 2. Respaldos | Alto | Copia fuera del sitio | Jefe de TI | 30 de noviembre | No implementado | Se compró el disco, no se ha configurado |

### Estados

1. Implementado: el auditor vio evidencia de que la acción se hizo y funciona. La palabra del responsable no alcanza.
2. En proceso: hay avance verificable, dentro de plazo o con una nueva fecha justificada.
3. No implementado: venció la fecha sin avance suficiente. Se reporta a la dirección.
4. Riesgo aceptado: la dirección decidió no hacerlo, por escrito.
5. Ya no aplica: cambió la situación (por ejemplo, se dejó de usar el sistema).

### Cómo se verifica

Igual que en la ejecución: con evidencia. Si el plan era "revisión mensual de permisos", se piden las revisiones con fecha y quién las hizo, y se prueba una muestra. Si era "copia fuera del sitio", se ve la copia y se presencia una restauración desde ella.

### Caso resuelto 2: un seguimiento con sorpresa

Tres meses después, el jefe de TI informa que el hallazgo de respaldos "ya está resuelto": compró un servicio de respaldo en la nube. El auditor verifica:

1. Inspección de la configuración del servicio: respalda ventas e inventario todas las noches. Bien.
2. Planilla no está incluida: la base se movió a otra carpeta en diciembre y nadie actualizó la tarea. Es la misma causa raíz del hallazgo original: los cambios en las bases no se reflejan en el respaldo.
3. Prueba de restauración presenciada desde la nube: funciona para ventas, tarda 2 horas.

Estado: en proceso. La copia fuera del sitio está implementada, pero la causa (no hay procedimiento ni revisión de que todo esté incluido) sigue. El informe de seguimiento lo dice así, con la nueva fecha que acuerda el jefe de TI. Este caso muestra por qué el seguimiento revisa la causa y no solo la acción.

## Errores comunes

1. Resumen ejecutivo de cuatro páginas o lleno de términos técnicos.
2. Títulos de hallazgos que no dicen el problema.
3. Hallazgos que juzgan a personas.
4. Recomendaciones genéricas ("mejorar el proceso").
5. Cambiar el hallazgo para que la gerencia lo acepte.
6. Esperar al informe para comunicar algo urgente.
7. Dar por implementada una acción por un correo del responsable.
8. Dejar el informe en una carpeta compartida sin clasificar.

## Preguntas de repaso

1. ¿Por qué el informe va de lo general a lo particular?
2. ¿Qué lleva el resumen ejecutivo y qué no?
3. Escribí un buen título para un hallazgo sobre contraseñas que nunca vencen en el sistema de planilla.
4. ¿Qué puede responder la gerencia a un hallazgo? ¿Qué hace el auditor si está en desacuerdo?
5. ¿Por qué el informe es confidencial?
6. ¿Qué evidencia necesitás para marcar una acción como implementada?
7. ¿Qué pasa con los hallazgos no implementados en la fecha comprometida?
8. ¿Por qué el seguimiento tiene que revisar la causa y no solo la acción?

## Fuentes

1. [Normas del IIA](https://www.theiia.org/en/standards/) (en): comunicación de resultados y seguimiento de las acciones
2. [NIST SP 800 53A rev. 5](https://csrc.nist.gov/pubs/sp/800/53/a/r5/final) (en), sobre el informe de evaluación de controles
3. [NIST SP 800 30 rev. 1](https://csrc.nist.gov/pubs/sp/800/30/r1/final) (en), para comunicar riesgos a la dirección
