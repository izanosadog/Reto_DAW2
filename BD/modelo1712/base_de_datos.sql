-- PROYECTO DAW 2: base de datos a partir de MODELO_RELACIONAL.md
-- Motor MySQL 8.0.16 o superior (InnoDB).
-- Instalacion inicial: ejecutar en una base vacia. No borra tablas ni datos.
-- Si ya existe un esquema anterior con el mismo nombre, usar otro nombre
-- de base o preparar una migracion; este archivo NO es una migracion.
-- 26 tablas, 30 claves foraneas. Sin datos de ejemplo ni usuarios precreados.
-- Identificadores simples: INT UNSIGNED AUTO_INCREMENT.
-- Identificadores de entidades debiles: asignacion local por la aplicacion.
-- Dia de semana: 1=lunes, 2=martes, ..., 7=domingo.
-- Tamano de fichero: bytes. Sueldo: importe decimal (periodicidad no definida).
-- Fechas de eventos: DATETIME; dias de ausencia y guardia: DATE.
-- Validaciones de dominio en MySQL y reglas de negocio al final del archivo.

CREATE DATABASE IF NOT EXISTS `reto_daw`
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_0900_ai_ci;
USE `reto_daw`;

SET NAMES utf8mb4;

CREATE TABLE `Alumno` (
    `id_alumno` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `dni` VARCHAR(15) NOT NULL,
    `nombre` VARCHAR(150) NOT NULL,
    `apellido` VARCHAR(150) NOT NULL,
    `email` VARCHAR(254) NOT NULL,
    `password_hash` VARCHAR(255) NOT NULL,
    `direccion` VARCHAR(255) NOT NULL,
    `cv` VARCHAR(1024) NULL,
    `estado` VARCHAR(30) NOT NULL DEFAULT 'activo',
    PRIMARY KEY (`id_alumno`),
    CONSTRAINT `uq_alumno_1` UNIQUE (`dni`),
    CONSTRAINT `uq_alumno_2` UNIQUE (`email`),
    CONSTRAINT `ck_alumno_1` CHECK (estado IN ('activo', 'inactivo'))
) ENGINE=InnoDB;

CREATE TABLE `Empresa` (
    `id_empresa` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `cif` VARCHAR(15) NOT NULL,
    `nombre` VARCHAR(150) NOT NULL,
    `email` VARCHAR(254) NOT NULL,
    `password_hash` VARCHAR(255) NOT NULL,
    `direccion` VARCHAR(255) NOT NULL,
    PRIMARY KEY (`id_empresa`),
    CONSTRAINT `uq_empresa_1` UNIQUE (`cif`),
    CONSTRAINT `uq_empresa_2` UNIQUE (`email`)
) ENGINE=InnoDB;

CREATE TABLE `Rol` (
    `id_rol` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(150) NOT NULL,
    `descripcion` TEXT NULL,
    PRIMARY KEY (`id_rol`),
    CONSTRAINT `uq_rol_1` UNIQUE (`nombre`)
) ENGINE=InnoDB;

CREATE TABLE `Permiso` (
    `id_permiso` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(150) NOT NULL,
    `descripcion` TEXT NULL,
    `aplicacion` VARCHAR(100) NOT NULL,
    PRIMARY KEY (`id_permiso`),
    CONSTRAINT `uq_permiso_1` UNIQUE (`aplicacion`, `nombre`)
) ENGINE=InnoDB;

CREATE TABLE `Departamento` (
    `id_departamento` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(150) NOT NULL,
    PRIMARY KEY (`id_departamento`),
    CONSTRAINT `uq_departamento_1` UNIQUE (`nombre`)
) ENGINE=InnoDB;

CREATE TABLE `Grupo` (
    `id_grupo` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(150) NOT NULL,
    PRIMARY KEY (`id_grupo`),
    CONSTRAINT `uq_grupo_1` UNIQUE (`nombre`)
) ENGINE=InnoDB;

CREATE TABLE `Aula` (
    `id_aula` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(150) NOT NULL,
    PRIMARY KEY (`id_aula`),
    CONSTRAINT `uq_aula_1` UNIQUE (`nombre`)
) ENGINE=InnoDB;

