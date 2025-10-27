PRINT 'Creando base de datos VentasRetailDB...';
GO

CREATE DATABASE VentasRetailDB;
GO
USE VentasRetailDB;
GO

PRINT 'Creando tabla VentasRetail...';
GO

CREATE TABLE VentasRetail (
    ID_Venta INT PRIMARY KEY,
    Fecha DATE,
    Vendedor VARCHAR(50),
    Región VARCHAR(50),
    Producto VARCHAR(100),
    Categoría VARCHAR(50),
    Cantidad INT,
    PrecioUnitario DECIMAL(10,2),
    TotalVenta DECIMAL(10,2)
);
GO

PRINT 'Insertando datos manualmente...';
GO

INSERT INTO VentasRetail (ID_Venta, Fecha, Vendedor, Región, Producto, Categoría, Cantidad, PrecioUnitario, TotalVenta) VALUES
(1, '2024-01-05', 'Ana Pérez', 'Norte', 'Laptop A', 'Tecnología', 2, 3200, 6400),
(2, '2024-01-07', 'Luis Rojas', 'Sur', 'Impresora X', 'Oficina', 3, 850, 2550),
(3, '2024-02-01', 'Ana Pérez', 'Norte', 'Mouse Óptico', 'Tecnología', 10, 50, 500),
(4, '2024-02-03', 'Carla Díaz', 'Este', 'Escritorio M', 'Muebles', 1, 1200, 1200),
(5, '2024-02-10', 'Luis Rojas', 'Sur', 'Silla Pro', 'Muebles', 4, 600, 2400),
(6, '2024-03-15', 'Ana Pérez', 'Norte', 'Laptop A', 'Tecnología', 1, 3200, 3200),
(7, '2024-03-20', 'Carla Díaz', 'Este', 'Monitor HD', 'Tecnología', 5, 700, 3500),
(8, '2024-04-02', 'Luis Rojas', 'Sur', 'Impresora X', 'Oficina', 2, 850, 1700),
(9, '2024-04-12', 'Ana Pérez', 'Norte', 'Teclado Slim', 'Tecnología', 7, 120, 840),
(10, '2024-04-30', 'Carla Díaz', 'Este', 'Escritorio M', 'Muebles', 2, 1200, 2400);
GO

PRINT '✅ Datos insertados correctamente.';
GO


-- ======================================================
-- Paso 4: Consultas de análisis
-- ======================================================

PRINT '1️⃣ Total de ventas por categoría';
GO
SELECT Categoría, SUM(TotalVenta) AS Total_Categoria
FROM VentasRetail
GROUP BY Categoría
ORDER BY Total_Categoria DESC;
GO

PRINT '2️⃣ Total de ventas por región';
GO
SELECT Región, SUM(TotalVenta) AS Total_Regional
FROM VentasRetail
GROUP BY Región;
GO

PRINT '3️⃣ Productos más vendidos (por cantidad)';
GO
SELECT Producto, SUM(Cantidad) AS Total_Unidades
FROM VentasRetail
GROUP BY Producto
ORDER BY Total_Unidades DESC;
GO

PRINT '4️⃣ Ventas mensuales';
GO
SELECT FORMAT(Fecha, 'yyyy-MM') AS Mes, SUM(TotalVenta) AS Total_Mensual
FROM VentasRetail
GROUP BY FORMAT(Fecha, 'yyyy-MM')
ORDER BY Mes;
GO

PRINT '✅ Consultas ejecutadas correctamente.';
GO
