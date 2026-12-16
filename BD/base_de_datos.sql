-- Proyecto DAW 2: modelo relacional
-- MySQL 8.0.16+ (InnoDB; utf8mb4).
-- Para importar en una base vacia. No borra tablas ni inserta datos.
-- La entidad Usuario se elimina por generalizacion descendente.
-- No se incluyen Versiones ni sus relaciones.

CREATE DATABASE IF NOT EXISTS reto_daw
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE reto_daw;

-- 1. Usuarios, departamentos, roles y permisos

CREATE TABLE DEPARTAMENTO (
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE ALUMNO (
    id_alumno INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    apellido VARCHAR(150) NOT NULL,
    email VARCHAR(254) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    dni VARCHAR(9) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE PROFESOR (
    id_profesor INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    apellido VARCHAR(150) NOT NULL,
    email VARCHAR(254) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    dni VARCHAR(9) NOT NULL UNIQUE,
    id_departamento INT NULL,
    FOREIGN KEY (id_departamento) REFERENCES DEPARTAMENTO(id_departamento)
) ENGINE=InnoDB;

CREATE TABLE EMPRESA (
    id_empresa INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    email VARCHAR(254) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    direccion VARCHAR(255) NOT NULL,
    cif VARCHAR(9) NOT NULL UNIQUE
) ENGINE=InnoDB;

CREATE TABLE ROL (
    id_rol INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT NULL
) ENGINE=InnoDB;

CREATE TABLE PERMISO (
    id_permiso INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT NULL,
    aplicacion VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE PROFESOR_ROL (
    id_profesor INT NOT NULL,
    id_rol INT NOT NULL,
    PRIMARY KEY (id_profesor, id_rol),
    FOREIGN KEY (id_profesor) REFERENCES PROFESOR(id_profesor),
    FOREIGN KEY (id_rol) REFERENCES ROL(id_rol)
) ENGINE=InnoDB;

CREATE TABLE ROL_PERMISO (
    id_rol INT NOT NULL,
    id_permiso INT NOT NULL,
    PRIMARY KEY (id_rol, id_permiso),
    FOREIGN KEY (id_rol) REFERENCES ROL(id_rol),
    FOREIGN KEY (id_permiso) REFERENCES PERMISO(id_permiso)
) ENGINE=InnoDB;

-- 2. Horarios, ausencias y guardias

CREATE TABLE MATERIA (
    id_materia INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    id_departamento INT NOT NULL,
    FOREIGN KEY (id_departamento) REFERENCES DEPARTAMENTO(id_departamento)
) ENGINE=InnoDB;

CREATE TABLE HORARIO (
    id_horario INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(50) NOT NULL,
    id_profesor INT NOT NULL UNIQUE,
    FOREIGN KEY (id_profesor) REFERENCES PROFESOR(id_profesor)
) ENGINE=InnoDB;

CREATE TABLE GRUPO (
    id_grupo INT AUTO_INCREMENT PRIMARY KEY
) ENGINE=InnoDB;

CREATE TABLE AULA (
    id_aula INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL
) ENGINE=InnoDB;

CREATE TABLE FRANJA_HORARIA (
    id_horario INT NOT NULL,
    id_franja INT NOT NULL,
    dia_semana TINYINT UNSIGNED NOT NULL,
    hora_inicio TIME NOT NULL,
    hora_fin TIME NOT NULL,
    id_materia INT NULL,
    id_grupo INT NULL,
    id_aula INT NULL,
    PRIMARY KEY (id_horario, id_franja),
    FOREIGN KEY (id_horario) REFERENCES HORARIO(id_horario),
    FOREIGN KEY (id_materia) REFERENCES MATERIA(id_materia),
    FOREIGN KEY (id_grupo) REFERENCES GRUPO(id_grupo),
    FOREIGN KEY (id_aula) REFERENCES AULA(id_aula),
    CONSTRAINT chk_franja_dia CHECK (dia_semana BETWEEN 1 AND 7),
    CONSTRAINT chk_franja_horas CHECK (hora_inicio < hora_fin)
    -- dia_semana: 1 = lunes, 7 = domingo
) ENGINE=InnoDB;

CREATE TABLE AUSENCIA (
    id_ausencia INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    estado VARCHAR(50) NOT NULL,
    motivo TEXT NULL,
    tareas TEXT NULL,
    id_profesor INT NOT NULL,
    FOREIGN KEY (id_profesor) REFERENCES PROFESOR(id_profesor)
) ENGINE=InnoDB;

CREATE TABLE AUSENCIA_FRANJA_HORARIA (
    id_ausencia INT NOT NULL,
    id_horario INT NOT NULL,
    id_franja INT NOT NULL,
    PRIMARY KEY (id_ausencia, id_horario, id_franja),
    FOREIGN KEY (id_ausencia) REFERENCES AUSENCIA(id_ausencia),
    FOREIGN KEY (id_horario, id_franja)
        REFERENCES FRANJA_HORARIA(id_horario, id_franja)
) ENGINE=InnoDB;

CREATE TABLE GUARDIA (
    id_guardia INT AUTO_INCREMENT PRIMARY KEY,
    fecha DATE NOT NULL,
    estado VARCHAR(50) NOT NULL,
    id_ausencia INT NOT NULL UNIQUE,
    id_profesor_guardia INT NOT NULL,
    FOREIGN KEY (id_ausencia) REFERENCES AUSENCIA(id_ausencia),
    FOREIGN KEY (id_profesor_guardia) REFERENCES PROFESOR(id_profesor)
) ENGINE=InnoDB;

-- 3. Bolsa de empleo y mensajeria

CREATE TABLE OFERTA (
    id_oferta INT AUTO_INCREMENT PRIMARY KEY,
    puesto VARCHAR(150) NOT NULL,
    descripcion TEXT NULL,
    estado VARCHAR(50) NOT NULL,
    sueldo DECIMAL(10,2) NULL,
    jornada VARCHAR(100) NULL,
    id_empresa INT NULL,
    id_profesor INT NULL,
    FOREIGN KEY (id_empresa) REFERENCES EMPRESA(id_empresa),
    FOREIGN KEY (id_profesor) REFERENCES PROFESOR(id_profesor),
    CONSTRAINT chk_oferta_publicador CHECK (
        (id_empresa IS NOT NULL AND id_profesor IS NULL)
        OR
        (id_empresa IS NULL AND id_profesor IS NOT NULL)
    ),
    CONSTRAINT chk_oferta_sueldo CHECK (sueldo >= 0)
) ENGINE=InnoDB;

CREATE TABLE INSCRIPCION (
    id_alumno INT NOT NULL,
    id_oferta INT NOT NULL,
    PRIMARY KEY (id_alumno, id_oferta),
    FOREIGN KEY (id_alumno) REFERENCES ALUMNO(id_alumno),
    FOREIGN KEY (id_oferta) REFERENCES OFERTA(id_oferta)
) ENGINE=InnoDB;

CREATE TABLE CONVERSACION (
    id_conversacion INT AUTO_INCREMENT PRIMARY KEY,
    fecha_inicio DATETIME NOT NULL,
    id_alumno INT NOT NULL,
    id_empresa INT NOT NULL,
    FOREIGN KEY (id_alumno) REFERENCES ALUMNO(id_alumno),
    FOREIGN KEY (id_empresa) REFERENCES EMPRESA(id_empresa)
) ENGINE=InnoDB;

CREATE TABLE MENSAJE (
    id_conversacion INT NOT NULL,
    id_mensaje INT NOT NULL,
    texto TEXT NULL,
    fecha DATETIME NOT NULL,
    adjunto VARCHAR(1024) NULL,
    remitente ENUM('ALUMNO', 'EMPRESA') NOT NULL,
    PRIMARY KEY (id_conversacion, id_mensaje),
    FOREIGN KEY (id_conversacion) REFERENCES CONVERSACION(id_conversacion),
    CONSTRAINT chk_mensaje_remitente CHECK (remitente IN ('ALUMNO', 'EMPRESA'))
) ENGINE=InnoDB;

-- 4. Calidad documental

CREATE TABLE CARPETA (
    id_carpeta INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    ruta VARCHAR(1024) NOT NULL,
    id_carpeta_padre INT NULL,
    FOREIGN KEY (id_carpeta_padre) REFERENCES CARPETA(id_carpeta)
) ENGINE=InnoDB;

CREATE TABLE DOCUMENTO (
    id_documento INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(255) NOT NULL,
    ruta VARCHAR(1024) NOT NULL,
    tipo VARCHAR(150) NOT NULL,
    tamano BIGINT UNSIGNED NOT NULL,
    hash VARCHAR(255) NOT NULL,
    id_carpeta INT NOT NULL,
    FOREIGN KEY (id_carpeta) REFERENCES CARPETA(id_carpeta)
) ENGINE=InnoDB;

CREATE TABLE PROFESOR_CARPETA (
    id_profesor INT NOT NULL,
    id_carpeta INT NOT NULL,
    PRIMARY KEY (id_profesor, id_carpeta),
    FOREIGN KEY (id_profesor) REFERENCES PROFESOR(id_profesor),
    FOREIGN KEY (id_carpeta) REFERENCES CARPETA(id_carpeta)
) ENGINE=InnoDB;

-- Notas para la aplicacion:
-- * id_mensaje e id_franja se asignan por conversacion y horario respectivamente.
-- * Al crear un profesor, crear tambien su horario; al crear una ausencia,
--   asociar al menos una franja. Verificar profesor y dia de las franjas.
-- * Impedir ciclos de carpetas en las operaciones de alta y movimiento.
-- * Guardar hashes de contrasenas, nunca contrasenas en texto plano.
-- * No se presupone que los emails sean unicos globalmente ni se fijan
--   valores de estado, tipo o jornada hasta que se definan.
-- * No hay borrado en cascada: las FK usan el comportamiento restrictivo
--   por defecto.
