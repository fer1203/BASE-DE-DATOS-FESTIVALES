CREATE DATABASE festivales;
USE festivales;

CREATE TABLE universidad (
  id_universidad INT PRIMARY KEY,
  nombre VARCHAR(100),
  ciudad VARCHAR(50),
  direccion VARCHAR(100),
  telefono VARCHAR(20)
);

CREATE TABLE docente (
  id_docente INT PRIMARY KEY,
  nombres VARCHAR(50),
  apellidos VARCHAR(50),
  correo VARCHAR(100),
  profesion VARCHAR(50),
  especialidad VARCHAR(50),
  id_universidad INT,
  FOREIGN KEY (id_universidad) REFERENCES universidad(id_universidad)
);


CREATE TABLE estudiantes  (
 id_estudiante INT PRIMARY KEY,
 nombres VARCHAR (50),
 apellidos VARCHAR(50),
 correo VARCHAR(100),
  telefono VARCHAR(20),
  fecha_nacimiento DATE,
  programa VARCHAR(100),
  semestre INT,
  id_universidad INT,
  FOREIGN KEY (id_universidad) REFERENCES universidad(id_universidad)
);

CREATE TABLE festival (
  id_festival INT PRIMARY KEY,
  ciudad VARCHAR(50),
  sede VARCHAR(100),
  fecha_inicio DATE,
  fecha_fin DATE,
  id_docente INT,
  FOREIGN KEY (id_docente) REFERENCES docente(id_docente)
);

ALTER TABLE festival
ADD nombre VARCHAR(100);

CREATE TABLE taller (
  id_taller INT PRIMARY KEY,
  nombre VARCHAR(100),
  descripcion TEXT,
  intensidad_horaria INT,
  cupo_max INT,
  id_docente INT,
  FOREIGN KEY (id_docente) REFERENCES docente(id_docente)
);

CREATE TABLE festival_taller (
  id_festival_taller INT PRIMARY KEY,
  id_festival INT,
  id_taller INT,
  FOREIGN KEY (id_festival) REFERENCES festival(id_festival),
  FOREIGN KEY (id_taller) REFERENCES taller(id_taller)
);

CREATE TABLE inscripcion_taller (
  id_inscripcion INT PRIMARY KEY,
  fecha DATE,
  estado VARCHAR(50),
  calificacion DECIMAL(3,1),
  id_estudiante INT,
  id_festival_taller INT,
  FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante),
  FOREIGN KEY (id_festival_taller) REFERENCES festival_taller(id_festival_taller)
);

CREATE TABLE competencia (
  id_competencia INT PRIMARY KEY,
  nombre VARCHAR(100),
  categoria VARCHAR(50),
  nivel VARCHAR(50),
  fecha DATE,
  premio VARCHAR(100),
  id_festival INT,
  FOREIGN KEY (id_festival) REFERENCES festival(id_festival)
);

CREATE TABLE participacion_competencia (
  id_participacion INT PRIMARY KEY,
  puesto INT,
  puntaje DECIMAL(5,2),
  observacion TEXT,
  id_estudiante INT,
  id_competencia INT,
  FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante),
  FOREIGN KEY (id_competencia) REFERENCES competencia(id_competencia)
);

CREATE TABLE jurado_competencia (
  id_jurado INT PRIMARY KEY,
  fecha DATE,
  rol VARCHAR(50),
  id_docente INT,
  id_competencia INT,
  FOREIGN KEY (id_docente) REFERENCES docente(id_docente),
  FOREIGN KEY (id_competencia) REFERENCES competencia(id_competencia)
);


CREATE TABLE certificado (
  id_certificado INT PRIMARY KEY ,
  fecha DATE,
  tipo VARCHAR(50),
  observaciones TEXT,
  id_estudiante INT,
  FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante)
);


CREATE TABLE usuario (
  id_usuario INT PRIMARY KEY,
  username VARCHAR(50),
  password VARCHAR(100),
  tipo VARCHAR(20),
  id_estudiante INT,
  id_docente INT,
  FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante),
  FOREIGN KEY (id_docente) REFERENCES docente(id_docente)
);


INSERT INTO universidad VALUES
(1,'UdeA','Medellín','Calle 67','111'),
(2,'UNAL','Bogotá','Cra 30','222'),
(3,'ICESI','Cali','Sur','333'),
(4,'UIS','Bucaramanga','Centro','444'),
(5,'Uninorte','Barranquilla','Norte','555');


INSERT INTO docente VALUES
(1,'Carlos','Perez','carlos@uni.com','Ingeniero','IA',1),
(2,'Ana','Gomez','ana@uni.com','Ingeniera','Web',2),
(3,'Luis','Diaz','luis@uni.com','Ingeniero','BD',3),
(4,'Marta','Lopez','marta@uni.com','Ingeniera','Seguridad',4),
(5,'Jorge','Rios','jorge@uni.com','Ingeniero','Robótica',5);


INSERT INTO estudiantes VALUES
(1,'Juan','Perez','juan@gmail.com','123','2000-01-01','Ingeniería de Sistemas',6,1),
(2,'Maria','Lopez','maria@gmail.com','124','2001-02-02','Ingeniería de Sistemas',7,2),
(3,'Pedro','Gomez','pedro@hotmail.com','125','2002-03-03','Industrial',4,3),
(4,'Luisa','Diaz','luisa@gmail.com','126','2000-04-04','Ingeniería de Sistemas',8,4),
(5,'Andres','Torres','andres@gmail.com','127','2001-05-05','Ingeniería de Sistemas',9,5);

