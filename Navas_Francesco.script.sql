/************************************************************************************************************************
 *                                      UNIVERSIDAD TECNOLOGICA - UTE                                                   *
 *                                         ESCUELA DE TECNOLOGIAS                                                       *
 *                                         DESARROLLO DE SOFTWARE                                                       *
 *                                                                                                                      *
 *  Materia:        Bases de Datos I                                                                                    *
 *  Actividad:      Práctica DML (Inserción y Actualización de Registros)                                               *
 *  Estudiante:     Francesco Navas                                                                                     *
 *  Fecha:          11/11/2026                                                                                          *
 ************************************************************************************************************************/

-- =========================================================================
-- 1. CONFIGURACIÓN Y CREACIÓN DE LA BASE DE DATOS
-- =========================================================================
DROP DATABASE IF EXISTS bd_dml_francesco;
CREATE DATABASE bd_dml_francesco CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE bd_dml_francesco;

-- =========================================================================
-- 2. DISEÑO DE TABLAS (DDL)
-- =========================================================================

-- Tabla Principal: Estudiantes
CREATE TABLE Estudiantes (
    Id_estudiante INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    Apellido VARCHAR(50) NOT NULL,
    Direccion VARCHAR(150), 
    Telefono VARCHAR(20), 
    Fecha_Nacimiento DATE, 
    Correo VARCHAR(100),
    Programa_Academico VARCHAR(100),
    Semestre INT, 
    Estado VARCHAR(20),
    Nacionalidad VARCHAR(50),
    Genero VARCHAR(20)
);

-- Tabla Secundaria: Matriculas (Relación 1 a N con Estudiantes)
CREATE TABLE Matriculas (
    ID_Matricula INT AUTO_INCREMENT PRIMARY KEY,
    Id_Estudiante INT,
    Año INT,
    Semestre VARCHAR(10),
    Fecha_Matricula DATE,
    Costo DECIMAL(10,2),
    Modalidad VARCHAR(20),
    Estado VARCHAR(20),
    Fecha_Pago DATE,
    Nota_promedio DECIMAL(4,2),
    Tipo_matricula VARCHAR(20),
    Creditos INT,
    Atributo_extra_1 VARCHAR(50) DEFAULT 'N/A',
    Atributo_extra_2 VARCHAR(50) DEFAULT 'N/A',
    Atributo_extra_3 VARCHAR(50) DEFAULT 'N/A',
    CONSTRAINT fk_estudiante_matricula 
        FOREIGN KEY (Id_Estudiante) 
        REFERENCES Estudiantes(Id_estudiante)
        ON UPDATE CASCADE 
        ON DELETE CASCADE
);

-- =========================================================================
-- 3. INSERCIÓN DE DATOS (INSERT INTO)
-- =========================================================================

