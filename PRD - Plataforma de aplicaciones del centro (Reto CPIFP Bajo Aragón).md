# PRD – Plataforma de aplicaciones del centro (Reto CPIFP Bajo Aragón)

Dec 9, 2026 · @Alejandro @Dudu

## 1. Resumen y contexto

El reto es una plataforma web para el CPIFP Bajo Aragón. Tiene tres aplicaciones independientes, un acceso y una gestión de usuarios comunes y un asistente virtual integrado. Debe funcionar con los recursos que ya tiene el centro y poder migrarse de servidor de forma segura.

Este PRD une los dos enunciados recibidos (Eduardo e Izan). Si difieren, se toma la versión más completa y la duda se anota en la sección 13. Contacto del reto: atorres@cpifpbajoaragon.com.

| Componente | Qué resuelve | Usuarios principales | Subdominio propuesto |
| --- | --- | --- | --- |
| Acceso y usuarios (común) | Inicio de sesión, roles, permisos y CRUD de usuarios | Administración, todo el centro | acceso.\<dominio> |
| App 1: Guardias y ausencias | Horarios, avisos de ausencia, autorización y cobertura de guardias | Profesorado, jefatura de estudios | guardias.\<dominio> |
| App 2: Bolsa de empleo | Alta de empresas y alumnado, currículum, ofertas y mensajería | Empresas, alumnado, profesorado gestor | empleo.\<dominio> |
| App 3: Calidad documental | Procedimientos y documentos ISO sincronizados con las carpetas locales | Profesorado (consulta; edición con el rol de editor) | calidad.\<dominio> |
| Asistente virtual (integrado) | Chatbot que guía por la plataforma y sustituye al manual | Todos los usuarios | Dentro de cada app |
| Estado de servicios | Muestra si cada app está en marcha ("Ver servicios") | Administración | estado.\<dominio> |

**Problema actual.** Las ausencias se avisan de palabra o por correo y las guardias se reparten a mano sobre el horario de Peñalara, sin histórico. Empresas y alumnado no tienen un canal común con el centro. La documentación de calidad está en carpetas locales sin una copia central consultable.

**Principio de diseño.** Cada aplicación sigue el patrón MVC, tiene su propio subdominio y su propia base de datos y se instala por separado. Así puede separarse en el futuro sin reescribirse.

## 2. Objetivos, alcance y métricas

La plataforma sustituye procesos manuales por flujos digitales con trazabilidad y sin exigir infraestructura nueva. Esos procesos son los avisos de ausencia, el reparto de guardias, la documentación en carpetas y el contacto con empresas.

### Objetivos

1. Centralizar el acceso con un único inicio de sesión y permisos por rol.
2. Digitalizar el ciclo de ausencias y guardias, con autorización de jefatura y cobertura priorizada.
3. Conectar empresas y alumnado en una bolsa de empleo gestionada por profesorado.
4. Mantener la documentación de calidad consultable y sincronizada con las carpetas locales.
5. Ofrecer un asistente integrado que explique cómo usar la plataforma y sustituya al manual.
6. Poder instalar, vigilar y migrar cada aplicación por separado.

### Dentro del alcance

- Acceso común, las tres aplicaciones y el asistente descritos en las secciones 5 a 9.
- Importación y exportación de datos con Peñalara.
- Página de estado de los servicios.
- Scripts de copia de seguridad, restauración y migración de cada aplicación.
- Manual de instalación por aplicación (el manual de usuario lo sustituye el asistente).

### Fuera del alcance

- Generar horarios: se siguen haciendo en Peñalara y solo se importan.
- Gestión de prácticas en empresa (FCT), contratos o nóminas dentro de la bolsa de empleo.
- Editar el contenido de los documentos de calidad desde el navegador: se editan en local y se sincronizan.
- Aplicación móvil nativa: la web se adapta al móvil.
- Integración con otros sistemas de gestión académica distintos de Peñalara.

### Métricas de éxito

Las metas son una propuesta del equipo y se validan con el centro antes de cerrar el análisis.

| Objetivo | Métrica | Meta |
| --- | --- | --- |
| Acceso único | Aplicaciones que usan el acceso común | 3 de 3 |
| Ausencias y guardias | Tiempo desde que se autoriza una ausencia hasta que todas sus horas tienen guardia | Menos de 10 minutos |
| Ausencias y guardias | Guardias asignadas según el criterio de prioridad vigente | 100 %, salvo cambio manual registrado |
| Ausencias y guardias | Horario importado de Peñalara sin corregir a mano | 100 % de profesores y franjas |
| Bolsa de empleo | Solicitudes de alta revisadas por un profesor | En menos de 3 días lectivos |
| Calidad documental | Tiempo desde que se guarda un documento en local hasta que está en remoto | Menos de 5 minutos |
| Calidad documental | Documentos que coinciden entre local y remoto tras sincronizar | 100 % |
| Asistente | Preguntas de uso que el asistente responde sin derivar | Al menos 80 % en las pruebas con usuarios |
| Independencia | Aplicación migrada a otro servidor sin parar las demás ni perder datos | Prueba superada antes de la entrega |

## 3. Usuarios, roles y permisos

