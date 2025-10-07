-- 01_create_tables.sql
-- Creación de base de datos y tablas para EduTrackSQL (MySQL, InnoDB)
DROP DATABASE IF EXISTS edutrack;
CREATE DATABASE edutrack CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE edutrack;
-- Tabla: instituciones
CREATE TABLE instituciones (
  id_institucion INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(200) NOT NULL,
  region VARCHAR(100) NOT NULL,
  tipo ENUM('publica','privada') NOT NULL DEFAULT 'publica',
  nivel ENUM('inicial','primaria','secundaria','media','universitaria') NOT NULL,
  capacidad_estimada INT DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;
-- Tabla: docentes
CREATE TABLE docentes (
  id_docente INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  apellido VARCHAR(100) NOT NULL,
  id_institucion INT NOT NULL,
  especialidad VARCHAR(100),
  email VARCHAR(150),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_institucion) REFERENCES instituciones(id_institucion) ON DELETE CASCADE
) ENGINE=InnoDB;
-- Tabla: estudiantes
CREATE TABLE estudiantes (
  id_estudiante INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  apellido VARCHAR(100) NOT NULL,
  genero ENUM('M','F','O') DEFAULT 'O',
  fecha_nacimiento DATE,
  id_institucion INT NOT NULL,
  fecha_inscripcion DATE NOT NULL,
  estado ENUM('activo','retirado','egresado') DEFAULT 'activo',
  codigo_matricula VARCHAR(50) UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_institucion) REFERENCES instituciones(id_institucion) ON DELETE CASCADE
) ENGINE=InnoDB;
-- Tabla: asistencias
CREATE TABLE asistencias (
  id_asistencia BIGINT AUTO_INCREMENT PRIMARY KEY,
  id_estudiante INT NOT NULL,
  fecha DATE NOT NULL,
  presente TINYINT(1) NOT NULL DEFAULT 0,
  observacion VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante) ON DELETE CASCADE,
  UNIQUE KEY uq_est_fecha (id_estudiante, fecha)
) ENGINE=InnoDB;
-- Tabla: cobertura (resumen por institución y año)
CREATE TABLE cobertura (
  id_cobertura INT AUTO_INCREMENT PRIMARY KEY,
  id_institucion INT NOT NULL,
  ano YEAR NOT NULL,
  matricula_total INT NOT NULL DEFAULT 0,
  cobertura_porcentaje DECIMAL(5,2) DEFAULT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (id_institucion) REFERENCES instituciones(id_institucion) ON DELETE CASCADE,
  UNIQUE KEY uq_inst_ano (id_institucion, ano)
) ENGINE=InnoDB;
-- Índices
CREATE INDEX idx_est_institucion ON estudiantes(id_institucion);
CREATE INDEX idx_asis_fecha ON asistencias(fecha);