-- Registros iniciales para la tabla Estudiantes
INSERT INTO Estudiantes (Id_Estudiante, Nombre, Apellido, Direccion, Telefono, Fecha_Nacimiento, Correo, Programa_Academico, Semestre, Estado, Nacionalidad, Genero) VALUES
(1, 'Juan', 'Pérez', 'Calle 123', '123456789', '2000-01-01', 'juan.perez@gmail.com', 'Ingeniería', 1, 'Activo', 'Colombiana', 'Masculino'),
(2, 'María', 'López', 'Avenida 45', '987654321', '1999-05-15', 'maria.lopez@gmail.com', 'Medicina', 2, 'Activo', 'Mexicana', 'Femenino'),
(3, 'Luis', 'Ramírez', 'Calle 77', '321654987', '2001-03-12', 'luis.ramirez@gmail.com', 'Derecho', 2, 'Activo', 'Peruana', 'Masculino'),
(4, 'Ana', 'Fernández', 'Calle Las Rosas', '789654123', '1998-09-23', 'ana.fernandez@gmail.com', 'Ingeniería', 2, 'Inactivo', 'Ecuatoriana', 'Femenino'),
(5, 'Carlos', 'Martínez', 'Barrio Central', '456789321', '2002-07-19', 'carlos.martinez@gmail.com', 'Medicina', 1, 'Activo', 'Chilena', 'Masculino'),
(6, 'Sofía', 'Gómez', 'Av. Amazonas', '987123456', '2000-11-04', 'sofia.gomez@gmail.com', 'Arquitectura', 3, 'Activo', 'Ecuatoriana', 'Femenino'),
(7, 'Mateo', 'Torres', 'Calle Real', '654789123', '1999-12-30', 'mateo.torres@gmail.com', 'Ingeniería', 4, 'Activo', 'Colombiana', 'Masculino'),
(8, 'Lucía', 'Vargas', 'Ciudadela Universitaria', '321987456', '2001-06-18', 'lucia.vargas@gmail.com', 'Derecho', 1, 'Activo', 'Argentina', 'Femenino'),
(9, 'Diego', 'Castro', 'Calle 10 de Agosto', '741852963', '1997-04-25', 'diego.castro@gmail.com', 'Medicina', 5, 'Inactivo', 'Peruano', 'Masculino'),
(10, 'Valentina', 'Rojas', 'Av. 6 de Diciembre', '852963741', '2002-02-14', 'valentina.rojas@gmail.com', 'Arquitectura', 2, 'Activo', 'Ecuatoriana', 'Femenino'),
(11, 'Gabriel', 'Morales', 'Calle Bolívar', '963852741', '2000-08-09', 'gabriel.morales@gmail.com', 'Ingeniería', 3, 'Activo', 'Venezolana', 'Masculino'),
(12, 'Camila', 'Ortiz', 'Pasaje Sucre', '159753486', '2001-10-31', 'camila.ortiz@gmail.com', 'Derecho', 1, 'Activo', 'Ecuatoriana', 'Femenino'),
(13, 'Javier', 'Silva', 'Calle Guayaquil', '753159846', '1999-01-20', 'javier.silva@gmail.com', 'Medicina', 4, 'Activo', 'Colombiana', 'Masculino'),
(14, 'Daniela', 'Ríos', 'Av. Shyris', '357951486', '2002-05-05', 'daniela.rios@gmail.com', 'Arquitectura', 2, 'Inactivo', 'Chilena', 'Femenino'),
(15, 'Alex', 'Mendoza', 'Calle Cuenca', '951357486', '2000-07-22', 'alex.mendoza@gmail.com', 'Ingeniería', 3, 'Activo', 'Ecuatoriana', 'Masculino');

-- Registros iniciales para la tabla Matriculas
INSERT INTO Matriculas (ID_Matricula, Id_Estudiante, Año, Semestre, Fecha_Matricula, Costo, Modalidad, Estado, Fecha_Pago, Nota_Promedio, Tipo_Matricula, Creditos) VALUES
(1, 1, 2024, '1', '2024-02-01', 1200.00, 'Presencial', 'Activo', '2024-02-05', 10.00, 'Nueva', 20),
(2, 2, 2024, '2', '2024-07-01', 1500.00, 'Virtual', 'Activo', '2024-07-05', 4.30, 'Reingreso', 18),
(3, 3, 2024, '2', '2024-01-15', 1300.00, 'Presencial', 'Activo', '2024-01-20', 10.00, 'Nueva', 21),
(4, 4, 2023, '2', '2023-08-10', 1100.00, 'Presencial', 'Inactivo', '2023-08-15', 3.50, 'Reingreso', 19),
(5, 5, 2024, '1', '2024-02-12', 1250.00, 'Virtual', 'Activo', '2024-02-18', 4.20, 'Nueva', 20),
(6, 6, 2024, '1', '2024-02-03', 1400.00, 'Presencial', 'Activo', '2024-02-10', 9.50, 'Nueva', 22),
(7, 7, 2024, '2', '2024-07-02', 1350.00, 'Presencial', 'Activo', '2024-07-08', 8.10, 'Reingreso', 20),
(8, 8, 2024, '1', '2024-02-05', 1200.00, 'Virtual', 'Activo', '2024-02-12', 7.90, 'Nueva', 18),
(9, 9, 2023, '1', '2023-03-01', 1150.00, 'Presencial', 'Inactivo', '2023-03-05', 6.00, 'Reingreso', 16),
(10, 10, 2024, '2', '2024-07-05', 1450.00, 'Presencial', 'Activo', '2024-07-10', 9.20, 'Nueva', 22),
(11, 11, 2024, '1', '2024-02-08', 1250.00, 'Virtual', 'Activo', '2024-02-14', 8.50, 'Nueva', 20),
(12, 12, 2024, '2', '2024-07-10', 1300.00, 'Presencial', 'Activo', '2024-07-15', 9.00, 'Reingreso', 21),
(13, 13, 2024, '1', '2024-02-04', 1550.00, 'Presencial', 'Activo', '2024-02-09', 7.80, 'Nueva', 24),
(14, 14, 2023, '2', '2023-08-15', 1100.00, 'Virtual', 'Inactivo', '2023-08-20', 5.50, 'Reingreso', 17),
(15, 15, 2024, '1', '2024-02-06', 1200.00, 'Presencial', 'Activo', '2024-02-11', 8.80, 'Nueva', 20);

