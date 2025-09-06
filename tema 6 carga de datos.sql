----------------------- CARGA DE DATOS EN LAS TABLAS -------------------------------------------------------
SHOW VARIABLES LIKE 'secure_file_priv';

SHOW FULL TABLES FROM adriel_romero_inventarios;

 desc articulos;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/articulos.txt'
INTO TABLE articulos
FIELDS TERMINATED BY '|'
LINES TERMINATED BY '\n';

SELECT COUNT(*) FROM articulos;

-- desc clientes;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/clientes.txt'
INTO TABLE clientes
FIELDS TERMINATED BY '|'
LINES TERMINATED BY '\n';

SELECT COUNT(*) FROM clientes;


 desc estados;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/estados.txt'
INTO TABLE estados
FIELDS TERMINATED BY '|'
(estado, nombre);

SELECT COUNT(*) FROM estados;


 desc inventarios;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/inventarios.txt'
INTO TABLE inventarios
FIELDS TERMINATED BY '|'
LINES TERMINATED BY '\n';

SELECT COUNT(*) FROM inventarios;


desc proveedores;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/proveedores.txt'
INTO TABLE proveedores
FIELDS TERMINATED BY '|'
LINES TERMINATED BY '\n';

SELECT COUNT(*) FROM proveedores;
SET @@SESSION.sql_mode='ALLOW_INVALID_DATES'; -- esta linea sirve para borrar formatos de fecha --
 desc ordenes;
LOAD DATA INFILE 'C:/ProgramData/MySQL/MySQL Server 8.0/Uploads/ordenes.txt'
INTO TABLE ordenes
FIELDS TERMINATED BY '|'
LINES TERMINATED BY '\n'
(num_orden, @fecha_orden, num_cliente, instrucciones, disponible,
num_pedido, @fecha_envio, peso_envio, cargo_envio, @fecha_pago)
SET fecha_orden=STR_TO_DATE(@fecha_orden, '%d/%m/%Y'),
	fecha_envio=STR_TO_DATE(@fecha_envio, '%d/%m/%Y'),
	fecha_pago=STR_TO_DATE(@fecha_pago, '%d/%m/%Y');

SELECT COUNT(*) FROM ordenes;
    
------------------- ----------------------------------------------------

SELECT COUNT(*) FROM articulos;    
SELECT COUNT(*) FROM clientes;
SELECT COUNT(*) FROM estados;
SELECT COUNT(*) FROM inventarios;
SELECT COUNT(*) FROM ordenes;
SELECT COUNT(*) FROM proveedores;

ALTER TABLE estados
ADD CONSTRAINT pk_estado
	PRIMARY KEY (estado);

ALTER TABLE clientes
ADD CONSTRAINT pk_clientes
	PRIMARY KEY (num_cliente);
    
ALTER TABLE ordenes
ADD CONSTRAINT pk_ordenes
	PRIMARY KEY (num_orden);
    
ALTER TABLE articulos
ADD CONSTRAINT pk_articulos
	PRIMARY KEY (num_articulo, num_orden); 
    
ALTER TABLE inventarios
ADD CONSTRAINT pk_inventarios
	PRIMARY KEY (num_inventario, codigo_proveedor);   

ALTER TABLE proveedores
ADD CONSTRAINT pk_proveedores
	PRIMARY KEY (codigo_proveedor);     
    
---------- CREACION DE FOREN KEY --------------------
ALTER TABLE clientes
ADD CONSTRAINT fk_clientes FOREIGN KEY (estado)
REFERENCES estados(estado);

SET @@SESSION.sql_mode='ALLOW_INVALID_DATES';
ALTER TABLE ordenes
ADD CONSTRAINT fk_ordenes FOREIGN KEY (num_cliente)
REFERENCES clientes(num_cliente);


ALTER TABLE articulos
ADD CONSTRAINT fk_articulos1 FOREIGN KEY (num_orden)
REFERENCES ordenes(num_orden);

-- Corregimos la base porque el cliente la tenía mal
DELETE FROM articulos
WHERE num_orden NOT IN (SELECT num_orden FROM ordenes);

ALTER TABLE articulos
ADD CONSTRAINT fk_articulos2 FOREIGN KEY (num_inventario, codigo_proveedor)
REFERENCES inventarios(num_inventario, codigo_proveedor);

ALTER TABLE inventarios
ADD CONSTRAINT fk_inventario FOREIGN KEY (codigo_proveedor)
REFERENCES proveedores(codigo_proveedor);
       
    
SELECT TABLE_NAME, CONSTRAINT_NAME, CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE 
TABLE_NAME IN ('ordenes','clientes','proveedores','inventarios','articulos','estados')
ORDER BY TABLE_NAME;