# MODELO RELACIONAL — PROYECTO DAW 2

**Origen:** MEI_BD_Proyecto_DAW21.png y las aclaraciones acordadas.
**Formato:** Ejercicio-LasFuentes-EduardoEgeaAndreu.odt (solo se toma su estructura).
**Alcance:** una base de datos. No incluye control de versiones ni código SQL.

## Modelo relacional

PK: clave primaria (implícitamente no nula). NN: otros atributos obligatorios.
UNIQUE: clave única. FK: clave foránea numerada. CHECK: restricción lógica de dominio.
DEFAULT: valor predeterminado. Los atributos que no pertenecen a la PK ni figuran como NN son opcionales, salvo las restricciones explícitas.
Las restricciones CHECK se expresan a nivel lógico; su sintaxis SQL se determinará más adelante.

### Usuarios, roles y permisos
**Alumno**

```text
Alumno(id_alumno, dni, nombre, apellido, email, password_hash, direccion, cv, estado)
PK:{id_alumno}
NN:{dni, nombre, apellido, email, password_hash, direccion, estado}
UNIQUE:{dni}
UNIQUE:{email}
CHECK: estado IN ('activo', 'inactivo')
DEFAULT: estado = 'activo'
```

**Profesor**

```text
Profesor(id_profesor, dni, nombre, apellido, email, password_hash, direccion, id_departamento)
PK:{id_profesor}
NN:{dni, nombre, apellido, email, password_hash, direccion}
UNIQUE:{dni}
UNIQUE:{email}
FK1:{id_departamento} references Departamento(id_departamento) on update cascade on delete restrict
```

**Empresa**

```text
Empresa(id_empresa, cif, nombre, email, password_hash, direccion)
PK:{id_empresa}
NN:{cif, nombre, email, password_hash, direccion}
UNIQUE:{cif}
UNIQUE:{email}
```

**Rol**

```text
Rol(id_rol, nombre, descripcion)
PK:{id_rol}
NN:{nombre}
UNIQUE:{nombre}
```

**Permiso**

```text
Permiso(id_permiso, nombre, descripcion, aplicacion)
PK:{id_permiso}
NN:{nombre, aplicacion}
UNIQUE:{aplicacion, nombre}
```

**Profesor_Rol**

```text
Profesor_Rol(id_profesor, id_rol)
PK:{id_profesor, id_rol}
FK2:{id_profesor} references Profesor(id_profesor) on update cascade on delete cascade
FK3:{id_rol} references Rol(id_rol) on update cascade on delete cascade
```

**Rol_Permiso**

```text
Rol_Permiso(id_rol, id_permiso)
PK:{id_rol, id_permiso}
FK4:{id_rol} references Rol(id_rol) on update cascade on delete cascade
FK5:{id_permiso} references Permiso(id_permiso) on update cascade on delete cascade
```


### Departamentos, horarios, ausencias y guardias
**Departamento**

```text
Departamento(id_departamento, nombre)
PK:{id_departamento}
NN:{nombre}
UNIQUE:{nombre}
```

**Materia**

```text
Materia(id_materia, nombre, id_departamento)
PK:{id_materia}
NN:{nombre, id_departamento}
FK6:{id_departamento} references Departamento(id_departamento) on update cascade on delete restrict
```

**Horario**

```text
Horario(id_horario, id_profesor)
PK:{id_horario}
NN:{id_profesor}
UNIQUE:{id_profesor}
FK7:{id_profesor} references Profesor(id_profesor) on update cascade on delete restrict
```

**Grupo**

```text
Grupo(id_grupo, nombre)
PK:{id_grupo}
NN:{nombre}
UNIQUE:{nombre}
```

**Aula**

```text
Aula(id_aula, nombre)
PK:{id_aula}
NN:{nombre}
UNIQUE:{nombre}
```

**FranjaHoraria**

```text
FranjaHoraria(id_horario, id_franja, dia_semana, hora_inicio, hora_fin, tipo, id_materia, id_grupo, id_aula)
PK:{id_horario, id_franja}
NN:{dia_semana, hora_inicio, hora_fin, tipo}
FK8:{id_horario} references Horario(id_horario) on update cascade on delete cascade
FK9:{id_materia} references Materia(id_materia) on update cascade on delete restrict
FK10:{id_grupo} references Grupo(id_grupo) on update cascade on delete restrict
FK11:{id_aula} references Aula(id_aula) on update cascade on delete restrict
CHECK: tipo IN ('clase', 'guardia', 'otras')
CHECK: hora_inicio < hora_fin
CHECK: dia_semana pertenece a los dias de la semana
```