Hay tres tipos de usuario: profesor, alumno y empresa. Todo el personal del centro que no es alumno ni empresa es de tipo profesor, y lo que puede hacer depende de los roles que tenga asignados. Los roles se suman: un profesor puede ser a la vez jefe de estudios, gestor de bolsa de empleo y editor de calidad.

| Rol | Tipo de usuario | Quién lo tiene | Cómo se asigna |
| --- | --- | --- | --- |
| Profesor (rol base) | Profesor | Todo el personal del centro que no es alumno ni empresa | Importación desde Peñalara o alta por Administración |
| Administración | Profesor | Equipo TIC o dirección | Otro administrador; el primero, en la instalación |
| Jefatura de estudios | Profesor | Jefe o jefa de estudios y adjuntos | Administración |
| Gestor de bolsa de empleo | Profesor | Profesores encargados de empresas y alumnado | Administración |
| Editor de calidad | Profesor | Responsable de calidad y profesores autorizados | Administración, para todas las carpetas o solo algunas |
| Alumno | Alumno | Alumnado y exalumnado | Alta por Administración o solicitud de alta en la bolsa |
| Empresa | Empresa | Persona de contacto de una empresa | Solicitud de alta aprobada por un gestor de bolsa |

### Matriz de accesos por rol

Todos los roles ven y editan su propio perfil, cambian su contraseña y usan el asistente. Los roles adicionales de un profesor suman sus permisos a los del rol base.

| Rol | Acceso y usuarios | App 1: Guardias | App 2: Bolsa de empleo | App 3: Calidad |
| --- | --- | --- | --- | --- |
| Profesor (rol base) | Solo su perfil | Su horario, sus ausencias y sus guardias; buscador de profesores libres | Sin acceso | Consulta y descarga |
| + Administración | CRUD de usuarios, roles y accesos; registro de actividad | Todo; importa de Peñalara | Todo | Todo, incluidos permisos por carpeta |
| + Jefatura de estudios | Consulta usuarios | Autoriza o rechaza ausencias, asigna guardias, cambia la prioridad de guardias y el plazo de ausencias, histórico y estadísticas, exporta | Sin acceso | Consulta y descarga |
| + Gestor de bolsa de empleo | Solo su perfil | Como el rol base | Aprueba altas; gestiona empresas, alumnado y ofertas; modera mensajes | Consulta y descarga |
| + Editor de calidad | Solo su perfil | Como el rol base | Sin acceso | Crea, edita y borra en las carpetas asignadas |
| Alumno | Solo su perfil | Sin acceso | Su currículum, ofertas, inscripciones y mensajes | Sin acceso |
| Empresa | Solo su perfil | Sin acceso | Su ficha, sus ofertas, candidatos inscritos y mensajes | Sin acceso |

### Reglas de permisos

- Lo que no está permitido expresamente está denegado.
- Cada aplicación comprueba el permiso en el servidor, no solo ocultando botones.
- Un usuario desactivado pierde el acceso a todas las aplicaciones en su siguiente petición.
- Los cambios de rol o de permiso quedan registrados con quién, cuándo y qué cambió.
- La documentación de calidad solo es visible para el profesorado; el alumnado y las empresas no tienen acceso.

## 4. Arquitectura de la plataforma

La plataforma tiene tres aplicaciones MVC independientes detrás de un proxy inverso con HTTPS. Las tres confían en el acceso común para saber quién es el usuario, y el asistente va integrado en todas. Cada pieza se instala, se vigila y se traslada sin tocar las demás.

&#91;embedded content: arquitectura · acceso común, 3 aplicaciones y asistente integrado\]

Todo el tráfico entra por el proxy. Cada aplicación tiene su base de datos y solo comparte con las demás el token de sesión del acceso común.

### Piezas

| Pieza | Función | Datos propios |
| --- | --- | --- |
| Proxy inverso | Recibe todo el tráfico, termina el HTTPS y envía cada subdominio a su aplicación | Certificados |
| Acceso y usuarios | Inicia sesión, emite el token de sesión y gestiona usuarios, roles y permisos | Base `acceso` |
| App 1: Guardias | Horarios, ausencias y guardias | Base `guardias` |
| App 2: Bolsa de empleo | Empresas, alumnado, ofertas y mensajes | Base `empleo` + carpeta de CV en PDF |
| App 3: Calidad | Árbol documental y sincronización | Base `calidad` + almacén de documentos |
| Agente de sincronización | Programa en los equipos locales que vigila la carpeta de calidad y la sincroniza con la App 3 | Ninguno |
| Asistente | Chat incrustado en cada aplicación | Base de conocimiento |
| Estado de servicios | Consulta cada aplicación cada minuto y muestra si responde | Histórico de disponibilidad |

### Cómo se relacionan

- **Inicio de sesión único.** El usuario entra en `acceso.<dominio>`, que emite un token firmado con su identificador y sus roles. Las aplicaciones validan ese token sin consultar la base de datos del acceso.
- **Referencias entre aplicaciones.** Una aplicación guarda solo el identificador del usuario del acceso común, nunca copia sus datos personales. No hay consultas directas a la base de datos de otra aplicación.
- **Correo saliente.** Todas las aplicaciones envían avisos por el mismo servidor de correo del centro (pregunta abierta en la sección 13).
- **Estado.** Cada aplicación expone una dirección de salud que responde si la aplicación y su base de datos funcionan.

