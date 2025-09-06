# 1. Agrega un registro en la tabla estados con los valores:
# Estado: MX
# Nombre: Edo. Mexico
----------- INSERTAMOS DATOS EN LA TABLA DE ESTADOS -------------
INSERT INTO estados (estado, nombre) VALUES ('MX', 'Edo. Mexico');

# 2. . Inserta un nuevo cliente en la tabla clientes con los siguientes valores:
# COLUMNA VALOR
# Num_cliente 129
# nombre Tu nombre
# apellidos Tu apellido paterno
# compania UNAM
# direccion1 Alcanfores San Juan
# direccion2 Columna nula (SIN NINGÚN VALOR)
# ciudad Mexico
# estado MX (recuerda que es en MAYÚSCULAS)
# cp 53150
# telefono 55-56231643
# NOTA: RECUERDA QUE TODOS LOS VALORES SON CARÁCTER, EXCEPTO
# num_cliente

----- INSERTAMOS DATOS EN LA TABLA CLIENTES -----------

INSERT INTO clientes (Num_cliente, Nombre, apellidos, compania, direccion1, direccion2, ciudad, estado, cp, telefono)
VALUES ('129', 'Adriel', 'Romero', 'UNAM', 'Alcanfores San Juan', ' ', 'Mexico', 'MX', '53150', '55-56231643');

# 3. Modifica la tabla inventarios. La columna a modificar será precio_unitario
# con un valor de $45.00 en donde los registros tengan un valor de $40.00.

----- ACTUALIZAMOS EL PRECIO DE 45 A 40 EN LA TABLA DE INVENTARIOS -------

UPDATE inventarios
SET precio_unitario = 45.00
WHERE precio_unitario = 40.00;

# 4. Ejecuta las siguientes sentencias:
# COMMIT WORK;
# Esta sentencia grabara definitivamente los cambios que acabas de aplicar a
# tus tablas, así no perderás tu trabajo.
# Posteriormente ejecuta la siguiente sintaxis para iniciar una nueva
# transacción.

################ REALIZAMOS COMMIT WORK GUARDA LOS CAMBIOS #########

COMMIT WORK;

########## EJECUTAMOS NUEVA SENTENCIA BEGIN WORK PARA INICIAR NUEVA SINTAXIS ######

BEGIN WORK;

# 5. Borra el registro de la tabla clientes que agregaste en el punto 2.
# NOTA. UTILIZA EL VALOR DE LA LLAVE PRIMARIA PARA QUE ELIMINES
# 1 SOLO REGISTRO

-------- BORRAMOS EL REGISTRO QUE INGRESAMOS EN EL PUNTO 2 --------
DELETE FROM clientes
WHERE Num_cliente = 129;

# 6. Realiza una consulta para ver la columna num_cliente, nombre y apellidos de
# tabla clientes. ¿El registro con tu nombre aparece, SI/NO POR QUE?

----- REALIZAMOS LA CONSULTA DE LO QUE BORRAMOS Y VEMOS SI SE BORRO EL REGISTRO DEL PUNTO ANTERIOR -------

select num_cliente, Nombre, apellidos from clientes
where num_cliente IN ('129', 'Adriel', 'Romero');

# 7. Ejecuta la siguiente sentencia: ROLLBACK WORK;
# Esta sentencia deshace las operaciones realizadas ha partir del ultimo
# commit. Es decir, la operación de borrado del punto 5 se deshace.

----- ROLL BACK DESHACE LAS OPERACIONES REALIZADAS A PARTIR DEL ULTIMO COMMIT -----

ROLLBACK;

# 8. Realiza una consulta para ver la columna num_cliente, nombre y apellidos
# de tabla clientes. ¿El registro con tu nombre aparece, SI/NO POR QUE?

----- REALIZAMOS LA CONSULTA PARA VER SI HEMOS VUELTO AL PUNTO DE PARTIDA DEL ULTIMO COMMIT -----
select num_cliente, Nombre, apellidos from clientes
where num_cliente IN ('129', 'Adriel', 'Romero');

# 9.Genera una consulta que presente de la tabla articulos, la sumatoria del la
# columna precio_total y la columna num_orden. En este reporte debes
# generar grupos por num_orden.
----- Consulta de la tabla articulos realizando una sumatoria y un group by -----

SELECT
    Num_orden,
    SUM(precio_total) AS Suma_precio_total,
    SUM(Num_orden) AS Suma_num_orden
FROM
    articulos
GROUP BY
    Num_orden;
    
# 10 .Del punto anterior condiciona para que los grupos se desplieguen siempre y
# cuando la sumatoria del precio_total sea mayor a $250.00

SELECT
    Num_orden,
    SUM(precio_total) AS Suma_precio_total,
    SUM(Num_orden) AS Suma_num_orden
FROM
    articulos
GROUP BY
    Num_orden
HAVING
    SUM(precio_total) > 250.00;
      