**Ausencia**

```text
Ausencia(id_ausencia, id_profesor, fecha_inicio, fecha_fin, estado, motivo)
PK:{id_ausencia}
NN:{id_profesor, fecha_inicio, fecha_fin, estado, motivo}
FK12:{id_profesor} references Profesor(id_profesor) on update cascade on delete restrict
CHECK: fecha_inicio <= fecha_fin
CHECK: estado IN ('pendiente', 'aprobada', 'rechazada', 'cancelada')
```

**Ausencia_FranjaHoraria**

```text
Ausencia_FranjaHoraria(id_ausencia, id_horario, id_franja, fecha, tareas, requiere_guardia)
PK:{id_ausencia, id_horario, id_franja, fecha}
NN:{tareas, requiere_guardia}
FK13:{id_ausencia} references Ausencia(id_ausencia) on update cascade on delete cascade
FK14:{id_horario, id_franja} references FranjaHoraria(id_horario, id_franja) on update cascade on delete restrict
CHECK: requiere_guardia IN (verdadero, falso)
```

**Guardia**

```text
Guardia(id_guardia, id_ausencia, id_horario, id_franja, fecha, id_profesor_guardia, estado)
PK:{id_guardia}
NN:{id_ausencia, id_horario, id_franja, fecha, estado}
UNIQUE:{id_ausencia, id_horario, id_franja, fecha}
FK15:{id_ausencia, id_horario, id_franja, fecha} references Ausencia_FranjaHoraria(id_ausencia, id_horario, id_franja, fecha) on update cascade on delete restrict
FK16:{id_profesor_guardia} references Profesor(id_profesor) on update cascade on delete restrict
CHECK: estado IN ('pendiente', 'asignada', 'realizada', 'cancelada', 'profesor_no_asignado')
```


### Bolsa de empleo y mensajería
**Oferta**

```text
Oferta(id_oferta, id_empresa, puesto, descripcion, estado, sueldo, jornada, fecha_publicacion)
PK:{id_oferta}
NN:{id_empresa, puesto, descripcion, estado, jornada, fecha_publicacion}
FK17:{id_empresa} references Empresa(id_empresa) on update cascade on delete restrict
CHECK: estado IN ('activa', 'cerrada', 'cancelada')
CHECK: jornada IN ('completa', 'parcial', 'otras')
```

**Inscripcion**

```text
Inscripcion(id_alumno, id_oferta, fecha_inscripcion)
PK:{id_alumno, id_oferta}
NN:{fecha_inscripcion}
FK18:{id_alumno} references Alumno(id_alumno) on update cascade on delete restrict
FK19:{id_oferta} references Oferta(id_oferta) on update cascade on delete restrict
```

**Conversacion**

```text
Conversacion(id_conversacion, id_alumno, id_oferta, fecha_inicio)
PK:{id_conversacion}
NN:{id_alumno, id_oferta, fecha_inicio}
UNIQUE:{id_alumno, id_oferta}
FK20:{id_alumno, id_oferta} references Inscripcion(id_alumno, id_oferta) on update cascade on delete restrict
```

**Mensaje**

```text
Mensaje(id_conversacion, id_mensaje, texto, fecha, remitente)
PK:{id_conversacion, id_mensaje}
NN:{texto, fecha, remitente}
FK21:{id_conversacion} references Conversacion(id_conversacion) on update cascade on delete cascade
CHECK: remitente IN ('ALUMNO', 'EMPRESA')
```


### Chatbot de ayuda
**Conversacion_Chatbot**

```text
Conversacion_Chatbot(id_conversacion_chatbot, id_alumno, id_profesor, id_empresa, fecha_inicio)
PK:{id_conversacion_chatbot}
NN:{fecha_inicio}
UNIQUE:{id_alumno}
UNIQUE:{id_profesor}
UNIQUE:{id_empresa}
FK22:{id_alumno} references Alumno(id_alumno) on update cascade on delete restrict
FK23:{id_profesor} references Profesor(id_profesor) on update cascade on delete restrict
FK24:{id_empresa} references Empresa(id_empresa) on update cascade on delete restrict
CHECK: Exactamente uno de {id_alumno, id_profesor, id_empresa} debe ser no nulo
```