### Instalación y migración

- Cada aplicación se entrega como un paquete que se instala sola: código, configuración de ejemplo, script de creación de su base de datos y manual.
- El servidor es Ubuntu Server y el uso de Docker es obligatorio: cada aplicación corre en su propio contenedor y se instala igual en cualquier servidor.
- Migrar una aplicación = copia de seguridad de su base de datos y sus archivos, instalación en el servidor nuevo, restauración, cambio del DNS del subdominio y comprobación en la página de estado.
- Las copias de seguridad se cifran y se transfieren por un canal seguro (SSH).

## 5. Acceso y gestión de usuarios (común)

Controla quién entra en la plataforma y qué puede hacer en cada aplicación. Es la base de las otras tres: sin ella no funciona ninguna, por eso es lo primero que se entrega.

### Autenticación

- Usuario = correo electrónico. Contraseña de al menos 10 caracteres, guardada con hash (bcrypt o argon2), nunca en claro.
- Sesión compartida por todos los subdominios mediante un token firmado en una cookie segura del dominio principal. Caduca tras 8 horas, o 30 minutos sin actividad.
- Bloqueo temporal de 15 minutos tras 5 intentos fallidos seguidos.
- Recuperación de contraseña con un enlace por correo válido 1 hora y de un solo uso.
- Opción a valorar con el centro: entrar con la cuenta corporativa (Google o Microsoft) del profesorado y el alumnado. Las empresas siempre usan usuario y contraseña.

### Requisitos funcionales

| ID | Requisito | Prioridad |
| --- | --- | --- |
| AC-01 | Iniciar y cerrar sesión; al cerrar, la sesión termina en todas las aplicaciones | Alta |
| AC-02 | Un único inicio de sesión válido en todos los subdominios | Alta |
| AC-03 | Crear, consultar, editar, desactivar y eliminar usuarios | Alta |
| AC-04 | Asignar uno o varios roles a cada usuario | Alta |
| AC-05 | Conceder o retirar el acceso a cada funcionalidad CRUD por rol y aplicación | Alta |
| AC-06 | Recuperar la contraseña por correo | Alta |
| AC-07 | Alta masiva de profesorado desde la importación de Peñalara y de alumnado desde un CSV | Media |
| AC-08 | Panel de inicio con las aplicaciones a las que el usuario tiene acceso y su estado | Media |
| AC-09 | Buscar y filtrar usuarios por nombre, rol, departamento y estado | Media |
| AC-10 | Registro de actividad: inicios de sesión, intentos fallidos y cambios de roles o permisos | Media |
| AC-11 | Desactivar en lugar de borrar a quien tiene datos en otras aplicaciones, para conservar el histórico | Media |

### Datos de un usuario

Nombre, apellidos, correo, teléfono (opcional), tipo (profesor, alumno o empresa), departamento (profesorado), roles, estado (activo o desactivado), fecha de alta y último acceso.

### Criterios de aceptación

- Un usuario que entra en una aplicación y luego abre otra no vuelve a escribir la contraseña.
- Un usuario sin permiso que escribe la dirección de una pantalla recibe un error de acceso denegado.
- Al quitar un rol, el usuario deja de ver esas funciones en cuanto renueva la sesión.
- La contraseña no aparece en la base de datos, en los registros ni en los correos.

## 6. App 1: Horarios, ausencias y guardias

Un profesor avisa de una ausencia y jefatura la autoriza. Después el sistema propone quién cubre cada hora, empezando por el profesorado de guardia del mismo departamento. Todo queda en un histórico con estadísticas.

&#91;embedded content: flujo de una ausencia · 8 pasos, 1 decisión\]

Una ausencia rechazada termina ahí. Una autorizada genera una guardia por cada hora y sigue hasta que alguien la cubre.

### Estados de una ausencia

| Estado | Significado | Quién la mueve |
| --- | --- | --- |
| Solicitada | El profesor la ha enviado; jefatura recibe un aviso | Profesor |
| Autorizada | Jefatura la acepta; se crea una guardia por cada hora lectiva afectada | Jefatura |
| Rechazada | Jefatura la deniega con un motivo; el proceso termina | Jefatura&#32; |
| Cubierta | Todas sus guardias tienen profesor asignado | Sistema |
| Cancelada | El profesor la retira antes de la fecha, o jefatura la anula | Profesor o jefatura |

Una ausencia imprevista (el mismo día) la puede registrar jefatura directamente como autorizada.

**Plazo para solicitar.** Por defecto no hay un tiempo mínimo de antelación: una ausencia se puede solicitar en cualquier momento. La jefatura de estudios puede fijar un plazo mínimo en la configuración y cambiarlo cuando quiera. Las solicitudes fuera de plazo no se bloquean, sino que se marcan para que jefatura lo vea al autorizar.

### Criterio de prioridad para cubrir una guardia

Para cada hora, el sistema lista los profesores que tienen guardia en esa franja y están libres, y los ordena así por defecto:

1. **Mismo departamento.** Primero el profesorado del mismo departamento que el ausente.
2. **Guardias hechas.** Después, quien ha hecho menos guardias en el curso.
3. **Desempate.** Si siguen empatados, quien lleva más tiempo sin hacer una guardia.

