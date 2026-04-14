CREATE DATABASE tienda; 
USE tienda; 

CREATE TABLE cliente
(
id_cliente INT PRIMARY KEY,
nombre VARCHAR (50),
ciudad VARCHAR (50)
);

CREATE TABLE producto
(
id_producto INT PRIMARY KEY,
nombre VARCHAR (50),
precio VARCHAR (50)
);

CREATE TABLE pedidos
(
id_pedido INT PRIMARY KEY,
id_cliente INT,
fecha DATE,
FOREIGN KEY (id_cliente	) REFERENCES cliente (id_cliente)
);

CREATE TABLE detalles_pedidos
(
id_pedido INT PRIMARY KEY,
id_cliente INT,
id_producto INT,
cantidas	INT,
FOREIGN KEY (id_cliente	) REFERENCES cliente (id_cliente),
FOREIGN KEY (id_producto) REFERENCES producto (id_producto)
);

INSERT INTO cliente VALUES
(1, 'Ana', 'Medellín'),
(2, 'Luis', 'Bogotá'),
(3, 'Carlos', 'Cali');

INSERT INTO producto VALUES
(1, 'Laptop', 2500),
(2, 'Mouse', 50),
(3, 'Teclado', 120);

INSERT INTO pedidos VALUES
(1, 1, '2024-01-10'),
(2, 2, '2024-01-12');

INSERT INTO detalles_pedidos VALUES
(1, 1, 1, 1),
(2, 1, 2, 2),
(3, 2, 3, 1);

SELECT * FROM cliente ;
SELECT nombre,ciudad FROM cliente
SELECT nombre AS "nombre del cliente" FROM cliente;