**Mensaje_Usuario**

```text
Mensaje_Usuario(id_conversacion_chatbot, id_mensaje_usuario, texto, fecha)
PK:{id_conversacion_chatbot, id_mensaje_usuario}
NN:{texto, fecha}
FK25:{id_conversacion_chatbot} references Conversacion_Chatbot(id_conversacion_chatbot) on update cascade on delete cascade
```

**Mensaje_Bot**

```text
Mensaje_Bot(id_conversacion_chatbot, id_mensaje_bot, texto, fecha)
PK:{id_conversacion_chatbot, id_mensaje_bot}
NN:{texto, fecha}
FK26:{id_conversacion_chatbot} references Conversacion_Chatbot(id_conversacion_chatbot) on update cascade on delete cascade
```


### Gestión documental
**Carpeta**

```text
Carpeta(id_carpeta, nombre, ruta, id_carpeta_padre)
PK:{id_carpeta}
NN:{nombre, ruta}
UNIQUE:{id_carpeta_padre, nombre}
FK27:{id_carpeta_padre} references Carpeta(id_carpeta) on update cascade on delete restrict
```

**Documento**

```text
Documento(id_documento, id_carpeta, nombre, ruta, tipo, tamano, hash, fecha_subida)
PK:{id_documento}
NN:{id_carpeta, nombre, ruta, tipo, tamano, hash, fecha_subida}
UNIQUE:{id_carpeta, nombre}
FK28:{id_carpeta} references Carpeta(id_carpeta) on update cascade on delete restrict
```

**Rol_Carpeta**

```text
Rol_Carpeta(id_rol, id_carpeta)
PK:{id_rol, id_carpeta}
FK29:{id_rol} references Rol(id_rol) on update cascade on delete cascade
FK30:{id_carpeta} references Carpeta(id_carpeta) on update cascade on delete cascade
```

## Reglas de integridad complementarias

Las siguientes reglas son parte del modelo, pero requieren comprobaciones entre filas o tablas, o lógica de aplicación. No se representan como una FK o un CHECK simple.

### Usuarios y permisos

- Se aplica la transformación descendente de Usuario: desaparece la tabla Usuario y se trasladan sus atributos a Alumno, Profesor y Empresa. Apellido solo figura en Alumno y Profesor.
- El email no puede repetirse en ninguna de las tres tablas. Las restricciones UNIQUE de cada tabla son locales; la aplicación debe validar las tres conjuntamente, incluyendo altas y modificaciones, y evitar altas simultáneas incompatibles.
- DNI es único en cada tabla de personas; CIF es único en Empresa. Los identificadores son propios de cada tabla.
- El CV es la ruta de un único archivo PDF, opcional en el perfil y obligatorio para inscribirse. Una nueva subida reemplaza al anterior.
- El alumno inactivo puede iniciar sesión y consultar ofertas, pero no puede inscribirse ni recibir notificaciones de ofertas. No se añade tabla de notificaciones.
- Solo los profesores tienen roles. Pueden tener cero o varios; cada rol puede contener varios permisos y un permiso puede figurar en varios roles.
- Los permisos se identifican por nombre y aplicación; el módulo documental distingue consultar, subir, modificar y eliminar.

### Horarios, ausencias y guardias

- Un profesor puede pertenecer a un departamento como máximo; cada materia pertenece necesariamente a un departamento.
- Cada profesor tiene un único horario. UNIQUE impide duplicarlo; la aplicación debe garantizar que exista.
- FranjaHoraria depende de Horario. La materia, el grupo y el aula son opcionales. El tipo se almacena en la franja, no en el horario.
- Una ausencia corresponde a un único profesor y puede abarcar varios días y franjas. Cada ocurrencia se identifica por su fecha concreta y la clave compuesta de FranjaHoraria. La fecha es parte de la PK para distinguir semanas distintas.
- Cada ausencia debe incluir al menos una franja. Su fecha debe estar entre fecha_inicio y fecha_fin; el día debe coincidir con dia_semana y su horario debe pertenecer al profesor ausente.
- El motivo es obligatorio en Ausencia y las tareas son obligatorias por cada franja de ausencia.
- Si requiere_guardia es falso, la franja no requiere sustitución. Si es verdadero, puede crearse una guardia aún sin sustituto. Solo se permite una guardia por ocurrencia.
- El profesor ausente se obtiene mediante Ausencia; el sustituto se guarda aparte en Guardia.id_profesor_guardia, que admite NULL mientras no esté asignado. Una guardia asignada o realizada necesita profesor sustituto.
- Guardia.fecha forma parte de la FK que identifica la ocurrencia de ausencia: es la fecha concreta cubierta, no una copia independiente sin relación.

