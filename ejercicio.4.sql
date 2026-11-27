USE db_ticktack;
/*consultas*/
SELECT * FROM users LIMIT 100;
SELECT COUNT(*) FROM users;

/*CONSULTAS*/
/*Renombrar de forma visual*/
SELECT  
id as identificador,
name as nombre_usuario
from users;
/*UPPER-LOWER-LENGTH-CONCAT*/
SELECT  
id ,
UPPER(name) AS nombre_mayus,
LOWER(name) AS nombre_minus,
LENGTH(name) AS longitud,
(20*2)AS operacion,
CONCAT('*',id,'*',name,'*') AS ID_NOMBRE,
CONCAT(id,'*',name) AS ID_NOMBRE
from users;

/*COPIA DE UNA TABLA*/
DROP TABLE IF EXISTS users_bck2;
CREATE TABLE users_bck2 AS 
SELECT 
id as identificador,
UPPER(name) AS nombre_mayus,
LOWER(name) AS nombre_minus,
LENGTH(name) AS longitud,
(20*2)AS operacion,
CONCAT('*',id,'*',name,'*') AS ID_NOMBRE
FROM users;

SELECT * FROM users_bck

/*AGREGAR */
ALTER TABLE users
ADD COLUMN nombre_mayus VARCHAR(100);

ALTER TABLE users
ADD COLUMN nombre_minus VARCHAR(100);

ALTER TABLE users
ADD COLUMN nombre_longitud INT;

ALTER TABLE users
ADD COLUMN nombre_operacion VARCHAR(100);

ALTER TABLE users
ADD COLUMN id_nombre VARCHAR(100);

SELECT * FROM users;

/*UPDATE*/
SET SQL_SAFE_UPDATES =0;

UPDATE users
SET nombre_mayus = UPPER(name);

UPDATE users
SET nombre_minus = LOWER(name);

UPDATE users
SET nombre_longitud = LOWER(name);

UPDATE users
SET operacion = (20*2);

UPDATE users
SET id_nombre = CONCAT(id,name);




