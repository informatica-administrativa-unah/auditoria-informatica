# 02. Tipos de auditoría informática

"Auditoría informática" es una familia, no una sola cosa. Una auditoría de seguridad de la red y una auditoría del cálculo de planilla usan el mismo método, pero revisan cosas distintas, piden otra evidencia y las hace gente con otro perfil. Saber clasificarlas te sirve para dos cosas: entender qué te están pidiendo cuando alguien dice "necesitamos una auditoría", y elegir bien el tipo cuando sos vos quien la propone.

Las auditorías se pueden clasificar por varios criterios a la vez. Una misma auditoría puede ser interna, de seguridad, de cumplimiento y periódica. Vamos criterio por criterio.

## Por quién la hace

| Tipo | Quién | Fortalezas | Limitaciones |
|---|---|---|---|
| Interna | Personal de la organización, en un área de auditoría que reporta a la junta o a un comité | Conoce la empresa, trabaja todo el año, da seguimiento cercano | Su independencia depende de a quién reporta; puede faltarle algún conocimiento técnico especializado |
| Externa | Firma o profesional contratado | Más independencia, mirada fresca, experiencia en muchas empresas, su opinión pesa ante terceros | Tiempo limitado, cuesta más, conoce menos el negocio |
| De terceros o de segunda parte | Un cliente o socio que audita a su proveedor según el contrato | Le da confianza al cliente | Mira solo lo que le interesa al contrato |
| Gubernamental | El ente de control del Estado o un regulador | Tiene autoridad legal | Se centra en el cumplimiento de normas que le competen |

Un caso frecuente para la empresa del curso: un banco que le procesa los pagos con tarjeta a Comercial El Guayabo puede exigirle que cumpla ciertos controles de seguridad sobre los datos de tarjetas y que lo demuestre. Esa revisión es de terceros: el criterio lo pone el contrato o el estándar de la industria de tarjetas, no la empresa.

## Por el objeto: qué se audita

Este es el criterio que más se usa para nombrarlas.

### Auditoría de seguridad de la información

Evalúa si la información está protegida en confidencialidad, integridad y disponibilidad. Revisa políticas, gestión de accesos, protección de equipos, configuraciones seguras, registros y monitoreo, gestión de vulnerabilidades, respuesta a incidentes. Puede incluir pruebas técnicas como escaneos de vulnerabilidades o pruebas de penetración, siempre autorizadas por escrito.

Criterios típicos: políticas internas, ISO/IEC 27001 y 27002, NIST CSF, CIS Controls.

Ejemplo en Comercial El Guayabo: ¿quién tiene acceso de administrador a los servidores? ¿Las laptops de los gerentes tienen el disco cifrado? ¿Se aplican las actualizaciones de seguridad?

### Auditoría de controles generales de TI

Evalúa los controles que afectan a todos los sistemas: gestión de accesos, gestión de cambios, operaciones (respaldos, procesos programados, monitoreo) y, a veces, desarrollo y adquisición de sistemas. Es la que más se pide como apoyo a la auditoría financiera, porque si estos controles fallan, ningún sistema es confiable.

### Auditoría de aplicaciones

Se mete en un sistema concreto: ventas, planilla, inventario. Revisa sus controles de entrada (qué datos acepta), de procesamiento (si calcula bien y completo), de salida (si los reportes son correctos y llegan a quien deben) y de interfaz con otros sistemas.

Ejemplo: en el sistema de planilla, ¿se puede registrar un salario negativo? ¿El cálculo del IHSS y el RAP coincide con la tabla vigente? ¿Quién puede ver la planilla completa?

Aquí la técnica estrella es el análisis de datos: con SQL o Python se revisa el 100 % de las transacciones en vez de una muestra. El tema 04 trae ejemplos con la base del curso de SQL.

### Auditoría de bases de datos

Revisa la administración de las bases: quién tiene privilegios altos, si se registran las operaciones sensibles, si los respaldos funcionan, si hay datos sensibles sin protección, si la integridad referencial se cumple.

### Auditoría de redes e infraestructura

Revisa el diseño de la red, la segmentación (VLANs, firewall), la configuración de equipos, el control de acceso a la administración de los equipos, el wifi, la documentación y la redundancia. Conecta directamente con el curso de redes de la organización.

### Auditoría de continuidad y recuperación

Evalúa si la empresa puede seguir operando, o recuperarse en un tiempo aceptable, si pasa algo grave: un incendio, un ransomware, la falla del proveedor de internet. Revisa el análisis de impacto, los planes, los respaldos fuera del sitio y, sobre todo, si los planes se han probado.

### Auditoría de gestión o desempeño de TI

Revisa si TI usa bien sus recursos y si apoya los objetivos del negocio: presupuesto, proyectos, nivel de servicio, satisfacción de los usuarios, contratos con proveedores. Se parece a una auditoría operativa aplicada a TI.

### Auditoría de proyectos y de sistemas en desarrollo

Se hace mientras se construye o se compra un sistema, no después. Revisa que haya requisitos claros, control de costos y plazos, pruebas, controles incluidos desde el diseño y un plan de puesta en marcha. Es más barato corregir en el diseño que en producción.

### Auditoría de cumplimiento

Comprueba si se cumple una norma, ley, contrato o política concreta. El criterio es esa norma. Ejemplos: obligaciones fiscales de la facturación electrónica, leyes de protección de datos personales del país donde opera la empresa, requisitos de un contrato con un banco.