La jefatura de estudios puede cambiar esta prioridad, por ejemplo poner las guardias hechas por delante del departamento. El criterio vigente se guarda con cada asignación, y el cambio no afecta a las guardias ya asignadas. Jefatura también puede cambiar a mano el profesor propuesto, y el cambio queda registrado con su motivo.

### Requisitos funcionales

| ID | Requisito | Prioridad |
| --- | --- | --- |
| GU-01 | Importar desde Peñalara profesores, departamentos, materias, grupos, aulas, horario semanal y franjas de guardia | Alta |
| GU-02 | Avisar de los errores de importación (profesor sin departamento, franja duplicada) sin cargar datos a medias | Alta |
| GU-03 | Consultar el horario propio y el de cualquier profesor (jefatura) | Alta |
| GU-04 | El profesor solicita una ausencia: fechas, horas o día completo, motivo y tareas para cada grupo; puede adjuntar un justificante | Alta |
| GU-05 | La solicitud genera un aviso en la aplicación y por correo a jefatura | Alta |
| GU-06 | Jefatura autoriza o rechaza con comentario; el profesor recibe el resultado | Alta |
| GU-07 | Al autorizar, crear una guardia por cada hora afectada con el grupo, el aula y las tareas | Alta |
| GU-08 | Buscador por día y hora de los profesores de guardia libres | Alta |
| GU-09 | Proponer para cada guardia al profesor según el criterio de prioridad vigente | Alta |
| GU-10 | Jefatura de estudios cambia el orden de los criterios de prioridad | Media |
| GU-11 | Avisar al profesor asignado y mostrar el parte de guardias del día | Media |
| GU-12 | Registrar que la guardia se hizo, o anotar una incidencia | Media |
| GU-13 | Histórico y estadísticas de ausencias y guardias con filtros por fechas, profesor y departamento | Media |
| GU-14 | Exportar horarios, ausencias, guardias y estadísticas a CSV y PDF | Media |
| GU-15 | Exportar de vuelta a Peñalara en su formato, si el centro lo necesita | Baja |
| GU-16 | Jefatura configura el plazo mínimo para solicitar ausencias (por defecto, sin plazo) | Media |

### Importación y exportación con Peñalara

- El importador lee el archivo que exporta Peñalara (formato a confirmar: XML o CSV) y lo convierte a las tablas de la aplicación.
- Se puede repetir cada vez que cambie el horario: actualiza lo que existe y no borra el histórico de guardias.
- Antes de cargar muestra un resumen (profesores, grupos, franjas nuevas y cambiadas) para confirmarlo.

### Estadísticas

- Guardias hechas por profesor y por departamento, por mes, trimestre y curso.
- Ausencias por profesor, por motivo y por día de la semana.
- Horas sin cubrir y guardias cambiadas a mano.
- Reparto de guardias: diferencia entre quien más y quien menos ha hecho.

### Criterios de aceptación

- Un horario real de Peñalara del centro se importa sin errores y coincide con el original.
- Una ausencia autorizada de 3 horas genera 3 guardias, cada una con un profesor propuesto.
- Si hay un profesor libre del mismo departamento, es el primero de la lista.
- Si jefatura pone primero las guardias hechas, la propuesta cambia sin afectar a las guardias ya asignadas.

## 7. App 2: Bolsa de empleo

Es el punto de encuentro entre empresas, alumnado y profesorado. Las empresas publican ofertas, el alumnado presenta su currículum y se inscribe, y ambos hablan directamente. La gestiona un profesor con el rol especial de gestor de bolsa de empleo, que aprueba las altas y supervisa la actividad.

### Alta en la bolsa

1. La empresa o el alumno rellena la solicitud de alta en `empleo.<dominio>`.
2. Recibe un correo para confirmar su dirección.
3. Un profesor gestor revisa la solicitud y la aprueba o rechaza con un motivo.
4. Si se aprueba, el acceso común crea el usuario con el rol correspondiente y se le avisa por correo.

El alumnado que ya es usuario del centro no necesita solicitud: activa su perfil de bolsa al entrar. Los profesores no se dan de alta solos: Administración les asigna el rol de gestor.

**Exalumnado.** Al terminar sus estudios, el alumno sigue en la bolsa como exalumno sin límite de tiempo, hasta que él mismo o un administrador lo da de baja. Su antigüedad (años desde que terminó el ciclo) se calcula a partir del año de finalización y se puede consultar y filtrar.

### Formularios

| Formulario | Campos |
| --- | --- |
| Alumno: perfil y currículum | Datos de contacto, ciclo y curso, año de finalización, formación, experiencia, capacidades y competencias (etiquetas), idiomas con nivel, carné de conducir, disponibilidad (jornada, incorporación, movilidad), CV en PDF de hasta 5 MB, visible para empresas sí o no |
| Empresa: ficha | Razón social, CIF, sector, dirección, web, descripción, persona de contacto, correo y teléfono |
| Oferta de empleo | Puesto, descripción, ciclos a los que va dirigida, requisitos, capacidades deseadas, tipo de contrato, jornada, horario, salario (opcional), ubicación o teletrabajo, número de vacantes, fecha de cierre |

### Requisitos funcionales