CREATE TABLE `Carpeta` (
    `id_carpeta` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(150) NOT NULL,
    `ruta` VARCHAR(1024) NOT NULL,
    `id_carpeta_padre` INT UNSIGNED NULL,
    PRIMARY KEY (`id_carpeta`),
    CONSTRAINT `uq_carpeta_1` UNIQUE (`id_carpeta_padre`, `nombre`),
    CONSTRAINT `fk_27` FOREIGN KEY (`id_carpeta_padre`) REFERENCES `Carpeta` (`id_carpeta`) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE `Profesor` (
    `id_profesor` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `dni` VARCHAR(15) NOT NULL,
    `nombre` VARCHAR(150) NOT NULL,
    `apellido` VARCHAR(150) NOT NULL,
    `email` VARCHAR(254) NOT NULL,
    `password_hash` VARCHAR(255) NOT NULL,
    `direccion` VARCHAR(255) NOT NULL,
    `id_departamento` INT UNSIGNED NULL,
    PRIMARY KEY (`id_profesor`),
    CONSTRAINT `uq_profesor_1` UNIQUE (`dni`),
    CONSTRAINT `uq_profesor_2` UNIQUE (`email`),
    CONSTRAINT `fk_1` FOREIGN KEY (`id_departamento`) REFERENCES `Departamento` (`id_departamento`) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE `Rol_Permiso` (
    `id_rol` INT UNSIGNED NOT NULL,
    `id_permiso` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id_rol`, `id_permiso`),
    CONSTRAINT `fk_4` FOREIGN KEY (`id_rol`) REFERENCES `Rol` (`id_rol`) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT `fk_5` FOREIGN KEY (`id_permiso`) REFERENCES `Permiso` (`id_permiso`) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `Materia` (
    `id_materia` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `nombre` VARCHAR(150) NOT NULL,
    `id_departamento` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id_materia`),
    CONSTRAINT `fk_6` FOREIGN KEY (`id_departamento`) REFERENCES `Departamento` (`id_departamento`) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE `Oferta` (
    `id_oferta` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `id_empresa` INT UNSIGNED NOT NULL,
    `puesto` VARCHAR(150) NOT NULL,
    `descripcion` TEXT NOT NULL,
    `estado` VARCHAR(30) NOT NULL,
    `sueldo` DECIMAL(12,2) NULL,
    `jornada` VARCHAR(20) NOT NULL,
    `fecha_publicacion` DATETIME NOT NULL,
    PRIMARY KEY (`id_oferta`),
    CONSTRAINT `fk_17` FOREIGN KEY (`id_empresa`) REFERENCES `Empresa` (`id_empresa`) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `ck_oferta_1` CHECK (estado IN ('activa', 'cerrada', 'cancelada')),
    CONSTRAINT `ck_oferta_2` CHECK (jornada IN ('completa', 'parcial', 'otras'))
) ENGINE=InnoDB;

CREATE TABLE `Documento` (
    `id_documento` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `id_carpeta` INT UNSIGNED NOT NULL,
    `nombre` VARCHAR(150) NOT NULL,
    `ruta` VARCHAR(1024) NOT NULL,
    `tipo` VARCHAR(100) NOT NULL,
    `tamano` BIGINT UNSIGNED NOT NULL,
    `hash` VARCHAR(128) NOT NULL,
    `fecha_subida` DATETIME NOT NULL,
    PRIMARY KEY (`id_documento`),
    CONSTRAINT `uq_documento_1` UNIQUE (`id_carpeta`, `nombre`),
    CONSTRAINT `fk_28` FOREIGN KEY (`id_carpeta`) REFERENCES `Carpeta` (`id_carpeta`) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE `Rol_Carpeta` (
    `id_rol` INT UNSIGNED NOT NULL,
    `id_carpeta` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id_rol`, `id_carpeta`),
    CONSTRAINT `fk_29` FOREIGN KEY (`id_rol`) REFERENCES `Rol` (`id_rol`) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT `fk_30` FOREIGN KEY (`id_carpeta`) REFERENCES `Carpeta` (`id_carpeta`) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `Profesor_Rol` (
    `id_profesor` INT UNSIGNED NOT NULL,
    `id_rol` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id_profesor`, `id_rol`),
    CONSTRAINT `fk_2` FOREIGN KEY (`id_profesor`) REFERENCES `Profesor` (`id_profesor`) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT `fk_3` FOREIGN KEY (`id_rol`) REFERENCES `Rol` (`id_rol`) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `Horario` (
    `id_horario` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `id_profesor` INT UNSIGNED NOT NULL,
    PRIMARY KEY (`id_horario`),
    CONSTRAINT `uq_horario_1` UNIQUE (`id_profesor`),
    CONSTRAINT `fk_7` FOREIGN KEY (`id_profesor`) REFERENCES `Profesor` (`id_profesor`) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE `Ausencia` (
    `id_ausencia` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `id_profesor` INT UNSIGNED NOT NULL,
    `fecha_inicio` DATE NOT NULL,
    `fecha_fin` DATE NOT NULL,
    `estado` VARCHAR(30) NOT NULL,
    `motivo` TEXT NOT NULL,
    PRIMARY KEY (`id_ausencia`),
    CONSTRAINT `fk_12` FOREIGN KEY (`id_profesor`) REFERENCES `Profesor` (`id_profesor`) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `ck_ausencia_1` CHECK (fecha_inicio <= fecha_fin),
    CONSTRAINT `ck_ausencia_2` CHECK (estado IN ('pendiente', 'aprobada', 'rechazada', 'cancelada'))
) ENGINE=InnoDB;

CREATE TABLE `Inscripcion` (
    `id_alumno` INT UNSIGNED NOT NULL,
    `id_oferta` INT UNSIGNED NOT NULL,
    `fecha_inscripcion` DATETIME NOT NULL,
    PRIMARY KEY (`id_alumno`, `id_oferta`),
    CONSTRAINT `fk_18` FOREIGN KEY (`id_alumno`) REFERENCES `Alumno` (`id_alumno`) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `fk_19` FOREIGN KEY (`id_oferta`) REFERENCES `Oferta` (`id_oferta`) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE `Conversacion_Chatbot` (
    `id_conversacion_chatbot` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `id_alumno` INT UNSIGNED NULL,
    `id_profesor` INT UNSIGNED NULL,
    `id_empresa` INT UNSIGNED NULL,
    `fecha_inicio` DATETIME NOT NULL,
    PRIMARY KEY (`id_conversacion_chatbot`),
    CONSTRAINT `uq_conversacion_chatbot_1` UNIQUE (`id_alumno`),
    CONSTRAINT `uq_conversacion_chatbot_2` UNIQUE (`id_profesor`),
    CONSTRAINT `uq_conversacion_chatbot_3` UNIQUE (`id_empresa`),
    CONSTRAINT `fk_22` FOREIGN KEY (`id_alumno`) REFERENCES `Alumno` (`id_alumno`) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `fk_23` FOREIGN KEY (`id_profesor`) REFERENCES `Profesor` (`id_profesor`) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `fk_24` FOREIGN KEY (`id_empresa`) REFERENCES `Empresa` (`id_empresa`) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE `FranjaHoraria` (
    `id_horario` INT UNSIGNED NOT NULL,
    `id_franja` INT UNSIGNED NOT NULL,
    `dia_semana` TINYINT UNSIGNED NOT NULL,
    `hora_inicio` TIME NOT NULL,
    `hora_fin` TIME NOT NULL,
    `tipo` VARCHAR(20) NOT NULL,
    `id_materia` INT UNSIGNED NULL,
    `id_grupo` INT UNSIGNED NULL,
    `id_aula` INT UNSIGNED NULL,
    PRIMARY KEY (`id_horario`, `id_franja`),
    CONSTRAINT `fk_8` FOREIGN KEY (`id_horario`) REFERENCES `Horario` (`id_horario`) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT `fk_9` FOREIGN KEY (`id_materia`) REFERENCES `Materia` (`id_materia`) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `fk_10` FOREIGN KEY (`id_grupo`) REFERENCES `Grupo` (`id_grupo`) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `fk_11` FOREIGN KEY (`id_aula`) REFERENCES `Aula` (`id_aula`) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `ck_franjahoraria_1` CHECK (tipo IN ('clase', 'guardia', 'otras')),
    CONSTRAINT `ck_franjahoraria_2` CHECK (hora_inicio < hora_fin),
    CONSTRAINT `ck_franjahoraria_3` CHECK (dia_semana BETWEEN 1 AND 7)
) ENGINE=InnoDB;

CREATE TABLE `Conversacion` (
    `id_conversacion` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `id_alumno` INT UNSIGNED NOT NULL,
    `id_oferta` INT UNSIGNED NOT NULL,
    `fecha_inicio` DATETIME NOT NULL,
    PRIMARY KEY (`id_conversacion`),
    CONSTRAINT `uq_conversacion_1` UNIQUE (`id_alumno`, `id_oferta`),
    CONSTRAINT `fk_20` FOREIGN KEY (`id_alumno`, `id_oferta`) REFERENCES `Inscripcion` (`id_alumno`, `id_oferta`) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE `Mensaje_Usuario` (
    `id_conversacion_chatbot` INT UNSIGNED NOT NULL,
    `id_mensaje_usuario` INT UNSIGNED NOT NULL,
    `texto` TEXT NOT NULL,
    `fecha` DATETIME NOT NULL,
    PRIMARY KEY (`id_conversacion_chatbot`, `id_mensaje_usuario`),
    CONSTRAINT `fk_25` FOREIGN KEY (`id_conversacion_chatbot`) REFERENCES `Conversacion_Chatbot` (`id_conversacion_chatbot`) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `Mensaje_Bot` (
    `id_conversacion_chatbot` INT UNSIGNED NOT NULL,
    `id_mensaje_bot` INT UNSIGNED NOT NULL,
    `texto` TEXT NOT NULL,
    `fecha` DATETIME NOT NULL,
    PRIMARY KEY (`id_conversacion_chatbot`, `id_mensaje_bot`),
    CONSTRAINT `fk_26` FOREIGN KEY (`id_conversacion_chatbot`) REFERENCES `Conversacion_Chatbot` (`id_conversacion_chatbot`) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

CREATE TABLE `Ausencia_FranjaHoraria` (
    `id_ausencia` INT UNSIGNED NOT NULL,
    `id_horario` INT UNSIGNED NOT NULL,
    `id_franja` INT UNSIGNED NOT NULL,
    `fecha` DATE NOT NULL,
    `tareas` TEXT NOT NULL,
    `requiere_guardia` BOOLEAN NOT NULL,
    PRIMARY KEY (`id_ausencia`, `id_horario`, `id_franja`, `fecha`),
    CONSTRAINT `fk_13` FOREIGN KEY (`id_ausencia`) REFERENCES `Ausencia` (`id_ausencia`) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT `fk_14` FOREIGN KEY (`id_horario`, `id_franja`) REFERENCES `FranjaHoraria` (`id_horario`, `id_franja`) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `ck_ausencia_franjahoraria_1` CHECK (requiere_guardia IN (0, 1))
) ENGINE=InnoDB;

CREATE TABLE `Mensaje` (
    `id_conversacion` INT UNSIGNED NOT NULL,
    `id_mensaje` INT UNSIGNED NOT NULL,
    `texto` TEXT NOT NULL,
    `fecha` DATETIME NOT NULL,
    `remitente` VARCHAR(10) NOT NULL,
    PRIMARY KEY (`id_conversacion`, `id_mensaje`),
    CONSTRAINT `fk_21` FOREIGN KEY (`id_conversacion`) REFERENCES `Conversacion` (`id_conversacion`) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT `ck_mensaje_1` CHECK (remitente IN ('ALUMNO', 'EMPRESA'))
) ENGINE=InnoDB;

CREATE TABLE `Guardia` (
    `id_guardia` INT UNSIGNED NOT NULL AUTO_INCREMENT,
    `id_ausencia` INT UNSIGNED NOT NULL,
    `id_horario` INT UNSIGNED NOT NULL,
    `id_franja` INT UNSIGNED NOT NULL,
    `fecha` DATE NOT NULL,
    `id_profesor_guardia` INT UNSIGNED NULL,
    `estado` VARCHAR(30) NOT NULL,
    PRIMARY KEY (`id_guardia`),
    CONSTRAINT `uq_guardia_1` UNIQUE (`id_ausencia`, `id_horario`, `id_franja`, `fecha`),
    CONSTRAINT `fk_15` FOREIGN KEY (`id_ausencia`, `id_horario`, `id_franja`, `fecha`) REFERENCES `Ausencia_FranjaHoraria` (`id_ausencia`, `id_horario`, `id_franja`, `fecha`) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `fk_16` FOREIGN KEY (`id_profesor_guardia`) REFERENCES `Profesor` (`id_profesor`) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT `ck_guardia_1` CHECK (estado IN ('pendiente', 'asignada', 'realizada', 'cancelada', 'profesor_no_asignado'))
) ENGINE=InnoDB;

-- Reglas de una fila que involucran columnas FK con ON UPDATE CASCADE:
-- se implementan con triggers para mantener la compatibilidad con MySQL.
-- Los cambios en cascada no pueden convertir una FK no nula en NULL.

DELIMITER $$

CREATE TRIGGER `bi_chatbot_propietario`
BEFORE INSERT ON `Conversacion_Chatbot`
FOR EACH ROW
BEGIN
    IF ((NEW.id_alumno IS NOT NULL) + (NEW.id_profesor IS NOT NULL)
        + (NEW.id_empresa IS NOT NULL)) <> 1 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El chatbot debe tener exactamente un propietario';
    END IF;
END$$

CREATE TRIGGER `bu_chatbot_propietario`
BEFORE UPDATE ON `Conversacion_Chatbot`
FOR EACH ROW
BEGIN
    IF ((NEW.id_alumno IS NOT NULL) + (NEW.id_profesor IS NOT NULL)
        + (NEW.id_empresa IS NOT NULL)) <> 1 THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'El chatbot debe tener exactamente un propietario';
    END IF;
END$$

CREATE TRIGGER `bi_guardia_sustituto`
BEFORE INSERT ON `Guardia`
FOR EACH ROW
BEGIN
    IF NEW.estado IN ('asignada', 'realizada') AND NEW.id_profesor_guardia IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La guardia asignada o realizada necesita profesor sustituto';
    END IF;
END$$

CREATE TRIGGER `bu_guardia_sustituto`
BEFORE UPDATE ON `Guardia`
FOR EACH ROW
BEGIN
    IF NEW.estado IN ('asignada', 'realizada') AND NEW.id_profesor_guardia IS NULL THEN
        SIGNAL SQLSTATE '45000'
            SET MESSAGE_TEXT = 'La guardia asignada o realizada necesita profesor sustituto';
    END IF;
END$$

DELIMITER ;

-- VALIDACIONES QUE SE IMPLEMENTARAN EN LA APLICACION:
-- * Email unico entre Alumno, Profesor y Empresa, no solo en cada tabla.
--   Serializar las altas/cambios concurrentes para evitar duplicados globales.
-- * Password_hash debe contener el hash generado por un algoritmo seguro.
-- * CV: PDF valido, un archivo por alumno; obligatorio para inscribirse.
--   Solo alumnos activos se inscriben y reciben notificaciones de ofertas.
-- * Crear un horario por profesor. Una ausencia debe tener al menos una franja.
-- * La fecha de cada franja ausente debe pertenecer al intervalo de la ausencia,
--   coincidir con el dia semanal y con el horario del profesor ausente.
-- * Crear guardias solo para franjas que requieren sustitucion.
-- * Solo la empresa titular de una oferta inicia conversaciones con inscritos.
--   Solo se permite conversar mientras la oferta esta activa.
-- * Chatbot: borrar conversacion completa al transcurrir un anio desde el
--   ultimo mensaje de cualquiera de las dos tablas (o fecha_inicio si vacia);
--   el borrado en cascada elimina ambos tipos de mensajes.
--   No permitir borrado manual de conversaciones del chatbot por usuarios.
-- * Acceso documental por Profesor_Rol, Rol_Permiso, Rol_Carpeta y ascendencia.
-- * Evitar ciclos de carpetas y duplicados de nombres de carpetas raiz
--   (UNIQUE permite multiples valores NULL de id_carpeta_padre).
-- * Gestionar fisicamente los archivos PDF y documentos fuera de la BD.
-- * Usar transacciones en operaciones que afectan a varias tablas o filas.