### Auditoría forense

Se activa cuando hay sospecha de fraude, delito o un incidente grave. Busca reconstruir qué pasó y obtener evidencia que pueda usarse en un proceso legal. Tiene reglas propias muy estrictas sobre cómo se obtiene y conserva la evidencia (cadena de custodia), y normalmente la hacen especialistas. Si en una auditoría normal aparecen indicios de fraude, el auditor no se pone a investigar por su cuenta: lo comunica a quien corresponde según el procedimiento de la organización.

## Por el propósito

1. De aseguramiento: da una opinión sobre si algo cumple o funciona. Es lo clásico.
2. De consultoría o asesoría: ayuda a mejorar algo, sin opinión formal. La auditoría interna puede hacerlas, cuidando no asumir responsabilidades de la gerencia.
3. De certificación: un organismo acreditado revisa si se cumple una norma certificable (por ejemplo ISO/IEC 27001) para emitir un certificado.

## Por el momento y la frecuencia

1. Periódica o planificada: forma parte del plan anual de auditoría.
2. Especial: se pide por un hecho puntual, como un incidente o un cambio grande.
3. De seguimiento: verifica que se corrigieron hallazgos anteriores (tema 06).
4. Continua: herramientas que revisan transacciones de forma automática y casi permanente, y alertan cuando algo se sale de lo esperado (por ejemplo, una nota de crédito mayor a cierto monto sin aprobación).

## Cómo se combinan

Una auditoría real se describe con varios criterios a la vez. Ejemplos con Comercial El Guayabo:

| Situación | Cómo se clasifica |
|---|---|
| La firma que audita los estados financieros revisa accesos, cambios y respaldos | Externa, de controles generales de TI, de aseguramiento, periódica |
| Auditoría interna revisa el cálculo de comisiones en el sistema de ventas | Interna, de aplicación, de aseguramiento, planificada |
| Después de que un exempleado entró al sistema dos meses después de irse, se revisan todas las bajas del año | Interna, de seguridad (gestión de accesos), especial |
| El banco revisa cómo se protegen los datos de tarjetas en las cajas | De terceros, de cumplimiento, según contrato |
| Se sospecha que alguien borró ventas para quedarse con el efectivo | Forense, especial, con especialistas |

## Caso resuelto: elegir el tipo correcto

La gerencia de Comercial El Guayabo recibe tres pedidos el mismo mes y no sabe por dónde empezar:

1. El auditor financiero externo necesita, antes de diciembre, saber si puede confiar en los reportes de ventas e inventario.
2. Se va a cambiar el sistema de inventario por uno nuevo en la nube, con salida en abril.
3. Un gerente sospecha que en la caja de San Pedro Sula se anulan facturas pagadas en efectivo.

Razonamiento:

1. El primero es una auditoría de controles generales de TI sobre los sistemas de ventas e inventario, con fecha límite. La hace o la apoya la firma externa; auditoría interna puede adelantar trabajo.
2. El segundo pide una auditoría de proyecto, ahora, mientras se elige y configura el sistema: requisitos, controles del proveedor, migración de datos, pruebas. Hacerla después de abril pierde la mitad del valor.
3. El tercero es una sospecha de fraude. No se trata como auditoría normal: se reporta a la instancia que define la política de la empresa, se preserva la evidencia (registros del sistema de ventas, videos) y se encarga a quien tenga competencia forense. Un análisis de datos de anulaciones por cajero puede ser parte del trabajo, pero bajo esa dirección.

## Errores comunes

1. Pedir "una auditoría de TI" sin decir de qué tipo ni para qué.
2. Hacer una prueba de penetración y llamarla auditoría completa de seguridad.
3. Investigar por cuenta propia un posible fraude encontrado en una auditoría normal, contaminando la evidencia.
4. Auditar un proyecto cuando ya está en producción.
5. Pensar que una certificación ISO significa que no hay riesgos. Significa que existe un sistema de gestión que cumple la norma en lo que se revisó.

## Preguntas de repaso

1. ¿Qué criterios sirven para clasificar una auditoría? Dá un ejemplo de cada uno.
2. ¿Qué diferencia hay entre una auditoría de controles generales de TI y una de aplicación?
3. ¿Por qué una auditoría de terceros mira solo una parte?
4. ¿Qué tiene de especial la auditoría forense y qué hace el auditor si encuentra indicios de fraude?
5. ¿Por qué conviene auditar un sistema mientras se desarrolla?
6. ¿Qué es la auditoría continua y qué necesita para funcionar?
7. Clasificá con tres criterios una auditoría que revisa si los respaldos de la planilla se pueden restaurar, pedida por la junta después de un incidente.
8. ¿Qué diferencia hay entre aseguramiento y consultoría?

## Fuentes

1. [Normas del IIA](https://www.theiia.org/en/standards/) (en), que distinguen servicios de aseguramiento y de asesoría
2. [NIST SP 800 53A rev. 5](https://csrc.nist.gov/pubs/sp/800/53/a/r5/final) (en), métodos de evaluación de controles
3. [NIST SP 800 34 rev. 1, planes de contingencia](https://csrc.nist.gov/pubs/sp/800/34/r1/upd1/final) (en)
4. [CIS Controls v8.1](https://www.cisecurity.org/controls/v8-1) (en)
