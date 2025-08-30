-- 1. CREAR BASE DE DATOS

DROP DATABASE IF EXISTS Adriel_Romero_final;
CREATE DATABASE Adriel_Romero_final;
USE Adriel_Romero_final;

-- CREACION DE TABLA PRINCIPAL

CREATE TABLE mensajeria (
    cod_distribuidor INT PRIMARY KEY,
    nombre CHAR(20),
    apellido_pat CHAR(20),
    apellido_mat CHAR(20),
    calle_num CHAR(20),
    colonia CHAR(20),
    cp CHAR(5),
    delegacion CHAR(50),
    telefono_1 CHAR(10),
    telefono_2 CHAR(10),
    pagina_web CHAR(50),
    correo CHAR(50),
    RFC CHAR(13)
);

-- CREACION DE TABLA DE BACKUP O RECUPERACION

CREATE TABLE mensajeria_backup (
    cod_distribuidor INT PRIMARY KEY,
    nombre CHAR(20),
    apellido_pat CHAR(20),
    apellido_mat CHAR(20),
    calle_num CHAR(20),
    colonia CHAR(20),
    cp CHAR(5),
    delegacion CHAR(50),
    telefono_1 CHAR(10),
    telefono_2 CHAR(10),
    pagina_web CHAR(50),
    correo CHAR(50),
    RFC CHAR(13)
);


-- CREACION DE PROCEDURES

DROP PROCEDURE IF EXISTS inserta_mensajeria;

delimiter $$
CREATE PROCEDURE inserta_mensajeria (
    P_cod INT, P_nombre CHAR(20), P_apellido_pat CHAR(20),
    P_apellido_mat CHAR(20), P_calle_num CHAR(20), P_colonia CHAR(20),
    P_cp CHAR(5), P_delegacion CHAR(50), P_telefono_1 CHAR(10),
    P_telefono_2 CHAR(10), P_pagina_web CHAR(50), P_correo CHAR(50),
    P_RFC CHAR(13)
)
BEGIN
    INSERT INTO mensajeria_backup
    VALUES (P_cod, P_nombre, P_apellido_pat, P_apellido_mat,
            P_calle_num, P_colonia, P_cp, P_delegacion,
            P_telefono_1, P_telefono_2, P_pagina_web, P_correo, P_RFC);
END $$
delimiter ;


--  PRODEDURE ACTUALIZA
DROP PROCEDURE IF EXISTS actualiza_mensajeria;

delimiter $$
CREATE PROCEDURE actualiza_mensajeria (
    P_cod INT, P_nombre CHAR(20), P_apellido_pat CHAR(20),
    P_apellido_mat CHAR(20), P_calle_num CHAR(20), P_colonia CHAR(20),
    P_cp CHAR(5), P_delegacion CHAR(50), P_telefono_1 CHAR(10),
    P_telefono_2 CHAR(10), P_pagina_web CHAR(50), P_correo CHAR(50),
    P_RFC CHAR(13)
)
BEGIN
    UPDATE mensajeria_backup
    SET nombre = P_nombre,
        apellido_pat = P_apellido_pat,
        apellido_mat = P_apellido_mat,
        calle_num = P_calle_num,
        colonia = P_colonia,
        cp = P_cp,
        delegacion = P_delegacion,
        telefono_1 = P_telefono_1,
        telefono_2 = P_telefono_2,
        pagina_web = P_pagina_web,
        correo = P_correo,
        RFC = P_RFC
    WHERE cod_distribuidor = P_cod;
END $$
delimiter ;


--  PROCEDURE BORRA
DROP PROCEDURE IF EXISTS borra_mensajeria;

delimiter //
CREATE PROCEDURE borra_mensajeria (P_cod INT)
BEGIN
    DELETE FROM mensajeria_backup
    WHERE cod_distribuidor = P_cod;
END //

DELIMITER ;

-- =====================================================
-- 8. Trigger AFTER INSERT + pruebas
-- =====================================================

DROP TRIGGER IF EXISTS inserta_BI_mensajeria;

delimiter $$
CREATE TRIGGER inserta_BI_mensajeria
AFTER INSERT ON mensajeria
FOR EACH ROW
BEGIN
    INSERT INTO mensajeria_backup
    VALUES (NEW.cod_distribuidor, NEW.nombre, NEW.apellido_pat, NEW.apellido_mat,
            NEW.calle_num, NEW.colonia, NEW.cp, NEW.delegacion,
            NEW.telefono_1, NEW.telefono_2, NEW.pagina_web, NEW.correo, NEW.RFC);
END $$
delimiter ;

-- PRUEBA Trigger INSERT
INSERT INTO mensajeria VALUES
(1,'Juan','Perez','Lopez','Calle 1','Centro','12345','CDMX',
 '5512345678','5598765432','www.mensajeria.com','correo@test.com','RFC1234567890');

SELECT * FROM mensajeria;
SELECT * FROM mensajeria_backup;

-- =====================================================
-- Trigger AFTER UPDATE + pruebas
-- =====================================================-

DROP TRIGGER IF EXISTS actualiza_BU_mensajeria;

delimiter //
CREATE TRIGGER actualiza_BU_mensajeria
AFTER UPDATE ON mensajeria
FOR EACH ROW
BEGIN
    UPDATE mensajeria_backup
    SET nombre = NEW.nombre,
        apellido_pat = NEW.apellido_pat,
        apellido_mat = NEW.apellido_mat,
        calle_num = NEW.calle_num,
        colonia = NEW.colonia,
        cp = NEW.cp,
        delegacion = NEW.delegacion,
        telefono_1 = NEW.telefono_1,
        telefono_2 = NEW.telefono_2,
        pagina_web = NEW.pagina_web,
        correo = NEW.correo,
        RFC = NEW.RFC
    WHERE cod_distribuidor = NEW.cod_distribuidor;
END //
delimiter ;

-- PRUEBA Trigger UPDATE
UPDATE mensajeria
SET nombre = 'Carlos', correo = 'carlos@test.com'
WHERE cod_distribuidor = 1;

SELECT * FROM mensajeria;
SELECT * FROM mensajeria_backup;

-- =====================================================
-- 10. Trigger AFTER DELETE + pruebas
-- =====================================================
DROP TRIGGER IF EXISTS borra_BD_mensajeria;

delimiter //
CREATE TRIGGER borra_BD_mensajeria
AFTER DELETE ON mensajeria
FOR EACH ROW
BEGIN
    DELETE FROM mensajeria_backup
    WHERE cod_distribuidor = OLD.cod_distribuidor;
END //
DELIMITER ;

-- PRUEBA Trigger DELETE
DELETE FROM mensajeria WHERE cod_distribuidor = 1;

SELECT * FROM mensajeria;
SELECT * FROM mensajeria_backup;