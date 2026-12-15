-- Crear la base de datos llamada retail_project
CREATE DATABASE retail_project;

-- Conectarse a la base de datos retail_project antes de ejecutar el resto del script
-- (En psql: \c retail_project | En pgAdmin/DBeaver: seleccionar retail_project)

-- DDL: Tabla clientes
CREATE TABLE clientes (
    id_cliente SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    edad INT NOT NULL CHECK (edad >= 18),
    fecha_registro TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- DDL: Tabla productos
CREATE TABLE productos (
    id_producto SERIAL PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    categoria VARCHAR(80) NOT NULL,
    precio DECIMAL(10, 2) NOT NULL CHECK (precio > 0),
    stock INT NOT NULL CHECK (stock >= 0)
);

-- DDL: Tabla ventas (creada al final por las claves foráneas)
CREATE TABLE ventas (
    id_venta SERIAL PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    fecha_venta DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT fk_ventas_cliente FOREIGN KEY (id_cliente) REFERENCES clientes (id_cliente),
    CONSTRAINT fk_ventas_producto FOREIGN KEY (id_producto) REFERENCES productos (id_producto)
);

-- DML: Carga inicial segura dentro de una transacción explícita
BEGIN;

INSERT INTO clientes (nombre, email, edad, fecha_registro) VALUES
    ('Lucia Gomez', 'lucia.gomez@ejemplo.com', 29, '2026-01-10 10:15:00'),
    ('Mateo Perez', 'mateo.perez@ejemplo.com', 34, '2026-01-12 14:30:00'),
    ('Sofia Diaz', 'sofia.diaz@ejemplo.com', 22, '2026-01-15 09:00:00'),
    ('Tomas Romero', 'tomas.romero@ejemplo.com', 41, '2026-01-18 16:45:00'),
    ('Valentina Ruiz', 'valentina.ruiz@ejemplo.com', 27, '2026-01-20 11:20:00');

INSERT INTO productos (nombre, categoria, precio, stock) VALUES
    ('Mouse Inalambrico', 'Perifericos', 18500.00, 45),
    ('Teclado Mecanico', 'Perifericos', 54000.00, 30),
    ('Auriculares USB', 'Audio', 32000.00, 25),
    ('Monitor 24 Pulgadas', 'Pantallas', 210000.00, 12),
    ('Cable HDMI 2m', 'Accesorios', 9500.00, 80);

INSERT INTO ventas (id_cliente, id_producto, cantidad, fecha_venta) VALUES
    (1, 1, 2, '2026-01-21'),
    (2, 2, 1, '2026-01-22'),
    (3, 3, 1, '2026-01-23'),
    (4, 4, 2, '2026-01-24'),
    (5, 5, 3, '2026-01-25');

COMMIT;

-- Verificación previa al UPDATE de precios por categoría
SELECT id_producto, nombre, categoria, precio
FROM productos
WHERE categoria = 'Perifericos';

-- UPDATE masivo con WHERE sobre una categoría de productos
UPDATE productos
SET precio = ROUND(precio * 1.10, 2)
WHERE categoria = 'Perifericos';

-- Verificación previa al DELETE de una venta específica
SELECT id_venta, id_cliente, id_producto, cantidad, fecha_venta
FROM ventas
WHERE id_venta = 5;

-- DELETE de un registro específico con WHERE
DELETE FROM ventas
WHERE id_venta = 5;