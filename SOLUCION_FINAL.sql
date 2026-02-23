-- 1. LIMPIEZA TOTAL
USE master;
GO
IF EXISTS (SELECT name FROM sys.databases WHERE name = 'RetoSQL')
BEGIN
    ALTER DATABASE RetoSQL SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE RetoSQL;
END
GO

-- 2. CREAR BASE DE DATOS Y TABLAS
CREATE DATABASE RetoSQL;
GO
USE RetoSQL;
GO

CREATE TABLE Productos (
    ProductoID INT PRIMARY KEY IDENTITY(1,1),
    NombreProducto VARCHAR(100) NOT NULL,
    PrecioUnitario DECIMAL(10, 2) NOT NULL
);

CREATE TABLE Ventas (
    VentaID INT PRIMARY KEY IDENTITY(1,1),
    ProductoID INT NOT NULL,
    Cantidad INT NOT NULL
);
GO

-- 3. METER DATOS PARA QUE EL RENDIMIENTO NO DE CERO
INSERT INTO Productos (NombreProducto, PrecioUnitario)
VALUES ('Laptop Gamer X', 3500000), ('Monitor 24', 800000), ('Teclado Mecánico', 300000);

-- Insertamos 5,000 filas de prueba automáticamente
INSERT INTO Ventas (ProductoID, Cantidad)
SELECT TOP 5000 
    (ABS(CHECKSUM(NEWID())) % 3) + 1, 
    (ABS(CHECKSUM(NEWID())) % 10) + 1
FROM sys.all_objects a CROSS JOIN sys.all_objects b;
GO

-- 4. PRUEBA DE RENDIMIENTO REAL
SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

PRINT '>>> EJECUTANDO CROSS JOIN (ERROR DE RENDIMIENTO)...';
SELECT TOP 1000 V.VentaID, P.NombreProducto
FROM Ventas V
CROSS JOIN Productos P; 
GO

PRINT '>>> EJECUTANDO INNER JOIN (SOLUCIÓN OPTIMIZADA)...';
SELECT TOP 1000 V.VentaID, P.NombreProducto
FROM Ventas V
INNER JOIN Productos P ON V.ProductoID = P.ProductoID;
GO