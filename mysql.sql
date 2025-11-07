DROP DATABASE IF EXISTS pizzeria;
CREATE DATABASE pizzeria CHARACTER SET = 'utf8mb4' COLLATE = 'utf8mb4_unicode_ci';
USE pizzeria;

-- Tablas principales

CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    telefono VARCHAR(30),
    correo VARCHAR(120),
    direccion VARCHAR(255),
    fecha_registro DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE producto (
    id_producto INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    tipo ENUM('pizza','panzarotti','bebida','postre','otro') NOT NULL,
    descripcion TEXT,
    precio_base DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    disponible BOOLEAN NOT NULL DEFAULT TRUE,
    creado_en DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE ingrediente (
    id_ingrediente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    observacion VARCHAR(255)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE producto_ingrediente (
    id_producto INT NOT NULL,
    id_ingrediente INT NOT NULL,
    cantidad_estimada VARCHAR(50),
    PRIMARY KEY (id_producto, id_ingrediente),
    CONSTRAINT fk_pi_producto FOREIGN KEY (id_producto) REFERENCES producto(id_producto) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_pi_ingrediente FOREIGN KEY (id_ingrediente) REFERENCES ingrediente(id_ingrediente) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE adicion (
    id_adicion INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(120) NOT NULL,
    precio DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    activo BOOLEAN NOT NULL DEFAULT TRUE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE combo (
    id_combo INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    precio_combo DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    disponible BOOLEAN NOT NULL DEFAULT TRUE,
    creado_en DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE combo_producto (
    id_combo INT NOT NULL,
    id_producto INT NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    PRIMARY KEY (id_combo, id_producto),
    CONSTRAINT fk_cp_combo FOREIGN KEY (id_combo) REFERENCES combo(id_combo) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_cp_producto FOREIGN KEY (id_producto) REFERENCES producto(id_producto) ON DELETE CASCADE ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE menu (
    id_menu INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    fecha_inicio DATE NOT NULL,
    fecha_fin DATE,
    activo BOOLEAN NOT NULL DEFAULT TRUE,
    creado_en DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE menu_item (
    id_menu_item INT AUTO_INCREMENT PRIMARY KEY,
    id_menu INT NOT NULL,
    id_producto INT NULL,
    id_combo INT NULL,
    precio_oferta DECIMAL(10,2) NULL,
    CONSTRAINT fk_mi_menu FOREIGN KEY (id_menu) REFERENCES menu(id_menu) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_mi_producto FOREIGN KEY (id_producto) REFERENCES producto(id_producto) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_mi_combo FOREIGN KEY (id_combo) REFERENCES combo(id_combo) ON DELETE SET NULL ON UPDATE CASCADE,
    CHECK ( (id_producto IS NOT NULL) OR (id_combo IS NOT NULL) )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NULL,
    fecha_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tipo_pedido ENUM('recoger','en_sitio') NOT NULL,
    estado ENUM('pendiente','confirmado','en_preparacion','listo','entregado','cancelado') NOT NULL DEFAULT 'pendiente',
    total DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    observaciones TEXT,
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente) ON DELETE SET NULL ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE detalle_pedido (
    id_detalle INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    id_producto INT NULL,
    id_combo INT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    precio_unitario DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    subtotal DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_dp_pedido FOREIGN KEY (id_pedido) REFERENCES pedido(id_pedido) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_dp_producto FOREIGN KEY (id_producto) REFERENCES producto(id_producto) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_dp_combo FOREIGN KEY (id_combo) REFERENCES combo(id_combo) ON DELETE SET NULL ON UPDATE CASCADE,
    CHECK ( (id_producto IS NOT NULL) OR (id_combo IS NOT NULL) )
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

CREATE TABLE detalle_adicion (
    id_detalle_adicion INT AUTO_INCREMENT PRIMARY KEY,
    id_detalle INT NOT NULL,
    id_adicion INT NOT NULL,
    cantidad INT NOT NULL DEFAULT 1,
    precio_unitario DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    subtotal DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_da_detalle FOREIGN KEY (id_detalle) REFERENCES detalle_pedido(id_detalle) ON DELETE CASCADE ON UPDATE CASCADE,
    CONSTRAINT fk_da_adicion FOREIGN KEY (id_adicion) REFERENCES adicion(id_adicion) ON DELETE RESTRICT ON UPDATE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;


USE pizzeria;

INSERT INTO cliente (nombre, telefono, correo) VALUES
('Carlos Pérez', '3124567890', 'carlos.perez@example.com'),
('Ana Gómez', '3159876543', 'ana.gomez@example.com'),
('Luis Torres', '3004567891', 'luis.torres@example.com'),
('Marta Díaz', '3107896543', 'marta.diaz@example.com'),
('Pedro Ramírez', '3161239874', 'pedro.ramirez@example.com');

INSERT INTO producto (nombre, tipo, precio_base) VALUES
('Pizza Margarita', 'pizza', 25000.00),
('Pizza Hawaiana', 'pizza', 27000.00),
('Pizza Carnes', 'pizza', 30000.00),
('Panzarotti Jamón y Queso', 'panzarotti', 18000.00),
('Panzarotti Pollo BBQ', 'panzarotti', 19000.00),
('Coca-Cola 1.5L', 'bebida', 7000.00),
('Jugo Natural', 'bebida', 8000.00),
('Tiramisú', 'postre', 10000.00),
('Brownie con Helado', 'postre', 12000.00),
('Papas Fritas', 'otro', 6000.00);

INSERT INTO ingrediente (nombre, tipo_ingrediente) VALUES
('Queso Mozzarella', 'Lácteo'),
('Jamón', 'Proteína'),
('Piña', 'Fruta'),
('Carne Molida', 'Proteína'),
('Salsa BBQ', 'Salsa'),
('Masa Tradicional', 'Base'),
('Tomate', 'Vegetal'),
('Pollo', 'Proteína'),
('Chocolate', 'Dulce'),
('Helado de Vainilla', 'Lácteo');

INSERT INTO producto_ingrediente (id_producto, id_ingrediente) VALUES
-- Pizza Margarita
(1, 1), (1, 6), (1, 7),
-- Pizza Hawaiana
(2, 1), (2, 2), (2, 3), (2, 6),
-- Pizza Carnes
(3, 1), (3, 4), (3, 6),
-- Panzarotti Jamón y Queso
(4, 1), (4, 2), (4, 6),
-- Panzarotti Pollo BBQ
(5, 1), (5, 5), (5, 8), (5, 6);



INSERT INTO adicion (nombre, precio) VALUES
('Extra Queso', 3000.00),
('Salsa de Ajo', 1500.00),
('Borde de Queso', 4000.00);


INSERT INTO combo (nombre, precio_combo) VALUES
('Combo Familiar', 55000.00),
('Combo Pareja', 35000.00);


INSERT INTO combo_producto (id_combo, id_producto) VALUES
-- Combo Familiar: Pizza Carnes + Coca-Cola + Papas Fritas
(1, 3), (1, 6), (1, 10),
-- Combo Pareja: Pizza Hawaiana + Jugo Natural + Tiramisú
(2, 2), (2, 7), (2, 8);


INSERT INTO pedido (fecha_pedido, tipo_pedido, id_cliente) VALUES
('2025-10-01 18:30:00', 'en_lugar', 1),
('2025-10-02 19:00:00', 'recoger', 2),
('2025-10-03 20:15:00', 'en_lugar', 3),
('2025-10-03 21:00:00', 'recoger', 4),
('2025-10-04 18:45:00', 'en_lugar', 5),
('2025-10-05 19:30:00', 'recoger', 1),
('2025-10-05 20:00:00', 'recoger', 2),
('2025-10-06 17:30:00', 'en_lugar', 3),
('2025-10-06 18:15:00', 'recoger', 4),
('2025-10-07 19:45:00', 'en_lugar', 5);

INSERT INTO detalle_pedido (id_pedido, id_producto, cantidad, subtotal) VALUES
(1, 1, 1, 25000.00),
(1, 6, 1, 7000.00),
(2, 3, 1, 30000.00),
(3, 5, 2, 38000.00),
(4, 2, 1, 27000.00),
(4, 7, 1, 8000.00),
(5, 4, 1, 18000.00),
(6, 1, 2, 50000.00),
(7, 9, 1, 12000.00),
(8, 10, 1, 6000.00),
(9, 2, 1, 27000.00),
(10, 3, 1, 30000.00);


INSERT INTO detalle_adicion (id_detalle, id_adicion) VALUES
(1, 1),
(2, 2),
(3, 1),
(4, 1),
(5, 3),
(6, 2),
(7, 1),
(8, 1),
(9, 3),
(10, 2);
