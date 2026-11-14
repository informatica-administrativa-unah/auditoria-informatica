# Tema 03. Soluciones

Hay muchas formas correctas. Lo que importa es que cumplan las reglas del tema.

## Ejercicio 1

1. "Evaluar si el servidor de producción está configurado según la guía de configuración segura adoptada por la empresa y si recibe las actualizaciones de seguridad dentro del plazo definido."
2. "Evaluar si TI atiende las solicitudes de soporte dentro de los tiempos acordados con las áreas usuarias durante el último semestre."
3. "Determinar si el cálculo de deducciones de planilla (IHSS, RAP e ISR) se realiza según las tablas vigentes y si los cambios a salarios en el sistema cuentan con autorización de Recursos Humanos."

## Ejercicio 2

> Incluye todos los cambios a programas, a la base de datos y a la configuración del sistema de ventas y facturación, en su servidor de Tegucigalpa, realizados entre el 1 de enero y el 30 de septiembre. Incluye los cambios de emergencia. Ubicaciones: oficina de TI en Tegucigalpa (los cambios se hacen solo ahí). No incluye los cambios a los sistemas de inventario y planilla, ni la configuración de las cajas de las sucursales, ni el proyecto del sistema nuevo.

## Ejercicio 3

1. Contrato. Suficiente.
2. Opinión personal. No alcanza; habría que basarlo en la necesidad del negocio (cuánta información puede perder) o en una política.
3. Marco reconocido. Sirve si se acordó como criterio al planear; si no, se puede usar como recomendación de mejora.
4. Política interna. Suficiente.

## Ejercicio 4

| Riesgo | Impacto | Probabilidad | Nivel | Control esperado | Enfoque |
|---|---|---|---|---|---|
| Cambios en producción sin aprobación | Alto | Media | Alto | Aprobación del dueño del sistema antes del pase | Muestra de cambios contra sus aprobaciones |
| Cambios sin pruebas que causan errores en facturas | Alto | Media | Alto | Pruebas documentadas en ambiente separado | Muestra de cambios con su evidencia de prueba |
| El programador tiene acceso directo a producción | Alto | Alta en empresa chica | Alto | Segregación o, si no es posible, registro y revisión de su actividad | Revisar permisos y registros |
| Cambios de emergencia sin documentar después | Medio | Media | Medio | Registro y aprobación posterior | Revisar todos los de emergencia |
| No se puede volver atrás si el cambio falla | Medio | Baja | Medio | Plan de reversión y respaldo previo | Muestra de cambios |

## Ejercicio 5

1. "Obtener los registros del software de respaldos del 1 de julio al 30 de septiembre. Verificar para cada día hábil que exista un respaldo completo terminado sin errores de las bases de ventas, inventario y planilla. Anotar los días sin respaldo o con error y la acción tomada."
2. "Extraer, en presencia del auditor, la lista de usuarios activos del sistema de ventas con su perfil. Para cada usuario con perfil de administrador o supervisor, verificar con Recursos Humanos que la persona trabaja en la empresa y que su puesto justifica ese perfil."
3. "Obtener del registro de cambios la lista de cambios a producción del período. Seleccionar 10 al azar y para cada uno verificar que exista: solicitud, aprobación del dueño del sistema antes de la fecha del cambio, evidencia de pruebas y persona que lo pasó a producción distinta de quien lo programó."

## Ejercicio 6

No sabés si la lista está completa ni si alguien la modificó antes de mandarla. Puede faltar justo el usuario problemático. Soluciones: extraerla vos con acceso de solo lectura, o que TI la extraiga en tu presencia; anotar fecha, hora, quién y cómo (incluida la consulta o pantalla usada); comparar el total con otra fuente (por ejemplo el conteo de la pantalla del sistema) y guardar una copia sin modificar en los papeles de trabajo.

## Ejercicio 7