| ID | Requisito | Prioridad |
| --- | --- | --- |
| BE-01 | Solicitud de alta de empresas con su ficha | Alta |
| BE-02 | Solicitud de alta de alumnado; activación directa para alumnado del centro | Alta |
| BE-03 | El profesor gestor aprueba o rechaza las altas con motivo | Alta |
| BE-04 | Currículum en formulario y PDF adjunto, con validación de tipo y tamaño | Alta |
| BE-05 | La empresa crea, edita, pausa y cierra ofertas | Alta |
| BE-06 | Las ofertas se publican tras la revisión de un profesor gestor | Media |
| BE-07 | El alumnado busca ofertas por ciclo, ubicación, jornada y capacidades y se inscribe | Alta |
| BE-08 | La empresa ve los inscritos en cada oferta y descarga su CV | Alta |
| BE-09 | Estados de la inscripción: inscrito, en revisión, entrevista, seleccionado, descartado; el alumno ve el estado | Media |
| BE-10 | Mensajería interna empresa-alumno; la conversación puede iniciarla cualquiera de los dos | Alta |
| BE-11 | Aviso por correo de cada mensaje nuevo, sin mostrar el correo personal de la otra parte | Media |
| BE-12 | El profesor gestor ve y edita empresas, alumnado y ofertas, y puede desactivarlos | Alta |
| BE-13 | Bloquear una conversación y denunciar un mensaje inapropiado | Media |
| BE-14 | Avisar al alumnado de ofertas nuevas de su ciclo | Baja |
| BE-15 | Estadísticas: ofertas, inscripciones y contrataciones por ciclo y empresa | Baja |
| BE-16 | El exalumnado permanece en la bolsa hasta que él mismo o un administrador lo da de baja | Alta |
| BE-17 | Consulta de antigüedad del exalumnado (años desde que terminó), con filtro para empresas y gestores | Media |

### Normas de la mensajería

- Solo pueden escribirse una empresa aprobada y un alumno aprobado.
- Los mensajes son texto y, como mucho, un adjunto PDF.
- El profesorado gestor solo lee una conversación cuando hay una denuncia.
- Los mensajes se conservan durante el curso y el siguiente; después se borran.

### Protección de datos

- Al registrarse, el alumnado acepta que su CV sea visible para las empresas aprobadas y puede ocultarlo en cualquier momento.
- El alumnado y las empresas pueden pedir la baja y el borrado de sus datos.
- Los CV se guardan fuera de la carpeta pública y solo se descargan con permiso.

### Criterios de aceptación

- Una empresa no puede publicar nada hasta que un profesor aprueba su alta.
- Un alumno con el CV oculto no aparece en ninguna búsqueda de empresas.
- Al enviar un mensaje, el destinatario lo ve en la aplicación y recibe un aviso por correo en menos de 5 minutos.

## 8. App 3: Gestión de calidad y documentación (ISO)

Guarda la documentación de los procedimientos de calidad (norma ISO) en un árbol de carpetas igual al que el centro ya tiene en local. Un agente mantiene sincronizadas las carpetas locales y la copia remota, y el profesorado puede consultarla y buscar en ella desde la plataforma. El alumnado y las empresas no tienen acceso. Casi todos los procesos generan un documento, así que esta es la aplicación con más volumen de archivos.

### Estructura en árbol

- El árbol remoto replica exactamente las carpetas y los nombres de archivo de la carpeta local de calidad.
- Cada carpeta puede asociarse a un procedimiento (código y nombre, por ejemplo "PR-03 Evaluación").
- Cada documento se registra en la base de datos: ruta, nombre, procedimiento, tipo, tamaño, huella (hash), versión, quién lo cambió y cuándo.

### Cómo funciona la sincronización

La copia remota es la central. Cada equipo local con el agente instalado se sincroniza con ella, y a través de ella con el resto de equipos.

| Ocurre en | Acción | Resultado |
| --- | --- | --- |
| Local | Se crea un documento o carpeta | Se sube al remoto con el mismo nombre y en la misma ruta; se registra en la base de datos |
| Local | Se edita un documento | Se sube la nueva versión; la anterior se guarda en el historial |
| Local | Se borra un documento o carpeta | Se borra en el remoto y pasa a la papelera durante 30 días |
| Local | Se renombra o se mueve | Se renombra o se mueve en el remoto, conservando el historial |
| Remoto | Un editor de calidad sube o reemplaza un documento desde la web | Baja a todos los equipos locales en la siguiente sincronización |
| Remoto | Un editor de calidad borra desde la web | Se borra en los equipos locales y pasa a la papelera |

- **Frecuencia.** El agente detecta los cambios al guardarse y los envía en menos de 1 minuto. Además compara todo el árbol cada 15 minutos y al arrancar, por si se perdió algún cambio.
- **Conflictos.** Si dos personas cambian el mismo documento antes de sincronizar, gana la última versión guardada. La otra se conserva como versión anterior y se avisa a ambas para que lo revisen. Nunca se pierde una versión sin aviso.
- **Sin conexión.** El agente guarda los cambios pendientes y los envía al volver la red.
- **Seguridad.** El agente se identifica con un token propio de cada equipo, que se puede revocar, y solo envía por HTTPS.

### Requisitos funcionales

