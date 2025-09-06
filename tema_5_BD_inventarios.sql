-- DROP DATABASE adriel_romero_inventarios;
CREATE DATABASE adriel_romero_inventarios;

USE adriel_romero_inventarios;

create table estados
(
estado CHAR(2),
nombre CHAR(15)
);

CREATE TABLE clientes 
(
Num_cliente INT,
Nombre CHAR(15),
apellidos CHAR(15),
compania CHAR(20),
direccion1 CHAR(20),
direccion2 CHAR(20),
ciudad CHAR(15),
estado CHAR(2),
cp CHAR(5),
telefono CHAR(18)
);


create table articulos
(
Num_articulo SMALLINT,
Num_orden INT,
Num_inventario SMALLINT,
Codigo_proveedor char(3),
cantidad SMALLINT,
precio_total DECIMAL(8,2)
);

create table proveedores
(
Codigo_proveedor char(3),
Nombre_proveedor char(20)
);

create table Ordenes
(
Num_orden int,
Fecha_orden DATE,
num_cliente INT,
instrucciones CHAR(40),
disponible CHAR(1),
num_pedido CHAR(10),
fecha_envio DATE,
peso_envio DECIMAL(8,2),
cargo_envio DECIMAL(6,2),
fecha_pago DATE
);

CREATE TABLE inventarios 
(
Num_inventario SMALLINT,
Codigo_proveedor CHAR(3),
descripcion CHAR(15),
precio_unitario DECIMAL(6,2),
unidad CHAR(4),
descrpicion_unidad CHAR(15)
);