# PRD - Plataforma de aplicaciones del centro (Reto CPIFP Bajo Aragón)

Dec 9, 2026 · @Dudu

## 1. Resumen y contexto

El reto consiste en construir una plataforma web del centro formada por tres aplicaciones independientes (horarios, ausencias y guardias; bolsa de empleo; gestión de calidad y documentación), con un acceso y una gestión de usuarios comunes a todas y un asistente virtual integrado en la plataforma, que funcione con los recursos que ya tiene el centro y pueda migrarse de servidor de forma segura.

Este PRD unifica los dos enunciados recibidos (Eduardo e Izan). Donde difieren, se ha tomado la versión más completa y se ha anotado la duda en la sección 13. Contacto del reto: atorres@cpifpbajoaragon.com.

Este documento es genérico a propósito: fija el alcance de cada apartado y deja marcado lo que se concretará más adelante.

| App | Qué resuelve | Usuarios principales |
| --- | --- | --- |
| Acceso y usuarios (común) | Inicio de sesión, roles, permisos y CRUD de usuarios | Administración, todo el centro |
| App 1: Guardias y ausencias | Horarios, avisos de ausencia, autorización y cobertura de guardias | Profesorado, jefatura de estudios |
| App 2: Bolsa de empleo | Alta de empresas y alumnado, currículum, ofertas y mensajería | Empresas, alumnado, profesorado gestor |
| App 3: Calidad documental | Procedimientos y documentos ISO sincronizados con el entorno local | Calidad, profesorado, personal del centro |
| Asistente virtual (integrado) | Chatbot que guía por la plataforma | Todos los usuarios |

Principio de diseño: cada aplicación sigue el patrón MVC, tiene su propio dominio o subdominio y se instala de forma independiente, de modo que en el futuro pueda separarse sin reescribirse.

## 2. Objetivos, alcance y métricas

La plataforma debe sustituir procesos manuales (avisos de ausencia, reparto de guardias, documentación en carpetas, contacto con empresas) por flujos digitales con trazabilidad, sin exigir infraestructura nueva.

**Objetivos**

- Centralizar el acceso con un único inicio de sesión y permisos por rol.
- Digitalizar el ciclo de ausencias y guardias, con autorización de jefatura y cobertura priorizada.
- Conectar empresas y alumnado en una bolsa de empleo gestionada por profesorado.
- Mantener la documentación de calidad consultable y sincronizada con las carpetas locales.
- Ofrecer un asistente virtual integrado que explique cómo usar la plataforma y sustituya al manual.
- Poder instalar, monitorizar y migrar cada aplicación por separado.

**Alcance y métricas de éxito:** por definir. Se concretarán con el centro a medida que se detalle cada apartado.

## 3. Usuarios, roles y permisos

Se prevén los siguientes perfiles. Un usuario podrá tener varios roles y cada aplicación definirá qué puede hacer cada uno; los permisos concretos se detallarán más adelante.

- **Administración:** crea usuarios y asigna accesos.
- **Jefatura de estudios:** autoriza ausencias y gestiona las guardias.
- **Profesorado:** consulta horarios y solicita ausencias; una parte gestiona la bolsa de empleo (empresas y alumnado).
- **Alumnado:** accede a la bolsa de empleo y a la documentación.
- **Empresas:** se dan de alta en la bolsa de empleo y publican ofertas.
- **Calidad:** unos perfiles solo consultan la documentación y otros pueden añadir, editar y borrar.

Por ahora, toda la documentación es visible para todos los usuarios del centro.

**Tabla provisional de accesos por rol**

Se basa en lo que dicen los enunciados y se ajustará cuando se detallen los permisos. Todos los roles tienen acceso a su perfil y al asistente virtual.

