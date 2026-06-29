-- CREAR BASE DE DATOS
CREATE DATABASE TiendaTecnologia4;
USE TiendaTecnologia4;

-- 1. CATEGORIAS_PRODUCTO
-- Sirve para almacenar los tipos de productos.

CREATE TABLE categorias_producto(
id_categoria INT PRIMARY KEY AUTO_INCREMENT,
nombre_producto VARCHAR(50) NOT NULL,
descripcion TEXT,
activo BOOLEAN DEFAULT TRUE,
orden_visual INT
);

-- 2. MARCAS
-- Sirve para almacenar las marcas.

CREATE TABLE marcas(
id_marca INT PRIMARY KEY AUTO_INCREMENT,
nombre_marca VARCHAR(50) NOT NULL,
pais_origen VARCHAR(50),
fecha_registro DATE
);

-- 3. UNIDADES_MEDIDA
-- Sirve para registrar unidades de medida.

CREATE TABLE unidades_medida(
id_unidad INT PRIMARY KEY AUTO_INCREMENT,
nombre_unidad VARCHAR(30) NOT NULL,
abreviatura VARCHAR(10),
activo BOOLEAN DEFAULT TRUE
);

-- 4. MONEDAS
-- Sirve para registrar monedas aceptadas.

CREATE TABLE monedas(
id_moneda INT PRIMARY KEY AUTO_INCREMENT,
nombre VARCHAR(30) NOT NULL,
simbolo VARCHAR(10),
tipo_moneda DECIMAL(8,2) CHECK(tipo_moneda>0)
);

-- 5. FORMAS_PAGO
-- Sirve para registrar las formas de pago.

CREATE TABLE formas_pago(
id_pago INT PRIMARY KEY AUTO_INCREMENT,
nombre VARCHAR(40) NOT NULL,
comision DECIMAL(5,2) DEFAULT 0,
activo BOOLEAN DEFAULT TRUE
);

-- 6. METODOS_ENVIO
-- Sirve para registrar métodos de envío.

CREATE TABLE metodos_envio(
id_envio INT PRIMARY KEY AUTO_INCREMENT,
direccion VARCHAR(50) NOT NULL,
costo DECIMAL(8,2),
descripcion TEXT
);

-- 7. ALMACENES
-- Sirve para registrar sucursales.

CREATE TABLE almacenes(
id_almacen INT PRIMARY KEY AUTO_INCREMENT,
almacen VARCHAR(60) NOT NULL,
direccion TEXT,
capacidad INT
);

-- 8. ESTADOS_PEDIDO
-- Sirve para registrar estados del pedido.

CREATE TABLE estados_pedido(
id_estado INT PRIMARY KEY AUTO_INCREMENT,
pedido VARCHAR(30) NOT NULL,
descripcion TEXT,
activo BOOLEAN DEFAULT TRUE
);

-- 9. TIPOS_CLIENTE
-- Sirve para registrar tipos de clientes.

CREATE TABLE tipos_cliente(
id_tipo INT PRIMARY KEY AUTO_INCREMENT,
nombre VARCHAR(40) NOT NULL,
descuento DECIMAL(5,2) DEFAULT 0,
descripcion TEXT
);

-- 10. PROVEEDORES
-- Sirve para registrar proveedores.

CREATE TABLE proveedores(
id_proveedor INT PRIMARY KEY AUTO_INCREMENT,
empresa VARCHAR(80) NOT NULL,
telefono VARCHAR(20),
correo VARCHAR(80),
activo BOOLEAN DEFAULT TRUE
);

-- ELIMINAR TABLAS (Orden inverso de creación)

DROP TABLE IF EXISTS proveedores;
DROP TABLE IF EXISTS tipos_cliente;
DROP TABLE IF EXISTS estados_pedido;
DROP TABLE IF EXISTS almacenes;
DROP TABLE IF EXISTS metodos_envio;
DROP TABLE IF EXISTS formas_pago;
DROP TABLE IF EXISTS monedas;
DROP TABLE IF EXISTS unidades_medida;
DROP TABLE IF EXISTS marcas;
DROP TABLE IF EXISTS categorias_producto;