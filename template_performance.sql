SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

-- REPLICANDO EL ERROR (CROSS JOIN)
-- Esto genera el bucle que consume 100% de CPU
SELECT TOP 1000 V.VentaID, P.NombreProducto
FROM Ventas V
CROSS JOIN Productos P; 
GO

-- PROPONIENDO LA SOLUCIÓN (INNER JOIN)
-- Uso eficiente de memoria y tiempo
SELECT TOP 1000 V.VentaID, P.NombreProducto
FROM Ventas V
INNER JOIN Productos P ON V.ProductoID = P.ProductoID;
GO