| Rol | Acceso y usuarios | App 1: Guardias y ausencias | App 2: Bolsa de empleo | App 3: Calidad documental |
| --- | --- | --- | --- | --- |
| Administración | Crear, consultar, editar y eliminar usuarios; asignar roles y accesos | Acceso completo; modifica el criterio de prioridad | Acceso completo | Acceso completo |
| Jefatura de estudios | Solo su perfil | Autoriza ausencias, gestiona guardias, histórico y estadísticas | Sin acceso | Consulta |
| Profesorado | Solo su perfil | Consulta su horario y solicita ausencias | Sin acceso | Consulta |
| Profesorado gestor de bolsa | Solo su perfil | Igual que profesorado | Gestiona empresas, alumnado y altas | Consulta |
| Alumnado | Solo su perfil | Sin acceso | Currículum, ofertas y mensajes | Consulta |
| Empresa | Solo su perfil | Sin acceso | Ficha de empresa, ofertas y mensajes | Sin acceso (a confirmar) |
| Calidad (consulta) | Solo su perfil | Sin acceso | Sin acceso | Solo lectura |
| Calidad (edición) | Solo su perfil | Sin acceso | Sin acceso | Añadir, editar y borrar |

## 4. Arquitectura de la plataforma

La plataforma contiene tres aplicaciones MVC independientes que comparten el acceso y la gestión de usuarios; el asistente virtual está integrado dentro de ella. Cada aplicación puede instalarse, vigilarse y trasladarse sin tocar las demás.

&#91;embedded content: arquitectura · 3 aplicaciones, acceso común y asistente integrado\]

Las tres aplicaciones usan el mismo acceso y la misma gestión de usuarios; el resto de su código y sus datos son propios.

**Principios de la plataforma**

- Cada aplicación sigue el patrón MVC y puede instalarse de forma independiente.
- Cada aplicación tiene su propio dominio o subdominio.
- Funciona con los recursos disponibles en el centro.
- Se puede conocer el estado de cada servicio.
- Cada aplicación puede migrarse a otro servidor de forma segura.
- La comunicación es cifrada y segura.

## 5. Acceso y gestión de usuarios (común)

Controla quién entra en la plataforma y qué puede hacer cada persona en sus distintas partes: horarios, ausencias y guardias; bolsa de empleo; y gestión de calidad y documentación. Es común a las tres aplicaciones.

**Funcionalidades previstas**

- Inicio de sesión y control de acceso para alumnado y profesorado.
- Roles con distintos permisos de acceso.
- Alta y gestión de usuarios (crear, consultar, editar y eliminar) y asignación de acceso a cada funcionalidad.

**Por detallar:** método de autenticación y definición de roles y permisos.

## 6. App 1: Horarios, ausencias y guardias

Cuando un profesor avisa de una ausencia, la jefatura de estudios la autoriza y el sistema propone quién cubre cada hora, con prioridad para el profesorado de guardia del mismo departamento.

&#91;embedded content: flujo de ausencia · 7 pasos, 1 decisión\]

Tras la decisión de jefatura, una ausencia rechazada termina ahí; una autorizada genera una guardia por cada hora y sigue hasta que alguien la cubre.

**Funcionalidades previstas**

- Gestión de horarios, ausencias y guardias del profesorado.
- Importación y exportación de datos con el sistema Peñalara.
- El profesor solicita ausencias; cada solicitud genera un aviso y la jefatura de estudios la autoriza.
- Buscador por horas de los profesores de guardia que están libres.
- Prioridad de cobertura: primero el profesorado del mismo departamento que el ausente y, si hay varios del mismo departamento, el que haya hecho menos guardias. El administrador puede modificar este criterio.
- Histórico y estadísticas de guardias.

**Por detallar:** formato de importación, opciones de configuración del criterio de prioridad y estadísticas necesarias.

## 7. App 2: Bolsa de empleo

Punto de encuentro entre empresas, alumnado y profesorado para ofertas de empleo.

**Funcionalidades previstas**

- Alta de empresas, alumnos y profesores mediante solicitud de alta.
- Alumnado: currículum en formato formulario, con sus capacidades, y posibilidad de adjuntar el currículum en PDF.
- Empresas: información de la empresa y publicación de ofertas de empleo con sus características.
- Canal de comunicación directo entre empresa y alumno (mensajería interna y correo electrónico); la conversación puede iniciarla cualquiera de los dos.
- Profesorado con permisos para gestionar tanto empresas como alumnado.

**Por detallar:** campos de los formularios, flujo de aprobación de altas y normas de comunicación.

