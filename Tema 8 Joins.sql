# Ejercicios de sala 8 JOINS 

# 1. Genera un reporte de todos los clientes que han realizado ordenes. Se requiere
# mostrar el número del cliente, nombre de la empresa y número de la orden.
# DEBERÁ DEVOLVER 23 REGISTROS

SELECT c.num_cliente, c.compania, o.num_orden
FROM clientes AS c
INNER JOIN ordenes AS o
    ON c.num_cliente = o.num_cliente;

---------------------------------------------------------
# 2. El reporte anterior debe ser modificado para incluir fecha de la orden y además la
# formación se debe ordenar en forma descendente por fecha de la orden.
# DEBERÁ DEVOLVER 23 REGISTROS

SELECT c.num_cliente, c.compania, o.num_orden, o.fecha_orden
FROM clientes AS c
INNER JOIN ordenes AS o
    ON c.num_cliente = o.num_cliente
ORDER BY o.fecha_orden DESC;
-------------------------------------
# 3. Genera un query que presente el nombre del proveedor, el número de inventario, la
# descripción del producto, unidades y precio por unidad.
# DEBERÁ DEVOLVER 74 REGISTROS

SELECT p.nombre_proveedor, i.num_inventario, i.descripcion, i.unidad, i.precio_unitario
FROM inventarios AS i
INNER JOIN proveedores AS p
    ON i.codigo_proveedor = p.codigo_proveedor;
-----------------------------------------------------
# 4. Se requiere mostrar una lista de todos los artículos en la orden número 1004,
# incluyendo una descripción de cada articulo.
# DEBERÁ DEVOLVER 4 REGISTROS

SELECT a.num_orden, a.num_articulo, i.descripcion
FROM articulos AS a
INNER JOIN inventarios AS i
    ON a.num_inventario = i.num_inventario
    AND a.codigo_proveedor = i.codigo_proveedor
WHERE a.num_orden = 1004;
-----------------------------------------------
# 5. Realizar una consulta que muestre el nombre, apellido de clientes, direccion1,
# ciudad, nombre de estado (no clave), este reporte deberá ordenarse por ciudad en
# forma descendente y solo para aquellos clientes que el estado comience con una letra
# A.
# DEBERÁ DEVOLVER 2 REGISTROS

SELECT c.nombre, c.apellidos, c.direccion1, c.ciudad, e.nombre AS nombre_estado
FROM clientes AS c
INNER JOIN estados AS e
    ON c.estado = e.estado
WHERE e.estado LIKE 'A%'
ORDER BY c.ciudad DESC;
-----------------------------------------
# 6. Genera un query en el cual se liste el nombre completo del cliente, número de orden
# y número de articulo para la orden 1007.
# DEBERÁ DEVOLVER 5 REGISTROS

SELECT CONCAT(c.nombre, ' ', c.apellidos) AS nombre_completo,
       o.num_orden, a.num_articulo
FROM clientes AS c
INNER JOIN ordenes AS o
    ON c.num_cliente = o.num_cliente
INNER JOIN articulos AS a
    ON o.num_orden = a.num_orden
WHERE o.num_orden = 1007;
--------------------------------------------
# 7. Realiza un query que muestre los articulos vendidos por cada orden, dicho query
# debe listar num_orden, num_articulo, num_inventario, codigo_proveedor,
# nombre_proveedor. El reporte debe ordenarse por número de orden e número de
# artículo.
# DEBERÁ DEVOLVER 67 REGISTROS

SELECT a.num_orden, a.num_articulo, a.num_inventario,
       a.codigo_proveedor, p.nombre_proveedor
FROM articulos AS a
INNER JOIN proveedores AS p
    ON a.codigo_proveedor = p.codigo_proveedor
ORDER BY a.num_orden, a.num_articulo;
-------------------------------------------------
# 8. Genera un query q muestre el nombre del estado (no el código), y el total de clientes
# que existen por cada estado en la tabla customer.
# DEBERÁ DEVOLVER 10 REGISTROS

SELECT e.nombre AS nombre_estado, COUNT(c.num_cliente) AS total_clientes
FROM estados AS e
INNER JOIN clientes AS c
    ON e.estado = c.estado
GROUP BY e.nombre;
------------------------------------------------
# 9. Modifica el query anterior para que solo se muestren aquellos requistros donde
# existan mas de dos clientes por cada estado, adicionalmente el reporte debe
# presentarse en orden descendente.
# DEBERÁ DEVOLVER 1 REGISTROS

SELECT e.nombre AS nombre_estado, COUNT(c.num_cliente) AS total_clientes
FROM estados AS e
INNER JOIN clientes AS c
    ON e.estado = c.estado
GROUP BY e.nombre
HAVING COUNT(c.num_cliente) > 2
ORDER BY total_clientes DESC;
---------------------------------------------
# 10. Presenta una consulta que muestra la fecha de la orden y el promedio del total
# price de todos los articulos generados por cada día. Finalmente, este query ordenalo
# descendentemente por la columna promedio.
# DEBERÁ DEVOLVER 19 REGISTROS

SELECT o.fecha_orden, AVG(a.precio_total) AS promedio_precio
FROM ordenes AS o
INNER JOIN articulos AS a
    ON o.num_orden = a.num_orden
GROUP BY o.fecha_orden
ORDER BY promedio_precio DESC;
--------------------------------------------
# 1. Realiza un query que muestre todos los productos que se tienen en el inventario, si
# estos han sido ordenados debe mostrarse la información del número de orden.
# Ordena la información por num_orden.
# DEBERÁ DEVOLVER 102 REGISTROS

SELECT i.num_inventario, i.descripcion, a.num_orden
FROM inventarios AS i
LEFT JOIN articulos AS a
    ON i.num_inventario = a.num_inventario
    AND i.codigo_proveedor = a.codigo_proveedor
ORDER BY a.num_orden;
-----------------------------------------------------
# 2. Genera un query que liste la información de los proveedores, sin embargo, se desea
# mostrar información del número de orden si estos han facturado.
# DEBERÁ DEVOLVER 67 REGISTROS

SELECT p.codigo_proveedor, p.nombre_proveedor, a.num_orden
FROM proveedores AS p
LEFT JOIN articulos AS a
    ON p.codigo_proveedor = a.codigo_proveedor
ORDER BY p.codigo_proveedor;
----------------------------------
# 3. Realiza un query donde se muestren todos los clientes, hayan o no generado
# ordenes. Las columnas a mostrar seran el nombre completo (nombre, apellidos),
# num_orden y fecha_orden.
# DEBERÁ DEVOLVER 35 REGISTROS

SELECT CONCAT(c.nombre, ' ', c.apellidos) AS nombre_completo,
       o.num_orden, o.fecha_orden
FROM clientes AS c
LEFT JOIN ordenes AS o
    ON c.num_cliente = o.num_cliente
ORDER BY nombre_completo;
----------------------------
# 4. Muestra un reporte donde se presente el nombre de todos los estados que existan
# en la tabla estado, mas las columna num_cliente, apellidos y telefono de la tabla
# clientes. Si existen clientes dentro del estado se debe presentar la información
# correspondiente dentro de las 3 columnas de clientes, si el estado no tiene asociados
# clientes, dichas columnas deberán mostrarse con valor nulo. Ordena por nombre del
# estado.
# DEBERÁ DEVOLVER 72 REGISTROS

SELECT e.nombre AS nombre_estado,
       c.num_cliente, c.apellidos, c.telefono
FROM estados AS e
LEFT JOIN clientes AS c
    ON e.estado = c.estado
ORDER BY e.nombre;

----- TERMINA INER_JOIN-----