| Área | Impacto | Probabilidad | Riesgo | Justificación breve |
|---|---:|---:|---:|---|
| Sistema de ahorros y préstamos | 5 | 3 | 15 | El corazón del negocio; errores afectan el dinero de los socios |
| Banca en línea | 5 | 4 | 20 | Expuesta a internet, blanco de fraude |
| Respaldos | 5 | 3 | 15 | Sin ellos no hay recuperación |
| Red de sucursales | 4 | 3 | 12 | Caídas detienen la atención |
| Correo | 3 | 4 | 12 | Entrada de phishing |
| Proveedor de tarjetas | 4 | 2 | 8 | El proveedor tiene sus controles; revisar su informe |
| Sitio web informativo | 2 | 3 | 6 | Sin datos sensibles |

Este año: banca en línea, ahorros y préstamos, y respaldos. El correo puede entrar en la auditoría de banca en línea en lo que toca a phishing.

## Ejercicio 8

> Conocimiento: Comercial El Guayabo tiene tres sucursales unidas por enlaces WAN hacia Tegucigalpa, donde están los servidores y la salida a internet. La oficina de Tegucigalpa está segmentada en VLANs de ventas, administración, bodega y gestión, con enrutamiento en el router principal. Las sucursales tienen un solo segmento y un router cada una. Hay wifi de clientes en las tres. La red la administra el técnico de TI. No hay diagrama actualizado ni auditorías previas de la red.
>
> Objetivo: evaluar si la red de la empresa está segmentada, configurada y administrada de forma que limite el acceso no autorizado a los sistemas críticos y permita su operación continua.
>
> Alcance: routers, switches y puntos de acceso de las tres sucursales; configuración vigente a la fecha de la revisión y cambios de los últimos seis meses. No incluye los servidores ni las PC, ni el enlace del proveedor de internet más allá del router de la empresa.

## Ejercicio 9

| Ref. | Procedimiento | Técnica | Responsable | PT |
|---|---|---|---|---|
| R.1 | Obtener la configuración vigente de cada router y switch, extraída en presencia del auditor con `show running-config` | Inspección | Auditor 1 | PT R.1 |
| R.2 | Verificar que el wifi de clientes de cada sucursal esté en un segmento separado sin acceso a las redes internas, con una prueba desde un equipo conectado a esa red | Reejecución | Auditor 2 | PT R.2 |
| R.3 | Verificar que la administración de los equipos se haga por SSH y no por Telnet, con usuarios nominales | Inspección | Auditor 1 | PT R.3 |
| R.4 | Comparar la configuración con el diagrama y el plan de direcciones; anotar diferencias | Revisión documental | Auditor 2 | PT R.4 |
| R.5 | Entrevistar al técnico sobre cómo se respalda la configuración de los equipos y pedir la evidencia del último respaldo | Entrevista e inspección | Auditor 1 | PT R.5 |

## Ejercicio 10

> Tegucigalpa, [fecha]
>
> Señora Gerente General, Comercial El Guayabo. Copia: Jefe de TI.
>
> Le informamos que el [fecha] iniciaremos la auditoría de seguridad de la red de la empresa, aprobada en el plan anual. El objetivo es evaluar si la red está segmentada, configurada y administrada de forma que limite el acceso no autorizado a los sistemas críticos y permita su operación continua. El alcance incluye routers, switches y puntos de acceso de las tres sucursales, con la configuración vigente y los cambios de los últimos seis meses.
>
> El equipo lo forman [nombres]. Estimamos cuatro semanas de trabajo. Al final entregaremos un borrador del informe para sus comentarios y luego el informe final a la Gerencia General.
>
> Para iniciar, necesitamos la información de la lista adjunta antes del [fecha] y un contacto en TI. Proponemos una reunión de apertura el [fecha].
>
> Atentamente, [auditora a cargo]

Solicitud de información:

1. Diagrama de red vigente, si existe.
2. Plan de direcciones IP y de VLANs.
3. Inventario de routers, switches y puntos de acceso con modelo y versión de software.
4. Lista de personas con acceso a la administración de los equipos.
5. Procedimiento de cambios a la red, si existe, y registro de cambios de los últimos seis meses.
6. Evidencia del último respaldo de configuración de cada equipo.
7. Contratos con los proveedores de enlaces e internet.
8. Incidentes de red del último año.
