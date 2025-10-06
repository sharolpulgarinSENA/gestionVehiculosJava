-- Script para configurar la base de datos del proyecto
-- Ejecutar en MySQL

-- 1. Crear la base de datos
CREATE DATABASE IF NOT EXISTS concesionario;

-- 2. Crear usuario (opcional, puedes usar root)
CREATE USER IF NOT EXISTS 'concesionario'@'localhost' IDENTIFIED BY 'TuClaveFuerte123!';
GRANT ALL PRIVILEGES ON concesionario.* TO 'concesionario'@'localhost';
FLUSH PRIVILEGES;

-- 3. Usar la base de datos
USE concesionario;

-- 4. Crear tablas (estructura corregida según el código Java)
-- Tabla tipos de vehículo - CORREGIDA para permitir ID manual
CREATE TABLE IF NOT EXISTS tipos_vehiculo (
    id_tv INT PRIMARY KEY,  -- ID manual (no AUTO_INCREMENT)
    nombre_tipo VARCHAR(100) NOT NULL  -- Sin descripción, solo nombre
);

-- Tabla vehículos - Agregando campo año que faltaba
CREATE TABLE IF NOT EXISTS vehiculos (
    placa_vehi VARCHAR(20) PRIMARY KEY,
    marca_vehi VARCHAR(50) NOT NULL,
    ref_vehi VARCHAR(50),
    modelo_vehi VARCHAR(50),
    anio_vehi VARCHAR(4),    -- Campo año que se usa en el formulario
    id_tv INT,
    FOREIGN KEY (id_tv) REFERENCES tipos_vehiculo(id_tv)
);

-- 5. Insertar datos de ejemplo con IDs manuales
INSERT INTO tipos_vehiculo (id_tv, nombre_tipo) VALUES
(1, 'Automóvil'),
(2, 'Motocicleta'),
(3, 'Camión'),
(4, 'Camioneta'),
(5, 'Bus');

INSERT INTO vehiculos (placa_vehi, marca_vehi, ref_vehi, modelo_vehi, anio_vehi, id_tv) VALUES
('ABC123', 'Toyota', 'Corolla', 'LE', '2020', 1),
('XYZ789', 'Honda', 'Civic', 'EX', '2021', 1),
('DEF456', 'Yamaha', 'R15', 'V3', '2022', 2),
('GHI789', 'Volvo', 'FH', '460', '2019', 3),
('JKL012', 'Chevrolet', 'Silverado', '1500', '2023', 4);