### Empleo y conversaciones

- Todas las ofertas pertenecen a una empresa registrada, incluso si las publica un profesor en su representación. No se almacena quién fue el profesor que publicó la oferta.
- Los alumnos activos necesitan CV para inscribirse; la PK de Inscripcion impide inscripciones repetidas. No se registra estado de inscripción.
- Solo la empresa titular de la oferta puede iniciar una conversación con un alumno inscrito en ella. La FK compuesta de Conversacion identifica esa inscripción y UNIQUE permite una sola conversación por alumno y oferta.
- La empresa se obtiene mediante Oferta.id_empresa; no se duplica su identificador en Conversacion.
- Los alumnos y las empresas pueden escribir en conversaciones de ofertas activas. No se inicia ni continúa la conversación cuando la oferta está cerrada o cancelada.
- Mensaje es una entidad débil de Conversacion. Remitente identifica cuál de sus dos participantes escribió. No se permiten archivos adjuntos ni se registra el estado de lectura.
- Se conserva el historial sin borrados automáticos de las conversaciones de empleo, salvo las operaciones autorizadas que se definan en la aplicación.

### Chatbot

- Asistente de ayuda sobre la utilización de la aplicación, no un chat de propósito general.
- Una conversación pertenece exactamente a un alumno, profesor o empresa; las tres FK alternativas, el CHECK de exclusividad y las tres restricciones UNIQUE aseguran que cada usuario tenga como máximo una conversación.
- Los mensajes del usuario y del bot se guardan por separado y pertenecen a la conversación. No se almacena remitente adicional ni adjuntos.
- No hay título de conversación ni borrado manual por el usuario.
- La aplicación elimina automáticamente toda la conversación tras un año desde el último mensaje del usuario o del bot. Los mensajes dependientes se eliminan en cascada. La fecha del último mensaje se obtiene consultando las dos tablas de mensajes; si queda vacía, se toma fecha_inicio como referencia.

### Gestión documental

- El acceso corresponde exclusivamente a profesores. Se obtiene consultando Profesor_Rol, Rol_Carpeta y Rol_Permiso; no se duplica la asignación de acceso en una tabla Profesor_Carpeta.
- Rol_Carpeta determina a qué carpetas accede cada rol. La aplicación comprueba los permisos de la acción solicitada y también el acceso heredado de las carpetas antecesoras. Se admite que distintos roles tengan acceso a distintas carpetas.
- Las carpetas raíz no tienen padre. Una carpeta puede contener documentos y subcarpetas. La jerarquía no puede contener ciclos.
- No se permite repetir el nombre de una subcarpeta dentro del mismo padre. La aplicación debe comprobar también los nombres de las carpetas raíz porque UNIQUE sobre una FK nula puede permitir duplicados.
- Cada documento pertenece obligatoriamente a una carpeta. No se permite repetir el nombre de documento en ella; sí en distintas carpetas.
- Los documentos se guardan fuera de la base de datos y se registran sus metadatos y fecha de subida. Las carpetas no tienen fecha y los documentos no almacenan el profesor que los subió.
- No se incluye la entidad Versiones ni sus relaciones.

### Actualizaciones y eliminaciones

- Se aplica ON UPDATE CASCADE en todas las FK. ON DELETE RESTRICT es la norma general para evitar borrados de información con dependencias.
- Se aplica ON DELETE CASCADE en relaciones auxiliares de asignación de roles, permisos y carpetas, y en dependencias de composición (franjas del horario, franjas de ausencia y mensajes de las conversaciones). Si una franja está referenciada por una ausencia o una guardia, una FK restrictiva impide perder ese historial mediante un borrado en cascada.
- Las operaciones sobre archivos físicos (CV y documentos) requieren coordinación con la base de datos.
- Los tipos físicos, longitudes, índices adicionales, transacciones y mecanismos de validación concretos se definirán en la fase SQL.

**Total: 26 tablas y 30 claves foráneas.**
