CREATE DATABASE IF NOT EXISTS bembos_sucursales;

USE bembos_sucursales;

CREATE TABLE sucursales (
    id_sucursal INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    region VARCHAR(80) NOT NULL,
    provincia VARCHAR(80) NOT NULL,
    distrito VARCHAR(80) NOT NULL,
    direccion VARCHAR(180) NOT NULL,
    fecha_registro DATE NOT NULL,
    gerente VARCHAR(120) NOT NULL,
    dni_gerente CHAR(8) NOT NULL,
    estado VARCHAR(20) NOT NULL
);

SELECT * FROM sucursales;