## 8. App 3: Gestión de calidad y documentación (ISO)

Mantiene la documentación asociada a los procedimientos de calidad (norma ISO), consultable desde la plataforma y sincronizada con la estructura local del centro.

**Funcionalidades previstas**

- Documentación organizada en árbol de carpetas, integrada con la base de datos.
- Documentación siempre sincronizada: cuando una persona modifica un documento en su carpeta local, el cambio pasa al entorno remoto y después al resto de equipos locales, si los hay. Los documentos se suben con el mismo nombre.
- Crear, editar y borrar documentos, reflejando los cambios entre local y remoto.
- Consulta de la documentación desde la plataforma; por ahora es visible para todos.
- Perfiles de solo consulta y perfiles que pueden añadir, editar y borrar.

**Por detallar:** frecuencia de la sincronización, gestión de conflictos si dos personas editan el mismo documento y permisos por carpeta.

## 9. Asistente virtual (integrado)

Chatbot que explica a cada usuario cómo realizar las distintas opciones de las aplicaciones y sustituye al manual de uso. Está integrado dentro de la plataforma, que contiene las tres aplicaciones.

**Funcionalidades previstas**

- Explicar paso a paso cómo hacer cada acción de las aplicaciones, en lugar de un manual de usuario.
- Guiar al usuario por la aplicación hasta donde se realiza cada acción.

**Por detallar:** alcance, tecnología (debe funcionar con los recursos del centro) y base de conocimiento.

## 10. Requisitos no funcionales

Requisitos generales que se aplican a toda la plataforma:

- Comunicación cifrada y segura.
- Funcionamiento con los recursos disponibles en el centro.
- Instalación independiente de cada aplicación, con dominio o subdominio propio.
- Posibilidad de conocer el estado de los servicios.
- Migración segura a otro servidor.
- Importación y exportación de datos sencilla.
- Protección de los datos personales de alumnado, profesorado y empresas.

**Por detallar:** rendimiento, disponibilidad, copias de seguridad y accesibilidad.

## 11. Base de datos y tecnología

El motor de base de datos será MySQL. El modelo de datos y el resto de tecnologías se decidirán con el centro a partir de las necesidades de cada aplicación. Lo fijado hoy es que cada aplicación sigue el patrón MVC y se instala de forma independiente.

## 12. Planificación

Pendiente de definir. El orden de entrega de las aplicaciones y los plazos se acordarán con el centro cuando se detalle cada apartado.

## 13. Riesgos, supuestos y preguntas abiertas

Estos riesgos y dudas se irán cerrando a medida que se detalle cada apartado.

**Riesgos iniciales**

- Alcance amplio (tres aplicaciones, acceso común y asistente) con los recursos limitados del centro.
- Datos personales de alumnado en la bolsa de empleo.
- Dependencia del acceso común por parte de las tres aplicaciones.
- Pérdida de datos al migrar una aplicación a otro servidor.

**Preguntas abiertas**

- [ ] Base de datos: el motor es MySQL; falta concretar en qué servidor se aloja y quién lo administra.
- [ ] Peñalara: ¿en qué formato se exportan los horarios y cómo se identifican las horas de guardia?
- [ ] Prioridad de guardias: ¿qué otros criterios podrá elegir el administrador además de departamento y guardias realizadas?
- [ ] Calidad: ¿con qué frecuencia se sincronizan los equipos locales y cómo se resuelve un conflicto si dos personas editan el mismo documento?
- [ ] Bolsa de empleo: ¿qué normas de uso y moderación tendrá la mensajería entre empresas y alumnado?
- [ ] Asistente: ¿cómo se mantendrá actualizado su contenido cuando cambien las aplicaciones?
- [ ] Dominios: ¿qué dominio y subdominios se usan y quién gestiona DNS y certificados?
- [ ] Correo: ¿hay servidor de correo saliente del centro para los avisos?
- [ ] "Ver servicios" (Eduardo): se ha interpretado como la página de estado de las aplicaciones; confirmar.
- [ ] Documentación visible para todos: ¿incluye a empresas externas? Se ha supuesto que no.
