# Modelo relacional — Proyecto DAW 2

**Base de datos:** única para todos los módulos.  
**Modelo de origen:** `MEI_BD_Proyecto_DAW2.png`.  
**Alcance:** se excluyen Versiones y todas sus relaciones. Se incorporan las aclaraciones confirmadas.

## 1. Modelo relacional

Notación: **PK** = clave primaria; **FK** = clave foránea; **UQ** = clave única; **?** = clave foránea opcional (puede ser NULL). Una PK formada por varios atributos es compuesta.

### 1.1. Usuarios, roles y permisos

| Tabla | Atributos | PK | FK | UQ |
|---|---|---|---|---|
| ALUMNO | id_alumno, nombre, apellido, email, password_hash, direccion, dni | id_alumno | — | dni |
| PROFESOR | id_profesor, nombre, apellido, email, password_hash, direccion, dni, id_departamento? | id_profesor | id_departamento → DEPARTAMENTO | dni |
| EMPRESA | id_empresa, nombre, email, password_hash, direccion, cif | id_empresa | — | cif |
| ROL | id_rol, nombre, descripcion | id_rol | — | — |
| PERMISO | id_permiso, nombre, descripcion, aplicacion | id_permiso | — | — |
| PROFESOR_ROL | id_profesor, id_rol | (id_profesor, id_rol) | id_profesor → PROFESOR; id_rol → ROL | — |
| ROL_PERMISO | id_rol, id_permiso | (id_rol, id_permiso) | id_rol → ROL; id_permiso → PERMISO | — |

Se aplica la transformación descendente de la generalización: USUARIO desaparece y sus atributos se trasladan a ALUMNO, PROFESOR y EMPRESA, con identificadores propios. El apellido solo existe en ALUMNO y PROFESOR. Los roles se asignan exclusivamente a profesores y cada profesor puede tener varios roles.

### 1.2. Horarios, ausencias y guardias

| Tabla | Atributos | PK | FK | UQ |
|---|---|---|---|---|
| DEPARTAMENTO | id_departamento, nombre | id_departamento | — | — |
| MATERIA | id_materia, nombre, id_departamento | id_materia | id_departamento → DEPARTAMENTO | — |
| HORARIO | id_horario, tipo, id_profesor | id_horario | id_profesor → PROFESOR | id_profesor |
| GRUPO | id_grupo | id_grupo | — | — |
| AULA | id_aula, nombre | id_aula | — | — |
| FRANJA_HORARIA | id_horario, id_franja, dia_semana, hora_inicio, hora_fin, id_materia?, id_grupo?, id_aula? | (id_horario, id_franja) | id_horario → HORARIO; id_materia → MATERIA; id_grupo → GRUPO; id_aula → AULA | — |
| AUSENCIA | id_ausencia, fecha, estado, motivo, tareas, id_profesor | id_ausencia | id_profesor → PROFESOR | — |
| AUSENCIA_FRANJA_HORARIA | id_ausencia, id_horario, id_franja | (id_ausencia, id_horario, id_franja) | id_ausencia → AUSENCIA; (id_horario, id_franja) → FRANJA_HORARIA | — |
| GUARDIA | id_guardia, fecha, estado, id_ausencia, id_profesor_guardia | id_guardia | id_ausencia → AUSENCIA; id_profesor_guardia → PROFESOR | id_ausencia |

- Un profesor puede pertenecer como máximo a un departamento; cada materia pertenece a un departamento.
- Cada profesor tiene un único horario. La restricción UQ impide que tenga dos; la obligatoriedad de crearle uno se debe asegurar al gestionar el profesor.
- FRANJA_HORARIA es una entidad débil: su PK incluye el identificador del horario.
- Cada franja puede tener como máximo una materia, un grupo y un aula; los tres vínculos son opcionales.
- Una ausencia corresponde a un profesor, tiene su propia fecha y puede abarcar varias franjas. La tabla AUSENCIA_FRANJA_HORARIA permite reutilizar las franjas semanales en ausencias de diferentes fechas.
- Las franjas vinculadas a una ausencia deben pertenecer al horario del profesor ausente y corresponder al día de la fecha de la ausencia.
- Se conserva la relación 1:1 de AUSENCIA con GUARDIA del diagrama: una ausencia puede quedar sin guardia y cada guardia cubre una ausencia. La ausencia no puede tener más de una guardia en este modelo.
- El profesor ausente se identifica mediante AUSENCIA.id_profesor y el que realiza la guardia mediante GUARDIA.id_profesor_guardia.

### 1.3. Bolsa de empleo y mensajería

| Tabla | Atributos | PK | FK | UQ |
|---|---|---|---|---|
| OFERTA | id_oferta, puesto, descripcion, estado, sueldo, jornada, id_empresa?, id_profesor? | id_oferta | id_empresa → EMPRESA; id_profesor → PROFESOR | — |
| INSCRIPCION | id_alumno, id_oferta | (id_alumno, id_oferta) | id_alumno → ALUMNO; id_oferta → OFERTA | — |
| CONVERSACION | id_conversacion, fecha_inicio, id_alumno, id_empresa | id_conversacion | id_alumno → ALUMNO; id_empresa → EMPRESA | — |
| MENSAJE | id_conversacion, id_mensaje, texto, fecha, adjunto, remitente | (id_conversacion, id_mensaje) | id_conversacion → CONVERSACION | — |

