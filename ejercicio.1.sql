/************************************************************************************************************************
 *                                      UNIVERSIDAD TECNOLOGICA - UTE                                                   *
 *                                         ESCUELA DE TECNOLOGIAS                                                       *
 *                                         DESARROLLO DE SOFTWARE                                                       *
 *                                                                                                                      *
 *  Fuente:         CONSULTAS (DDL-DML)                                                                                 *
 *  Desarrollo:     Ing.Cristian Rivadeneira Cedeño MSc.                                                                *
 *  Actualización:  Fecha: 13/11/2026                                                                                   *
 *  Autores: Francesco Navas                                                                                            *
 *  - Script:       Administración_MYSQL                                                                                *
 ************************************************************************************************************************/

DROP DATABASE IF EXISTS db_tienda_v1;

CREATE DATABASE db_tienda_v1 CHARACTER SET utf8mb4;
/*Llamamos a la base de datos*/
USE db_tienda_v1;

DROP TABLE IF EXISTS fabricantes_bck;
CREATE TABLE fabricantes_bck AS
SELECT * FROM fabricantes;

DROP TABLE IF EXISTS productos_bck;
CREATE TABLE productos_bck AS
SELECT * FROM productos;

/*Creamos Tabla Fabricantes*/
CREATE TABLE fabricantes (
  id_fabricante INT  AUTO_INCREMENT PRIMARY KEY,
  nombre_fabricante VARCHAR(100) NOT NULL
);

