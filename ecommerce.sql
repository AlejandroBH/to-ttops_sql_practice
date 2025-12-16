-- Elimina la base de datos para crearla nuevamente
DROP SCHEMA ecommerce;

-- Base de datos para sistema de ecommerce
CREATE DATABASE ecommerce;
USE ecommerce;

-- Tabla de usuarios
CREATE TABLE usuarios (
    id_usuario INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    apellido VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE,
    email VARCHAR(100),
    telefono VARCHAR(20)
);

-- Tabla de productos
CREATE TABLE productos (
    id_producto INT PRIMARY KEY AUTO_INCREMENT,
    nombre VARCHAR(100) NOT NULL,
    descripcion TEXT,
    precio INT DEFAULT 0,
    stock INT DEFAULT 0
);

-- Tabla de direcciones
CREATE TABLE direcciones (
    id_direccion INT PRIMARY KEY AUTO_INCREMENT,
    ciudad VARCHAR(100) NOT NULL,
    calle VARCHAR(100) NOT NULL,
    numero VARCHAR(100) NOT NULL,
    id_usuario INT,
    FOREIGN KEY (id_usuario)
        REFERENCES usuarios (id_usuario)
        ON DELETE CASCADE
);

-- Tabla de metodos de pago
CREATE TABLE metodos_pago (
    id_metodo INT PRIMARY KEY AUTO_INCREMENT,
    tipo VARCHAR(100) NOT NULL
);

-- Tabla de pedidos
CREATE TABLE pedidos (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT,
    id_usuario INT NOT NULL,
    fecha_pedido TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    id_metodo INT NOT NULL,
    FOREIGN KEY (id_usuario)
        REFERENCES usuarios (id_usuario),
    FOREIGN KEY (id_metodo)
        REFERENCES metodos_pago (id_metodo)
);

CREATE TABLE detalles_pedido (
    id_detalle INT PRIMARY KEY AUTO_INCREMENT,
    id_pedido INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL,
    precio_unitario INT NOT NULL,
    FOREIGN KEY (id_pedido)
        REFERENCES pedidos (id_pedido)
        ON DELETE CASCADE,
    FOREIGN KEY (id_producto)
        REFERENCES productos (id_producto)
);

-- Insertar datos de ejemplo
INSERT INTO metodos_pago (tipo) VALUES 
('Tarjeta de Crédito'),
('Transferencia Bancaria'),
('PayPal'),
('Efectivo');

-- Insertar Usuarios
INSERT INTO usuarios (nombre, apellido, fecha_nacimiento, email, telefono) VALUES 
('Juan', 'Pérez', '1990-05-15', 'juan.perez@email.com', 12345678),
('María', 'García', '1985-10-22', 'm.garcia@email.com', 87654321),
('Carlos', 'López', '1998-01-30', 'clopez@email.com', 55544433);

-- Insertar Direcciones
INSERT INTO direcciones (ciudad, calle, numero, id_usuario) VALUES 
('Santiago', 'Av. Libertador', '1234', 1),
('Valparaíso', 'Calle Prat', '55', 2),
('Concepción', 'O''Higgins', '980', 3);

-- Insertar Productos
INSERT INTO productos (nombre, descripcion, precio, stock) VALUES 
('Laptop Gamer', 'Procesador i7, 16GB RAM, RTX 3060', 1200000, 10),
('Mouse Inalámbrico', 'Sensor óptico 16000 DPI', 25000, 50),
('Monitor 24"', 'FHD 144Hz IPS', 180000, 15),
('Teclado Mecánico', 'Switches Blue, RGB', 45000, 20);

-- Creamos el pedido para el usuario 1
INSERT INTO pedidos (id_usuario, id_metodo) VALUES (1, 1); 

-- Agregamos 2 productos diferentes a ese mismo pedido (id_pedido = 1)
INSERT INTO detalles_pedido (id_pedido, id_producto, cantidad, precio_unitario) 
VALUES 
(1, 1, 1, 1200000),
(1, 2, 2, 25000);

-- Consultas útiles
SELECT 
    p.id_pedido,
    u.nombre AS cliente,
    pr.nombre AS producto,
    dp.cantidad,
    m.tipo AS metodo_pago
FROM pedidos p
JOIN usuarios u ON p.id_usuario = u.id_usuario
JOIN metodos_pago m ON p.id_metodo = m.id_metodo
JOIN detalles_pedido dp ON p.id_pedido = dp.id_pedido
JOIN productos pr ON dp.id_producto = pr.id_producto;