-- =========================================================================
-- 4. MODIFICACIÓN DE REGISTROS (UPDATE)
-- =========================================================================

-- Actualizaciones en Estudiantes
UPDATE Estudiantes SET Direccion = 'Av.Alamos S23-25', Telefono = '987555489', Correo = 'juan.perez_525@gmail.com', Nacionalidad = 'Ecuatoriana' WHERE Id_Estudiante = 1;
UPDATE Estudiantes SET Direccion = 'Av. Diego de Almagro' WHERE Id_Estudiante = 2;
UPDATE Estudiantes SET Direccion = 'Juan León Mera Nro. 19-36 y Av. Patria', Programa_Academico = 'Medicina' WHERE Id_Estudiante = 3;
UPDATE Estudiantes SET Direccion = 'Av. Mariana de Jesús E6-136 y Av. Amazonas' WHERE Id_Estudiante = 4;
UPDATE Estudiantes SET Direccion = 'Av. Teniente Hugo Ortiz' WHERE Id_Estudiante = 5;
UPDATE Estudiantes SET Direccion = 'Av. Eloy Alfaro N34-222' WHERE Id_Estudiante = 6;
UPDATE Estudiantes SET Direccion = 'Calle de las Retamas E9-41' WHERE Id_Estudiante = 7;
UPDATE Estudiantes SET Direccion = 'Av. de los Shyris N35-72' WHERE Id_Estudiante = 8;
UPDATE Estudiantes SET Direccion = 'Calle Whymper N32-123' WHERE Id_Estudiante = 9;
UPDATE Estudiantes SET Direccion = 'Av. República de El Salvador' WHERE Id_Estudiante = 10;
UPDATE Estudiantes SET Direccion = 'Calle Luis Cordero 12-44' WHERE Id_Estudiante = 11;
UPDATE Estudiantes SET Direccion = 'Av. 12 de Octubre N24-593' WHERE Id_Estudiante = 12;
UPDATE Estudiantes SET Direccion = 'Calle Toledo N23-35' WHERE Id_Estudiante = 13;
UPDATE Estudiantes SET Direccion = 'Av. Coruña N26-45' WHERE Id_Estudiante = 14;
UPDATE Estudiantes SET Direccion = 'Calle La Coruña y San Ignacio' WHERE Id_Estudiante = 15;

-- Actualizaciones en Matriculas
UPDATE Matriculas SET Año = 2023, Costo = 1000.00 WHERE ID_Matricula = 1;
UPDATE Matriculas SET Año = 2023, Costo = 1800.00 WHERE ID_Matricula = 2;
UPDATE Matriculas SET Tipo_Matricula = 'Reingreso' WHERE ID_Matricula = 3;
UPDATE Matriculas SET Costo = 3000.00, Estado = 'Activo', Creditos = 25 WHERE ID_Matricula = 4;
UPDATE Matriculas SET Costo = 1250.00 WHERE ID_Matricula = 5;
UPDATE Matriculas SET Costo = 1450.00 WHERE ID_Matricula = 6;
UPDATE Matriculas SET Costo = 1400.00 WHERE ID_Matricula = 7;
UPDATE Matriculas SET Costo = 1250.00 WHERE ID_Matricula = 8;
UPDATE Matriculas SET Costo = 1200.00 WHERE ID_Matricula = 9;
UPDATE Matriculas SET Costo = 1500.00 WHERE ID_Matricula = 10;
UPDATE Matriculas SET Costo = 1300.00 WHERE ID_Matricula = 11;
UPDATE Matriculas SET Costo = 1350.00 WHERE ID_Matricula = 12;
UPDATE Matriculas SET Costo = 1600.00 WHERE ID_Matricula = 13;
UPDATE Matriculas SET Costo = 1150.00 WHERE ID_Matricula = 14;
UPDATE Matriculas SET Costo = 1250.00 WHERE ID_Matricula = 15;

-- =========================================================================
-- 5. CONSULTAS DE VERIFICACIÓN FINAL
-- =========================================================================
SELECT * FROM Estudiantes;
SELECT * FROM Matriculas;