INSERT INTO festival VALUES
(1,'Bogotá','UNAL','2026-05-01','2026-05-05',1),
(2,'Medellín','UdeA','2026-06-01','2026-06-05',2),
(3,'Cali','ICESI','2026-07-01','2026-07-05',3),
(4,'Bogotá','UNAL','2026-08-01','2026-08-05',4),
(5,'Barranquilla','Uninorte','2026-09-01','2026-09-05',5);


UPDATE festival SET nombre = 'Festival ingeniados Bogotá' WHERE id_festival = 1;
UPDATE festival SET nombre = 'Festival tecnimath Medellín' WHERE id_festival = 2;
UPDATE festival SET nombre = 'Festival Digital Cali' WHERE id_festival = 3;
UPDATE festival SET nombre = 'Festival Futuro Bogotá' WHERE id_festival = 4;
UPDATE festival SET nombre = 'Festival Intel Barranquilla ' WHERE id_festival = 5;

INSERT INTO taller VALUES
(1,'Web','HTML',30,20,2),
(2,'IA','ML',40,15,1),
(3,'BD','SQL',25,25,3),
(4,'Seguridad','Cyber',35,20,4),
(5,'Robotica','Arduino',50,10,5);


INSERT INTO festival_taller VALUES
(1,1,1),(2,1,2),(3,2,3),(4,3,4),(5,4,5);


INSERT INTO inscripcion_taller VALUES
(1,'2026-05-01','Activo',4.5,1,1),
(2,'2026-05-02','Activo',4.0,2,2),
(3,'2026-06-01','Finalizado',3.5,3,3),
(4,'2026-07-01','Activo',4.8,4,4),
(5,'2026-08-01','Finalizado',4.2,5,5);


INSERT INTO competencia VALUES
(1,'Hackathon','Programación','Alto','2026-05-03','Laptop',1),
(2,'AI Challenge','IA','Alto','2026-06-03','Tablet',2),
(3,'SQL Contest','BD','Medio','2026-07-03','Dinero',3),
(4,'CyberSec','Seguridad','Alto','2026-08-03','Curso',4),
(5,'Robotics','Robótica','Alto','2026-09-03','Kit',5);


INSERT INTO participacion_competencia VALUES
(1,1,95,'Excelente',1,1),
(2,2,88,'Bueno',2,2),
(3,3,70,'Regular',3,3),
(4,1,98,'Excelente',4,4),
(5,2,85,'Bueno',5,5);


INSERT INTO jurado_competencia VALUES
(1,'2026-05-02','Principal',1,1),
(2,'2026-06-02','Secundario',2,2),
(3,'2026-07-02','Principal',3,3),
(4,'2026-08-02','Secundario',4,4),
(5,'2026-09-02','Principal',5,5);


INSERT INTO certificado VALUES
(1,'2026-05-06','Taller','Aprobado',1),
(2,'2026-06-06','Competencia','Participación',2),
(3,'2026-07-06','Taller','Aprobado',3),
(4,'2026-08-06','Competencia','Ganador',4),
(5,'2026-09-06','Taller','Aprobado',5);

-- Ligia Fernanda Loaiza Males
SELECT nombres, apellidos FROM estudiantes ORDER BY apellidos;

-- Ligia Fernanda Loaiza Males
SELECT * FROM estudiantes
WHERE semestre > 5 AND programa = 'Ingeniería de Sistemas';

-- Ligia Fernanda Loaiza Males
SELECT nombres, apellidos, correo
FROM estudiantes
WHERE correo LIKE '%@gmail.com';

-- Ligia Fernanda Loaiza Males
SELECT nombre, descripcion, intensidad_horaria
FROM taller
WHERE intensidad_horaria > 20
ORDER BY intensidad_horaria DESC;
-- Ligia Fernanda Loaiza Males
SELECT nombre, categoria, nivel, fecha
FROM competencia
ORDER BY fecha;

-- Ligia Fernanda Loaiza Males
SELECT ciudad, sede, fecha_inicio, fecha_fin
FROM festival
WHERE ciudad = 'Bogotá';

-- Ligia Fernanda Loaiza Males
SELECT COUNT(*) AS total_estudiantes 
FROM estudiantes;

-- Ligia Fernanda Loaiza Males
SELECT 
  AVG(intensidad_horaria) AS promedio_horas, 
  SUM(cupo_max) AS total_cupos 
FROM taller;

-- Ligia Fernanda Loaiza Males
SELECT e.nombres, u.nombre 
FROM estudiantes e JOIN universidad u 
ON e.id_universidad = u.id_universidad;

-- Ligia Fernanda Loaiza Males
SELECT t.nombre, d.nombres, d.apellidos
FROM taller t JOIN docente d 
ON t.id_docente = d.id_docente;

-- Ligia Fernanda Loaiza Males
SELECT nombre, categoria FROM competencia;

-- Ligia Fernanda Loaiza Males
SELECT nombre
FROM festival;

 