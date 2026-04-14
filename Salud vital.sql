CREATE DATABASE salud_vital;
USE salud_vital;


CREATE TABLE especialidad 
(
    id_especialidad INT PRIMARY KEY,
    nombre_especialidad VARCHAR(100)
);

CREATE TABLE paciente
(
    id_paciente INT PRIMARY KEY,
    nombre VARCHAR(100), 
    ciudad VARCHAR(50),
    edad INT 
);

CREATE TABLE medico 
(
    id_medico INT PRIMARY KEY,
    nombre VARCHAR(100),
    id_especialidad INT,
    FOREIGN KEY (id_especialidad) REFERENCES especialidad(id_especialidad)
);

CREATE TABLE cita 
(
    id_cita INT PRIMARY KEY,
    fecha DATE,
    costo DECIMAL(12,2), 
    id_paciente INT,
    id_medico INT,
    FOREIGN KEY (id_paciente) REFERENCES paciente(id_paciente),
    FOREIGN KEY (id_medico) REFERENCES medico(id_medico)
);


INSERT INTO especialidad VALUES (1, 'Medicina General'), (2, 'Pediatría'), (3, 'Radiología');

INSERT INTO paciente VALUES
(1, 'Ana', 'Medellín', 20),
(2, 'Luis', 'Bogotá', 17),
(3, 'Carlos', 'Cali', 34);

INSERT INTO medico VALUES
(1, 'Sergio', 1),
(2, 'Matias', 2),
(3, 'Julian', 3);


INSERT INTO cita (id_cita, id_paciente, id_medico, fecha, costo) VALUES
(1, 1, 1, '2024-01-10', 150.00),
(2, 2, 3, '2024-01-12', 80.00),
(3, 3, 2, '2024-01-15', 200.00);

SELECT * FROM paciente; 

SELECT nombre FROM medico;

SELECT * FROM paciente 
WHERE edad > 30;

SELECT * FROM cita 
WHERE costo > 100;

SELECT * FROM paciente 
WHERE ciudad = 'Medellín';

SELECT * FROM medico 
ORDER BY nombre;

SELECT * FROM cita 
ORDER BY costo DESC;

SELECT COUNT(*) AS total_pacientes 
FROM paciente;

SELECT AVG(costo) AS promedio_costo 
FROM cita;

SELECT SUM(costo) AS suma_total_ingresos 
FROM cita;

SELECT c.id_cita, p.nombre AS nombre_paciente, c.fecha
FROM cita c
JOIN paciente p ON c.id_paciente = p.id_paciente; 

SELECT c.id_cita, m.nombre AS nombre_medico, c.fecha
FROM cita c
JOIN medico m ON c.id_medico = m.id_medico;

SELECT p.nombre AS Paciente, m.nombre AS Medico, c.fecha AS Fecha_Cita
FROM cita c
JOIN paciente p ON c.id_paciente = p.id_paciente
JOIN medico m ON c.id_medico = m.id_medico;

SELECT m.nombre AS Medico, e.nombre_especialidad AS Especialidad
FROM medico m
JOIN especialidad e ON m.id_especialidad = e.id_especialidad; 


SELECT p.nombre AS Paciente, m.nombre AS Medico
FROM cita c
JOIN paciente p ON c.id_paciente = p.id_paciente
JOIN medico m ON c.id_medico = m.id_medico;

SELECT TOP 1 * FROM cita 
ORDER BY costo DESC;