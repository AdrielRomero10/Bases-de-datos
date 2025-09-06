DROP DATABASE IF EXISTS adriel_romero_tareas;
CREATE DATABASE IF NOT EXISTS adriel_romero_tareas;
USE adriel_romero_tareas;

DROP TABLE IF EXISTS mobiliario;

CREATE TABLE IF NOT EXISTS mobiliario
(idArticulo int, descripcion char(50), existencia int);

-- PUNTO 2.1: Ejecuta la sentencia de borrado if exists
-- PUNTO 2.2: Cambia el delimitador por //
-- PUNTO 2.3 y 2.4: Crea el procedimiento con 3 parámetros e inserta los datos
-- PUNTO 2.5: Regresa el delimitador a ;

DROP PROCEDURE IF EXISTS insertaMobiliario;
DELIMITER //
CREATE PROCEDURE insertaMobiliario(
    IN P_id INT,
    IN P_descripcion CHAR(50),
    IN P_existencia INT
)
BEGIN
    INSERT INTO mobiliario (idArticulo, descripcion, existencia)
    VALUES (P_id, P_descripcion, P_existencia);
END//
DELIMITER ;

# 2.6 Ejecuta el procedimiento y comprueba con la sentencia select sobre la tabla mobiliario
# que tu registro se guardó correctamente.

-- Comprobación
CALL insertaMobiliario(1, 'Sofa', 20);
SELECT * FROM mobiliario;

# 3. Crea un procedimiento almacenado llamado actualizaMobiliario
# 3.1 Ejecuta la sentencia de borrado if exists para asegurar que no lo tengas previamente
# 3.2 Cambia el delimitador por //
# Delimiter //
# 3.3 Crea el procedimiento con 3 parámetros, no indiques el tipo de parámetro, solo
# nombre y tipo de dato.
# P_id int
# P_descripcion char(50)
# P_existencia int
# 3.4 Cuerpo del procedimiento. Debe realizar un update en la tabla mobiliario permitiendo
# modificar los valores de las columnas descripción y existencia DONDE el idArticulo sea
# igual al parámetro p_id.
# 3.5 Regresa el delimitador a ;
# Delimiter ;

-- Actualiza Mobiliario
DROP PROCEDURE IF EXISTS actualizaMobiliario;
DELIMITER //
CREATE PROCEDURE actualizaMobiliario (
   IN P_id INT,
   IN P_descripcion CHAR(50),
   IN P_existencia INT
)
BEGIN
   UPDATE mobiliario
   SET descripcion = P_descripcion,
       existencia = P_existencia
   WHERE idArticulo = P_id;
END //
DELIMITER ;

# 3.6 Ejecuta el procedimiento y comprueba con la sentencia select sobre la tabla
# mobiliario, que el registro fue modificado con los nuevos valores.
-- Comprobación
CALL actualizaMobiliario(1, 'sofa cama matrimonial', 15);
SELECT * FROM mobiliario;

# 4. Crea un procedimiento almacenado llamado selectMobiliario
# 4.1 Ejecuta la sentencia de borrado if exists para asegurar que no lo tengas previamente
# 4.2 Cambia el delimitador por //
# Delimiter //
# 4.3 Crea el procedimiento con 1 parámetro, no indiques el tipo de parámetro, solo
# nombre y tipo de dato.
# P_id int
# 4.4 Cuerpo del procedimiento. Debe realizar un select en la tabla mobiliario DONDE el
# idArticulo sea igual al parámetro p_id.
# 4.5 Regresa el delimitador a ;
# Delimiter ;
# 4.6

-- SelectMobilirio
DROP PROCEDURE IF EXISTS selectMobiliario;
DELIMITER //
CREATE PROCEDURE selectMobiliario (
   IN P_id INT
)
BEGIN
   SELECT * FROM mobiliario WHERE idArticulo = P_id;
END //
DELIMITER ;

# 4.6 Ejecuta el procedimiento y comprueba que a través de él ves el registro que creaste y
# modificaste.
-- Comprobación
CALL selectMobiliario(1);

# 5. Crea un procedimiento almacenado llamado borraMobiliario
# 5.1 Ejecuta la sentencia de borrado if exists para asegurar que no lo tengas previamente
# 5.2 Cambia el delimitador por //
# Delimiter //
# 5.3 Crea el procedimiento con 1 parámetro, no indiques el tipo de parámetro, solo
# nombre y tipo de dato.
# P_id int
# 5.4 Cuerpo del procedimiento. Debe realizar un delete en la tabla mobiliario DONDE el
# idArticulo sea igual al parámetro p_id.
# 5.5 Regresa el delimitador a ;
# Delimiter ;

-- borra mobiliario
DROP PROCEDURE IF EXISTS borraMobiliario;
DELIMITER //
CREATE PROCEDURE borraMobiliario (
   IN P_id INT
)
BEGIN
   DELETE FROM mobiliario WHERE idArticulo = P_id;
END //
DELIMITER ;

# 5.6 Ejecuta el procedimiento y comprueba con una sentencia select que el registro ya no
# existe.
-- Comprobación
CALL borraMobiliario(1);
SELECT * FROM mobiliario;