- Una oferta es publicada por una empresa o por un profesor de manera independiente. Las dos FK de OFERTA son opcionales individualmente, pero debe existir exactamente una de ellas (no las dos a la vez).
- INSCRIPCION resuelve la relación N:M entre ALUMNO y OFERTA y evita inscripciones duplicadas.
- Cada conversación corresponde a un alumno y una empresa; puede ser independiente de cualquier oferta.
- MENSAJE es una entidad débil y su clave primaria incluye id_conversacion.
- El atributo remitente solo admite ALUMNO o EMPRESA. La conversación identifica al participante concreto, por lo que no se requiere una FK adicional.

### 1.4. Calidad documental

| Tabla | Atributos | PK | FK | UQ |
|---|---|---|---|---|
| CARPETA | id_carpeta, nombre, ruta, id_carpeta_padre? | id_carpeta | id_carpeta_padre → CARPETA | — |
| DOCUMENTO | id_documento, nombre, ruta, tipo, tamano, hash, id_carpeta | id_documento | id_carpeta → CARPETA | — |
| PROFESOR_CARPETA | id_profesor, id_carpeta | (id_profesor, id_carpeta) | id_profesor → PROFESOR; id_carpeta → CARPETA | — |

- CARPETA se relaciona consigo misma: una carpeta puede contener varias subcarpetas y tener, como máximo, una carpeta padre. Las carpetas raíz no tienen padre.
- Cada documento pertenece obligatoriamente a una carpeta.
- PROFESOR_CARPETA resuelve la relación N:M Consultar entre PROFESOR y CARPETA.
- La jerarquía de carpetas no admite ciclos.

## 2. Transformación de las relaciones del modelo entidad-relación

| Relación original | Transformación al modelo relacional |
|---|---|
| Generalización de Usuario | Transformación descendente: atributos trasladados a ALUMNO, PROFESOR y EMPRESA; se elimina USUARIO |
| Tener_Rol | PROFESOR_ROL |
| Contener_Permisos | ROL_PERMISO |
| Pertenecer | PROFESOR.id_departamento |
| Tener_Materia | MATERIA.id_departamento |
| Tener_Horario | HORARIO.id_profesor (único) |
| Horario_FranjaHoraria | FRANJA_HORARIA.id_horario (parte de la PK) |
| Materia_FranjaHoraria | FRANJA_HORARIA.id_materia |
| Impartir_Grupo | FRANJA_HORARIA.id_grupo |
| Estar | FRANJA_HORARIA.id_aula |
| Faltar | AUSENCIA.id_profesor |
| Durante | AUSENCIA_FRANJA_HORARIA (adaptada a varias franjas) |
| Cubrir | GUARDIA.id_ausencia (único) |
| Profesor que realiza la guardia (confirmación añadida) | GUARDIA.id_profesor_guardia |
| Poner | OFERTA.id_empresa |
| Añadir | OFERTA.id_profesor |
| Inscribir | INSCRIPCION |
| Conversar | CONVERSACION.id_alumno |
| Hablar | CONVERSACION.id_empresa |
| Relación identificadora Conversación–Mensaje | MENSAJE.id_conversacion (parte de la PK) |
| Consultar | PROFESOR_CARPETA |
| Incluye | CARPETA.id_carpeta_padre |
| Tener_Documentos | DOCUMENTO.id_carpeta |

## 3. Observaciones para una futura implementación

- Total de tablas: **23**.
- Las FK a ALUMNO, PROFESOR y EMPRESA referencian sus PK respectivas: id_alumno, id_profesor e id_empresa.
- Las claves foráneas compuestas deben referenciar juntas todas las columnas de la PK compuesta.
- Las restricciones que exigen al menos una fila relacionada (por ejemplo, un horario por profesor o una franja por ausencia) no se garantizan solamente con una FK; deben controlarse al crear los registros.
- Se mantienen los atributos del diagrama y las modificaciones acordadas: fecha de AUSENCIA, ID del profesor de guardia y relación de ausencia con varias franjas.
- Se usan nombres de tablas en singular, mayúsculas y sin tildes; los nombres de columnas emplean snake_case.
- No se añaden tipos de datos, reglas de borrado, restricciones de unicidad para el email ni reglas de exclusividad/totalidad entre subtipos, porque no se han definido expresamente.
- Si en el futuro distintas franjas de una misma ausencia requieren diferentes profesores de guardia, habrá que modificar la relación AUSENCIA–GUARDIA. En esta versión se conserva su cardinalidad 1:1.

## 4. Implementación SQL

El archivo `base_de_datos.sql` implementa este modelo para MySQL 8.0.16 o posterior, en la base `reto_daw`.

- Los identificadores simples son INT AUTO_INCREMENT; los identificadores locales de las entidades débiles se asignan dentro de cada horario o conversación.
- El remitente utiliza ENUM('ALUMNO', 'EMPRESA'). Los días de la semana se representan mediante números del 1 (lunes) al 7 (domingo); el tamaño de documentos se almacena en un entero no negativo (bytes).
- Las longitudes de VARCHAR, los tipos de datos y la opcionalidad de atributos descriptivos son decisiones de implementación iniciales, ajustables cuando se concreten los formularios.
- El SQL deja sin configurar la unicidad global del email y usa el comportamiento restrictivo de las FK, sin borrado en cascada.
- La aplicación debe completar las validaciones entre tablas indicadas en el apartado 1 (por ejemplo, al menos una franja por ausencia, horario y día correspondientes y ausencia de ciclos de carpetas).
