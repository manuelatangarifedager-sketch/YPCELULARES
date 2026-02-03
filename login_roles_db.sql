DROP DATABASE IF EXISTS login_roles_db;

CREATE DATABASE login_roles_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_general_ci;

USE login_roles_db;

-- ======================
-- TABLA USUARIOS
-- ======================
CREATE TABLE usuarios (
  id_usuario INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  correo VARCHAR(100) NOT NULL UNIQUE,
  password VARCHAR(100) NOT NULL,
  telefono VARCHAR(20),
  direccion TEXT,
  rol ENUM('admin', 'cliente') NOT NULL DEFAULT 'cliente'
);


INSERT INTO usuarios (nombre, correo, password, rol) VALUES
('Administrador', 'admin@correo.com', '12345', 'admin'),
('Juan Pérez', 'juan@correo.com', '12345', 'cliente');

-- ======================
-- TABLA CATEGORÍA
-- ======================
CREATE TABLE categoria (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(50) NOT NULL,
  descripcion TEXT
);

INSERT INTO categoria (nombre) VALUES
('Celulares'),
('Tablets'),
('Accesorios');

-- ======================
-- TABLA PRODUCTOS
-- ======================
CREATE TABLE productos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  descripcion TEXT,
  precio DECIMAL(10,2) NOT NULL,
  stock INT NOT NULL DEFAULT 0,
  imagen_url VARCHAR(255),
  fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
  activo BOOLEAN DEFAULT TRUE,
  categoria_id INT NOT NULL,

  FOREIGN KEY (categoria_id) REFERENCES categoria(id)
);


INSERT INTO productos (nombre, precio, stock, descripcion, imagen_url, activo, categoria_id) VALUES
('iPhone 14', 899.99, 5, 'iPhone 14 128GB', '', TRUE, 1),
('Samsung Galaxy S23', 799.99, 8, 'Samsung gama alta', '', TRUE, 1),
('iPad 10', 499.99, 6, 'Tablet Apple 10ª generación', '', TRUE, 2),
('Cargador USB-C', 19.99, 50, 'Cargador rápido 30W', '', TRUE, 3),
('Funda de Silicona', 9.99, 40, 'Funda protectora', '', TRUE, 3);

-- ======================
-- TABLA PEDIDOS
-- ======================
CREATE TABLE pedidos (
  id INT AUTO_INCREMENT PRIMARY KEY,
  id_usuario INT NOT NULL,
  total DECIMAL(10,2) NOT NULL,
  direccion_entrega TEXT,
  metodo_pago VARCHAR(50),
  numero_seguimiento VARCHAR(50),
  estado VARCHAR(20) DEFAULT 'pendiente',
  fecha TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

  FOREIGN KEY (id_usuario) REFERENCES usuarios(id_usuario)
);

CREATE TABLE detalle_pedido (
  id INT AUTO_INCREMENT PRIMARY KEY,
  pedido_id INT NOT NULL,
  producto_id INT NOT NULL,
  cantidad INT NOT NULL,
  precio_unitario DECIMAL(10,2) NOT NULL,
  subtotal DECIMAL(10,2) NOT NULL,

  FOREIGN KEY (pedido_id) REFERENCES pedidos(id),
  FOREIGN KEY (producto_id) REFERENCES productos(id)
);

CREATE TABLE carrito (
  id INT AUTO_INCREMENT PRIMARY KEY,
  usuario_id INT NOT NULL,
  producto_id INT NOT NULL,
  cantidad INT NOT NULL,
  fecha_agregado DATETIME DEFAULT CURRENT_TIMESTAMP,

  FOREIGN KEY (usuario_id) REFERENCES usuarios(id_usuario),
  FOREIGN KEY (producto_id) REFERENCES productos(id)
);
