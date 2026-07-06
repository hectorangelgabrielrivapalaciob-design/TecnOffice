-- Creación de la base de datos y tablas estructuradas de IMG_20260706_105121538.jpg
CREATE DATABASE IF NOT EXISTS empresa;
USE empresa;

CREATE TABLE Departamento (
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,
    nombre_departamento VARCHAR(100) NOT NULL,
    jefe_area VARCHAR(100)
);

CREATE TABLE Puesto (
    id_puesto INT AUTO_INCREMENT PRIMARY KEY,
    titulo_puesto VARCHAR(100) NOT NULL,
    salario DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Empleado (
    id_empleado INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(50) NOT NULL,
    apellido_Materno VARCHAR(50) NOT NULL,
    fecha_ingreso DATE NOT NULL,
    id_departamento INT,
    id_puesto INT,
    
    CONSTRAINT fk_empleado_departamento FOREIGN KEY (id_departamento) REFERENCES Departamento(id_departamento) ON DELETE SET NULL ON UPDATE CASCADE,
    CONSTRAINT fk_empleado_puesto FOREIGN KEY (id_puesto) REFERENCES Puesto(id_puesto) ON DELETE SET NULL ON UPDATE CASCADE
);

-- ========================================================
-- 1. INSERCIÓN DE DATOS BASE (DEPARTAMENTOS Y PUESTOS)
-- ========================================================
INSERT INTO Departamento (nombre_departamento, jefe_area) VALUES
('Recursos Humanos', 'Ana Martínez'),
('Sistemas y TI', 'Carlos Mendoza'),
('Contabilidad', 'Sofía Rodríguez'),
('Ventas', 'Miguel Ángel');

INSERT INTO Puesto (titulo_puesto, salario) VALUES
('Gerente', 45000.00),
('Desarrollador', 28000.00),
('Auxiliar', 15000.00),
('Analista', 18000.00),
('Ejecutivo', 20000.00);

-- ========================================================
-- 2. PROCEDIMIENTO PARA GENERAR +200 REGISTROS AUTOMÁTICOS
-- ========================================================
DELIMITER $$

CREATE PROCEDURE GenerarEmpleados()
BEGIN
    DECLARE i INT DEFAULT 1;
    DECLARE rand_nom VARCHAR(50);
    DECLARE rand_ape VARCHAR(50);
    DECLARE rand_fecha DATE;
    DECLARE rand_dept INT;
    DECLARE rand_puesto INT;

    -- Bucle para insertar 205 registros
    WHILE i <= 205 DO
        -- Seleccionar un nombre aleatorio de la lista
        SET rand_nom = ELT(FLOOR(1 + RAND() * 10), 'Juan', 'Maria', 'Pedro', 'Laura', 'Luis', 'Ana', 'Carlos', 'Sofia', 'Diego', 'Elena');
        
        -- Seleccionar un apellido aleatorio de la lista
        SET rand_ape = ELT(FLOOR(1 + RAND() * 10), 'Perez', 'Lopez', 'Gomez', 'Vazquez', 'Rodriguez', 'Martinez', 'Hernandez', 'Sanchez', 'Diaz', 'Alvarez');
        
        -- Generar una fecha aleatoria entre los años 2020 y 2026
        SET rand_fecha = DATE_ADD('2020-01-01', INTERVAL FLOOR(RAND() * 2300) DAY);
        
        -- Asignar ID de departamento aleatorio (del 1 al 4)
        SET rand_dept = FLOOR(1 + RAND() * 4);
        
        -- Asignar ID de puesto aleatorio (del 1 al 5)
        SET rand_puesto = FLOOR(1 + RAND() * 5);

        -- Insertar el registro en la tabla Empleado
        INSERT INTO Empleado (Nombre, apellido_Materno, fecha_ingreso, id_departamento, id_puesto)
        VALUES (rand_nom, rand_ape, rand_fecha, rand_dept, rand_puesto);

        SET i = i + 1;
    END WHILE;
END$$

DELIMITER ;

-- ========================================================
-- 3. EJECUCIÓN Y VERIFICACIÓN
-- ========================================================
-- Llamamos al procedimiento para que inserte los datos
CALL GenerarEmpleados();

-- Borramos el procedimiento después de usarlo para mantener limpia la BD
DROP PROCEDURE GenerarEmpleados;

-- Verificamos cuántos registros se guardaron
SELECT COUNT(*) AS total_empleados FROM Empleado;

-- Mostrar una muestra de los datos insertados
SELECT * FROM Empleado LIMIT 10;