| ID | Requisito | Prioridad |
| --- | --- | --- |
| CA-01 | Árbol de carpetas y documentos navegable desde la plataforma | Alta |
| CA-02 | Agente que replica en remoto la estructura y los documentos de la carpeta local | Alta |
| CA-03 | Crear, editar, renombrar y borrar en local se refleja en remoto con el mismo nombre y ruta | Alta |
| CA-04 | Solo los profesores con el rol de editor de calidad pueden crear, editar o borrar desde la web; sus cambios llegan a los equipos locales | Alta |
| CA-05 | Registrar cada documento y cada cambio en la base de datos | Alta |
| CA-06 | Consultar, previsualizar (PDF e imágenes) y descargar documentos | Alta |
| CA-07 | Buscar por nombre, procedimiento, carpeta, fecha y autor del cambio | Alta |
| CA-08 | Todo el profesorado consulta; los profesores con el rol de editor de calidad añaden, editan y borran | Alta |
| CA-09 | Permisos de edición por carpeta | Media |
| CA-10 | Historial de versiones de cada documento y recuperación de una versión anterior | Media |
| CA-11 | Papelera con recuperación durante 30 días | Media |
| CA-12 | Panel de estado de cada agente: última sincronización, cambios pendientes y errores | Media |
| CA-13 | Generar documentos a partir de plantillas con datos de la base de datos (automatización) | Baja |

### Criterios de aceptación

- Un documento nuevo guardado en la carpeta local aparece en la plataforma en menos de 5 minutos, con el mismo nombre y en la misma carpeta.
- Al borrar un documento en local desaparece del remoto, pero se puede recuperar desde la papelera.
- Un profesor sin el rol de editor de calidad no ve botones de editar y recibe acceso denegado si lo intenta por la dirección.
- Tras un conflicto, las dos versiones existen y las dos personas han recibido un aviso.

## 9. Asistente virtual (integrado)

Es un chat presente en todas las aplicaciones que explica paso a paso cómo hacer cada acción y lleva al usuario a la pantalla donde se hace. Sustituye al manual de usuario. Solo responde sobre el uso de la plataforma, y no consulta ni cambia datos.

### Qué hace

- Responde preguntas como "¿cómo pido una ausencia?" con los pasos y un enlace directo a la pantalla.
- Adapta la respuesta a la aplicación abierta y a los roles del usuario: no explica funciones a las que no tiene acceso.
- Ofrece preguntas frecuentes al abrirse, según la pantalla en la que está el usuario.
- Si no sabe la respuesta, lo dice y propone contactar con Administración; la pregunta queda registrada para mejorar el contenido.

### Tecnología (opciones)

El asistente usa un modelo de IA a través de una API externa, especializado en la plataforma. Así no consume recursos del servidor del centro y entiende preguntas escritas con libertad.

| Cómo se especializa | Qué hace |
| --- | --- |
| Instrucciones fijas | Le indican que solo responda sobre el uso de la plataforma, en castellano, y que diga que no sabe cuando no tenga la respuesta |
| Base de conocimiento como contexto | Con cada pregunta se le envían las guías de uso más relacionadas, para que responda con ellas y no invente |
| Contexto del usuario | Recibe la aplicación y la pantalla abiertas y los roles del usuario, nunca sus datos personales |
| Enlaces a pantallas | Cada guía incluye la dirección de su pantalla, y el asistente la devuelve como enlace |

La clave de la API se guarda solo en el servidor, nunca en el navegador. Hay un límite de preguntas por usuario y día para controlar el coste, y el proveedor de IA se elige con el centro.

### Base de conocimiento

- Cada aplicación mantiene sus propias guías de uso en su paquete (una por acción: pasos, pantalla de destino y roles que la ven).
- Al instalar o actualizar una aplicación, sus guías se cargan en el asistente. Así el contenido cambia a la vez que la aplicación.
- Administración puede añadir o corregir respuestas desde un panel.

### Requisitos funcionales

| ID | Requisito | Prioridad |
| --- | --- | --- |
| AV-01 | Chat accesible desde cualquier pantalla de las tres aplicaciones | Alta |
| AV-02 | Explicar paso a paso cada acción de las aplicaciones | Alta |
| AV-03 | Enlace directo a la pantalla donde se realiza la acción | Alta |
| AV-04 | Respuestas filtradas por la aplicación abierta y los roles del usuario | Media |
| AV-05 | Preguntas frecuentes sugeridas según la pantalla | Media |
| AV-06 | Registro de preguntas sin respuesta y valoración útil o no útil | Media |
| AV-07 | Panel para editar la base de conocimiento | Media |

### Criterios de aceptación

- Para cada acción de la sección de requisitos de cada aplicación hay al menos una guía en el asistente.
- Un alumno que pregunta por las guardias recibe que no tiene acceso a esa función.
- En las pruebas con usuarios, al menos 8 de cada 10 preguntas de uso reciben una respuesta correcta.

## 10. Requisitos no funcionales

Se aplican a toda la plataforma. Los valores son propuestas que se validan con el centro.

