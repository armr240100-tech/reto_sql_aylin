/* RETO PARTE B: AUDITORÍA DE PERFORMANCE
   Objetivo: Comparar el impacto de un CROSS JOIN frente a un INNER JOIN.
*/

-- Activar métricas de lectura de disco y tiempo de CPU
SET STATISTICS IO ON;
SET STATISTICS TIME ON;
GO

-- 1. EL ERROR DEL JUNIOR: CROSS JOIN
-- Este genera una combinación masiva que satura el procesador.
PRINT '>>> Ejecutando CROSS JOIN (Simulación de falla)...';
SELECT TOP 1000 V.VentaID, P.NombreProducto
FROM Ventas V
CROSS JOIN Productos P; 
GO

-- 2. LA SOLUCIÓN OPTIMIZADA: INNER JOIN
-- Utiliza las relaciones (Foreign Keys) para buscar solo lo necesario.
PRINT '>>> Ejecutando INNER JOIN (Solución Lead Engineer)...';
SELECT TOP 1000 V.VentaID, P.NombreProducto
FROM Ventas V
INNER JOIN Productos P ON V.ProductoID = P.ProductoID;
GO

-- Desactivar métricas al finalizar
SET STATISTICS IO OFF;
SET STATISTICS TIME OFF;
GO