
CREATE DATABASE IF NOT EXISTS empresa_db;
USE empresa_db;


CREATE TABLE departamentos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50) NOT NULL,
    presupuesto DECIMAL(10,2)
);


CREATE TABLE empleados (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100),
    salario DECIMAL(10,2),
    departamento_id INT,
    fecha_contratacion DATE,
    FOREIGN KEY (departamento_id) REFERENCES departamentos(id)
);


INSERT INTO departamentos (nombre, presupuesto) VALUES
('TI', 100000.00),
('Ventas', 80000.00),
('Recursos Humanos', 60000.00);

INSERT INTO empleados (nombre, email, salario, departamento_id, fecha_contratacion) VALUES
('Juan Pérez', 'juan@empresa.com', 50000.00, 1, '2020-01-15'),
('María García', 'maria@empresa.com', 45000.00, 3, '2019-03-20'),
('Carlos López', 'carlos@empresa.com', 48000.00, 2, '2021-06-10'),
('Ana Rodríguez', 'ana@empresa.com', 52000.00, 2, '2023-01-15');