| ID | Área | Requisito | Cómo se comprueba |
| --- | --- | --- | --- |
| NF-01 | Seguridad | Todo el tráfico va por HTTPS (TLS 1.2 o superior) y HTTP redirige a HTTPS | Prueba con el navegador y un analizador SSL |
| NF-02 | Seguridad | Protección frente a inyección SQL, XSS y CSRF; las bases de datos no son accesibles desde fuera del servidor | Revisión con la lista OWASP Top 10 |
| NF-03 | Seguridad | Los archivos subidos se validan por tipo y tamaño y se guardan fuera de la carpeta pública | Prueba subiendo un archivo no permitido |
| NF-04 | Privacidad | Cumplimiento del RGPD: consentimiento, derecho de acceso y borrado, datos mínimos | Revisión con el centro |
| NF-05 | Recursos | Las tres aplicaciones, el acceso y el asistente funcionan juntos en un servidor de 4 núcleos y 8 GB de RAM | Prueba en un servidor de esas características |
| NF-06 | Rendimiento | Las pantallas cargan en menos de 2 segundos con 50 usuarios a la vez | Prueba de carga |
| NF-07 | Disponibilidad | 99 % en horario lectivo; la caída de una aplicación no afecta a las demás | Página de estado; parar una aplicación y usar las otras |
| NF-08 | Estado | La página de estado muestra cada servicio y avisa por correo a Administración si uno no responde durante 5 minutos | Parar un servicio y comprobar el aviso |
| NF-09 | Copias | Copia diaria de cada base de datos y de los archivos, con 30 días de antigüedad; restauración probada | Restaurar una copia en un servidor de pruebas |
| NF-10 | Migración | Cada aplicación se traslada a otro servidor en menos de 1 hora, sin perder datos ni parar las demás | Prueba de migración antes de la entrega |
| NF-11 | Instalación | Cada aplicación se instala sola, siguiendo su manual, en menos de 30 minutos | Instalación por alguien que no la ha desarrollado |
| NF-12 | Usabilidad | Interfaz en castellano, adaptada a móvil, tableta y ordenador | Prueba en los tres tamaños |
| NF-13 | Accesibilidad | Nivel AA de las pautas WCAG 2.1 | Revisión con una herramienta de accesibilidad |
| NF-14 | Trazabilidad | Las acciones importantes (autorizar, asignar, aprobar, borrar) quedan registradas con usuario y fecha | Revisión del registro |
| NF-15 | Mantenimiento | Código en GitHub, con README por aplicación y pruebas automáticas de las funciones principales | Revisión del repositorio |

## 11. Base de datos y tecnología

El motor es MySQL. Cada componente tiene su propia base de datos, con su propio usuario de MySQL que solo puede acceder a ella. Pueden compartir el mismo servidor MySQL mientras estén en el centro y separarse al migrar.

### Bases de datos y tablas principales

| Base de datos | Tablas principales |
| --- | --- |
| `acceso` | usuarios, roles, usuario\_rol, aplicaciones, permisos, rol\_permiso, sesiones, tokens\_recuperacion, registro\_actividad |
| `guardias` | profesores (id de usuario, departamento, especialidades), departamentos, materias, grupos, aulas, franjas\_horarias, horario, ausencias, ausencia\_horas, guardias, criterios\_prioridad, importaciones, avisos |
| `empleo` | alumnos, curriculums, capacidades, alumno\_capacidad, idiomas, empresas, ofertas, oferta\_capacidad, inscripciones, conversaciones, mensajes, solicitudes\_alta, denuncias |
| `calidad` | carpetas, procedimientos, documentos, versiones, permisos\_carpeta, agentes, eventos\_sincronizacion, papelera |
| `asistente` | guias, preguntas\_frecuentes, preguntas\_sin\_respuesta, valoraciones |

- Las tablas de las aplicaciones guardan el id del usuario del acceso común, sin claves foráneas entre bases distintas.
- Los archivos (CV en PDF, documentos de calidad) se guardan en disco. La base de datos guarda su ruta, tamaño y hash.
- El diagrama entidad-relación de cada base se entrega en la fase de análisis.

### Tecnología propuesta

El centro ha fijado el servidor (Ubuntu Server), Docker y MySQL. El resto lo decide el equipo en la fase de análisis; esta es la propuesta para empezar.

| Capa | Propuesta | Motivo |
| --- | --- | --- |
| Aplicaciones MVC | Un mismo framework MVC para las tres (por ejemplo Laravel, Spring Boot o Express) | Una plantilla común y el mismo código de acceso en todas |
| Base de datos | MySQL 8 | Fijado por el centro |
| Interfaz | Plantillas del framework con un diseño común adaptable a móvil | Aspecto igual en las tres aplicaciones |
| Inicio de sesión | Token firmado (JWT) en cookie segura del dominio | Sirve para todos los subdominios |
| Proxy y HTTPS | Nginx o Traefik con certificados Let's Encrypt o del centro | Un subdominio por aplicación |
| Contenedores | Docker y Docker Compose sobre Ubuntu Server, un contenedor por aplicación | Fijado por el centro; instalación y migración independientes |
| Estado de servicios | Uptime Kuma o similar | Gratuito y ligero |
| Agente de sincronización | Programa ligero multiplataforma (Python o Node) | Se instala en los equipos locales |
| Asistente | Modelo de IA mediante API, con la base de conocimiento como contexto | Decidido por el centro; especializado en la plataforma |
| Repositorio | GitHub con ramas por funcionalidad y Pull Request | Trabajo en equipo |

## 12. Planificación

Se entrega en siete fases. El acceso común va primero porque las tres aplicaciones dependen de él, y después la App 1, que es la que más ahorra al centro. Las fechas se fijan con el calendario del curso; cada fase se cierra con una demostración al centro.

