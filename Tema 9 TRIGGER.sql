-- use adriel_romero_inventarios;

select * from ordenes;
-- a)
SELECT * FROM ordenes WHERE Num_orden = 1002;

-- b)
ALTER TABLE ordenes
ADD COLUMN total DECIMAL(12,2);

-- c)
SELECT SUM(precio_total) AS total_orden
FROM articulos
WHERE Num_orden = 1002;

-- d)
DELIMITER $$
CREATE TRIGGER ordenes_actualizaTotal
AFTER INSERT ON articulos
FOR EACH ROW
BEGIN
   UPDATE ordenes
   SET total = (
       SELECT SUM(precio_total)
       FROM articulos
       WHERE num_orden = NEW.num_orden
   )
   WHERE num_orden = NEW.num_orden;
END$$

DELIMITER ;

-- e)
SELECT * FROM articulos WHERE Num_orden = 1002;

-- f)
INSERT INTO articulos VALUES (3, 1002, 4, 'HSK', 2, 1920);

-- g)
SELECT * FROM ordenes WHERE Num_orden = 1002;