SELECT * FROM fabricantes LIMIT 100;
SELECT * FROM fabricantes;
/*Creamos Tabla Productos*/
CREATE TABLE productos (
 id_producto INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
 nombre_prod VARCHAR(100) NOT NULL,
 precio_prod DOUBLE NOT NULL,
 id_fabricante INT  NOT NULL,
 FOREIGN KEY (id_fabricante) REFERENCES fabricantes(id_fabricante)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

SELECT * FROM productos limit 100;
/* Insert registros*/

INSERT INTO fabricantes (id_fabricante,nombre_fabricante )  VALUES(1, 'Asus');
INSERT INTO fabricantes (id_fabricante,nombre_fabricante )  VALUES(2, 'Lenovo');
INSERT INTO fabricantes (id_fabricante,nombre_fabricante )  VALUES(3, 'Hewlett-Packard');
INSERT INTO fabricantes (id_fabricante,nombre_fabricante )  VALUES(4, 'Samsung');
INSERT INTO fabricantes (id_fabricante,nombre_fabricante )  VALUES(5, 'Seagate');
INSERT INTO fabricantes (id_fabricante, nombre_fabricante) VALUES(10, 'Huawei');
INSERT INTO fabricantes (id_fabricante, nombre_fabricante) VALUES(11, 'Xiaomi');
INSERT INTO fabricantes (id_fabricante, nombre_fabricante) VALUES(12,'Legion');





SELECT count(*) FROM fabricantes;
INSERT INTO fabricantes Values(6 , "Crucial");
INSERT INTO fabricantes Values(7 , "Gigabyte");
describe fabricantes;/*IDENTIFICAR COLUMNAS*/
/* 3 FORMA*/

INSERT INTO fabricantes (nombre_fabricante) VALUES('Dell');
INSERT INTO fabricantes (nombre_fabricante) VALUES('Apple');


 
INSERT INTO productos(id_producto,nombre_prod,precio_prod,id_fabricante)  Values (1, "Disco duro SATA3 1TB", 86.99, 5);
INSERT INTO productos(id_producto,nombre_prod,precio_prod,id_fabricante)  Values (2, "Memoria RAM DDR4 8GB", 120.00, 6);
INSERT INTO productos(id_producto,nombre_prod,precio_prod,id_fabricante)  Values (3, "Disco SSD 1 TB", 150.99, 4);
INSERT INTO productos(id_producto,nombre_prod,precio_prod,id_fabricante)  Values (4, "GeForce GTX 1050Ti", 185.00, 7);
INSERT INTO productos(id_producto,nombre_prod,precio_prod,id_fabricante)  Values (5, "GeForce GTX 1080 Xtreme", 755.00, 6);
INSERT INTO productos(id_producto,nombre_prod,precio_prod,id_fabricante)  Values (6, "Monitor 24 LED Full HD", 202.00, 1);
INSERT INTO productos(id_producto,nombre_prod,precio_prod,id_fabricante)  Values (7, "Monitor 27 LED Full HD", 245.99, 1);
INSERT INTO productos(id_producto,nombre_prod,precio_prod,id_fabricante)  Values (8, "Portatil Yoga 520", 559.00, 2);
SELECT * from productos;


/*2da Forma*/
INSERT INTO productos (nombre_prod,precio_prod,id_fabricante) VALUES('Portátil Ideapd 320', 444, 2);
INSERT INTO productos (nombre_prod,precio_prod,id_fabricante) VALUES('Impresora HP Deskjet 3720', 59.99, 3);
INSERT INTO productos (nombre_prod,precio_prod,id_fabricante) VALUES('Impresora HP Laserjet Pro M26nw', 180, 3);
/*3ra Forma */
INSERT INTO productos (nombre_prod,precio_prod,id_fabricante)
															  VALUES ('Portátil Ideapd 320', 444, 5),
																	 ('Portátil Ideapd 310', 180, 6),
																	 ('Impresora HP Deskjet XX70', 59.99, 4);
/*VISUALIZACION DATA*/


/*Consultas*/
ALTER TABLE fabricantes
ADD COLUMN  direccion VARCHAR(255) NULL;
ALTER TABLE fabricantes
ADD COLUMN  telefono VARCHAR(15) NULL;
ALTER TABLE fabricantes
ADD COLUMN correo_electronico VARCHAR(100) NULL;
ALTER TABLE fabricantes
ADD COLUMN pagina_web VARCHAR(255) NULL;

ALTER TABLE fabricantes
ADD COLUMN fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP;
SELECT * FROM fabricantes LIMIT 100;
/**/

    
-- CLASE 13/11/2026 : ACTUALIZACION


UPDATE fabricantes 
SET 
    direccion = 'ASUSTeK Computer Inc., 15, Li-Te Road, Taipei 112, Taiwán', 
    telefono = '+1 786-843-4350', 
    correo_electronico = 'soporte_asus@asus.com', 
    pagina_web = 'https://www.asus.com'
WHERE id_fabricante = 1;


UPDATE fabricantes 
SET 
    direccion = 'Lenovo, 1009 Think Place, Morrisville, NC 27560, EE. UU.', 
    telefono = '+1-855-253-6686', 
    correo_electronico = 'info@lenovo.com', 
    pagina_web = 'https://www.lenovo.com' 
 WHERE id_fabricante = 2;


UPDATE fabricantes 
SET 
    direccion = 'Samsung Electronics Co., Ltd., 129 Samsung-ro, Yeongtong-gu, Suwon-si, Gyeonggi-do, Corea del Sur', 
    telefono = '1-800-72-6786', 
    correo_electronico = 'info@samsung.com', 
    pagina_web = 'https://www.samsung.com' 
WHERE id_fabricante = 4;


UPDATE fabricantes 
SET 
    direccion = 'Seagate Technology, 47488 Kato Road, Fremont, CA 94538, EE. UU.', 
    telefono = '+1-800-732-4283', 
    correo_electronico = 'frontline@seagate.com', 
    pagina_web = 'https://www.seagate.com' 
WHERE id_fabricante = 5;


UPDATE fabricantes 
SET 
    direccion = 'Micron Technology, Inc., 8000 South Federal Way, Boise, ID 83707, EE. UU.', 
    telefono = '+1-208-363-5790', 
    correo_electronico = 'crucservice@micron.com', 
    pagina_web = 'https://www.crucial.com' 
WHERE id_fabricante = 6;


UPDATE fabricantes 
SET 
    direccion = 'Giga-Byte Technology Co., Ltd., No.6, Baoqiang Rd., Xindian Dist., New Taipei City 231, Taiwán', 
    telefono = '+886-2-8912-40', 
    correo_electronico = 'giga@giga.com', 
    pagina_web = 'https://www.gigabyte.com' 
WHERE id_fabricante = 7;

UPDATE fabricantes 
SET 
    direccion = 'Dell Technologies, 1 Dell Way, Round Rock, TX 78664, EE. UU.', 
    telefono = '1-877-275-3355', 
    correo_electronico = 'suport@dell.com', 
    pagina_web = 'https://www.dell.com' 
WHERE id_fabricante = 8;


UPDATE fabricantes 
SET 
    direccion = 'Apple Inc., One Apple Park Way, Cupertino, CA 95014, EE. UU.', 
    telefono = '1-800-692-7753', 
    correo_electronico = 'product-security@apple.com', 
    pagina_web = 'https://www.apple.com' 
WHERE id_fabricante = 9;


UPDATE fabricantes 
SET 
    direccion = 'HP Inc., 1501 Page Mill Road, Palo Alto, CA 94304, EE. UU.', 
    telefono = '+1-888-999-4747', 
    correo_electronico = 'hpprivacy@hp.com', 
    pagina_web = 'https://www.hp.com'
WHERE id_fabricante = 3;

UPDATE fabricantes 
SET 
    direccion = 'Huawei Technologies Co., Ltd., Bantian, Longgang District, Shenzhen, Guangdong 518129, China', 
    telefono = '+1-888-548-2934', 
    correo_electronico = 'supportusa@huawei.com', 
    pagina_web = 'https://www.huawei.com' 
WHERE id_fabricante = 10;

UPDATE fabricantes 
SET 
    direccion = 'Xiaomi Corporation, Xiaomi Campus, Anningzhuang Road, Haidian District, Beijing 100085, China', 
    telefono = '+86-10-6060-66', 
    correo_electronico = 'service.global@xiaomi.com', 
    pagina_web = 'https://www.mi.com'
WHERE id_fabricante = 11;


UPDATE fabricantes 
SET 
    direccion = 'Lenovo (sede global/América), 1009 Think Place, Morrisville, NC 27560, EE. UU.', 
    telefono = '+1-866-426-0911', 
    correo_electronico = 'info@lenovo.com', 
    pagina_web = 'https://www.www.lenovo.com/legion.com' 
WHERE id_fabricante = 12;

UPDATE fabricantes 
SET 
    direccion = 'ASUSTeK Computer Inc., 15, Li-Te Road, Taipei 112, Taiwán', 
    telefono = '+1 786-843-4350', 
    correo_electronico = 'soporte_asus@asus.com', 
    pagina_web = 'https://www.asus.com'
WHERE id_fabricante = 1;

ALTER TABLE fabricantes_bck
drop column telefono;

select * from fabricantes_bck