| Fase | Contenido | Entregable | Depende de |
| --- | --- | --- | --- |
| 0. Análisis y diseño | Reunión con el centro, respuestas a las preguntas abiertas, casos de uso, diagramas entidad-relación, bocetos, elección de tecnología | Este PRD validado, diagramas y bocetos | — |
| 1. Infraestructura base | Repositorio, plantilla MVC común, contenedores, proxy, subdominios, HTTPS, página de estado, copias de seguridad | Entorno de pruebas funcionando | Fase 0 |
| 2. Acceso y usuarios | Inicio de sesión único, roles, permisos, CRUD de usuarios, panel de inicio | Acceso común en marcha | Fase 1 |
| 3. App 1: Guardias | Importación de Peñalara, ausencias, autorización, guardias con prioridad, histórico, estadísticas | App 1 probada con el horario real | Fase 2 |
| 4. App 2: Bolsa de empleo | Altas, currículum, ofertas, inscripciones, mensajería | App 2 probada | Fase 2 |
| 5. App 3: Calidad | Árbol, agente de sincronización, consulta, permisos, versiones | App 3 sincronizando con una carpeta real | Fase 2 |
| 6. Asistente | Base de conocimiento de las tres aplicaciones y chat integrado | Asistente en todas las aplicaciones | Fases 3 a 5 |
| 7. Entrega | Pruebas con usuarios, revisión de seguridad, despliegue en el centro, prueba de migración, manuales de instalación, memoria y presentación | Plataforma desplegada en el centro | Fases 3 a 6 |

Las fases 3, 4 y 5 pueden hacerse a la vez si el equipo se reparte por aplicaciones. Si falta tiempo, la entrega mínima es: acceso común, App 1 completa y las funciones de prioridad Alta de las Apps 2 y 3.

### Organización en GitHub

- Un hito por fase y una issue por requisito (usando su ID, por ejemplo "GU-09").
- Etiquetas por aplicación, tipo y prioridad.
- Tablero con las columnas Backlog, Por hacer, En curso, En revisión y Hecho.

## 13. Riesgos, supuestos y preguntas abiertas

### Riesgos

| Riesgo | Probabilidad | Impacto | Medida |
| --- | --- | --- | --- |
| Alcance amplio (acceso, tres apps y asistente) para el tiempo del reto | Alta | Alto | Entrega mínima definida en la sección 12; priorizar los requisitos de prioridad Alta |
| Formato de Peñalara desconocido o distinto al esperado | Media | Alto | Pedir un archivo real en la fase 0; importador separado del resto de la App 1 |
| Servidor del centro con pocos recursos | Media | Medio | Contenedores ligeros; el asistente usa una API externa y no carga el servidor; prueba de recursos (NF-05) |
| Las tres aplicaciones dependen del acceso común | Media | Alto | Entregarlo primero; si cae, las sesiones abiertas siguen valiendo hasta caducar |
| Conflictos o pérdidas en la sincronización documental | Media | Alto | Versiones y papelera; nunca se borra sin copia; pruebas con una carpeta real |
| Exposición de datos personales del alumnado | Baja | Alto | HTTPS, permisos en el servidor, CV fuera de la carpeta pública, revisión OWASP |
| Pérdida de datos al migrar una aplicación | Baja | Alto | Copia previa, script probado y comprobación en la página de estado |
| Sin correo saliente del centro para los avisos | Media | Medio | Avisos dentro de la aplicación siempre; correo cuando esté disponible |

### Supuestos

- El centro aporta un servidor con Ubuntu Server y un dominio con permiso para crear subdominios.
- Peñalara exporta los horarios a un archivo que el centro puede facilitar.
- La copia remota de la documentación está en el servidor de la plataforma, no en un servicio externo.
- "Ver servicios" (enunciado de Eduardo) es la página de estado de las aplicaciones.
- El chatbot que aparece junto a la mensajería (enunciado de Izan) es el mismo asistente de la plataforma, no un chat entre personas.

### Preguntas abiertas para el centro

- [ ] Base de datos: el motor es MySQL; ¿en qué servidor se aloja y quién lo administra?
- [ ] Servidor: es Ubuntu Server con Docker; ¿qué CPU, RAM y disco tiene?
- [ ] Dominios: ¿qué dominio y subdominios se usan, y quién gestiona el DNS y los certificados?
- [ ] Correo: ¿hay un servidor de correo saliente del centro para los avisos?
- [ ] Inicio de sesión: ¿cuentas propias o también la cuenta corporativa (Google o Microsoft)?
- [ ] Peñalara: ¿en qué formato se exportan los horarios? ¿Cómo se identifican las franjas de guardia? ¿Hace falta exportar de vuelta?
- [ ] Ausencias: ¿qué motivos de ausencia se usan?
- [ ] Bolsa de empleo: ¿las ofertas necesitan aprobación de un profesor antes de publicarse? ¿Qué normas de moderación tendrá la mensajería?
- [ ] Calidad: ¿en cuántos equipos está la carpeta local?
- [ ] Calidad: ¿qué documentos se quieren generar automáticamente desde plantillas?
- [ ] Asistente: ¿qué proveedor de IA se usa y quién asume el coste de la API?
