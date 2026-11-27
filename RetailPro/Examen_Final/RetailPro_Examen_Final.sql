-- RetailPro | Examen Final de Data Analytics
-- Dylan Mermelstein
-- Ejecutar la carga una sola vez en una base nueva. Si las tablas ya existen,
-- ejecutar únicamente las consultas de control y el ejercicio 1.
USE master;
GO
IF DB_ID('RetailPro_Examen_Final') IS NULL
    EXEC('CREATE DATABASE RetailPro_Examen_Final');
GO
USE RetailPro_Examen_Final;
GO
SET XACT_ABORT ON;
BEGIN TRY
BEGIN TRANSACTION;
CREATE TABLE dbo.categorias (
 id_categoria INT PRIMARY KEY,
 nombre_categoria VARCHAR(100) NOT NULL UNIQUE,
 descripcion VARCHAR(200)
);
CREATE TABLE dbo.clientes (
 id_cliente INT PRIMARY KEY,
 nombre_cliente VARCHAR(100) NOT NULL,
 email VARCHAR(150), ciudad VARCHAR(100), pais VARCHAR(100),
 segmento VARCHAR(50), fecha_registro DATE
);
CREATE TABLE dbo.productos (
 id_producto INT PRIMARY KEY,
 nombre_producto VARCHAR(150) NOT NULL,
 categoria VARCHAR(100) NOT NULL REFERENCES dbo.categorias(nombre_categoria),
 subcategoria VARCHAR(100), precio DECIMAL(12,2) NULL,
 costo DECIMAL(12,2), stock INT, activo BIT, estado_precio VARCHAR(100)
);
CREATE TABLE dbo.ventas (
 id_venta INT PRIMARY KEY, fecha_venta DATE NOT NULL,
 id_cliente INT NOT NULL REFERENCES dbo.clientes(id_cliente),
 id_producto INT NOT NULL REFERENCES dbo.productos(id_producto),
 cantidad INT NOT NULL CHECK (cantidad > 0),
 precio_unitario DECIMAL(12,2) NOT NULL,
 descuento DECIMAL(8,4) NOT NULL CHECK (descuento BETWEEN 0 AND 1),
 total_venta DECIMAL(14,2) NOT NULL,
 canal VARCHAR(50), nombre_producto VARCHAR(150), categoria VARCHAR(100)
);

-- Carga desde la hoja categorias del Excel recuperado
INSERT INTO dbo.categorias (id_categoria, nombre_categoria, descripcion)
VALUES
(1, N'Computación', N'Laptops, PCs y monitores'),
(2, N'Accesorios', N'Periféricos y complementos'),
(3, N'Audio', N'Auriculares y parlantes'),
(4, N'Almacenamiento', N'Discos y memorias');

-- Carga desde la hoja clientes del Excel recuperado
INSERT INTO dbo.clientes (id_cliente, nombre_cliente, email, ciudad, pais, segmento, fecha_registro)
VALUES
(1, N'María López', N'maria@mail.com', N'Buenos Aires', N'Argentina', N'Retail', '20220315'),
(2, N'Carlos Ruiz', N'carlos@mail.com', N'Córdoba', N'Argentina', N'Corporativo', '20220520'),
(3, N'Ana Gómez', N'ana@mail.com', N'Santiago', N'Chile', N'Retail', '20220710'),
(4, N'Pedro Sanz', N'pedro@mail.com', N'Montevideo', N'Uruguay', N'Corporativo', '20230108'),
(5, N'Laura Torres', N'laura@mail.com', N'Rosario', N'Argentina', N'Retail', '20230214'),
(6, N'Diego Mora', N'diego@mail.com', N'Lima', N'Perú', N'Mayorista', '20230422'),
(7, N'Sofía Reyes', N'sofia@mail.com', N'Bogotá', N'Colombia', N'Retail', '20230630'),
(8, N'Martín Cruz', N'martin@mail.com', N'Mendoza', N'Argentina', N'Corporativo', '20230805'),
(9, N'Valentina Paz', N'No informado', N'Asunción', N'Paraguay', N'Retail', '20230918'),
(10, N'Lucía Vargas', N'lucia@mail.com', N'Buenos Aires', N'Argentina', N'Mayorista', '20231125'),
(11, N'Roberto Díaz', N'roberto@mail.com', N'Sin dato', N'Argentina', N'Retail', '20240110');

-- Carga desde la hoja productos del Excel recuperado
INSERT INTO dbo.productos (id_producto, nombre_producto, categoria, subcategoria, precio, costo, stock, activo, estado_precio)
VALUES
(101, N'Laptop Pro 15', N'Computación', N'Laptops', 1200, 850, 15, 1, N'Precio informado'),
(102, N'Mouse Inalámbrico', N'Accesorios', N'Periféricos', 28, 12, 80, 1, N'Precio informado'),
(103, N'Monitor 4K 27"', N'Computación', N'Monitores', 450, 300, 12, 1, N'Precio informado'),
(104, N'Teclado Mecánico', N'Accesorios', N'Periféricos', 95, 48, 40, 1, N'Precio informado'),
(105, N'Laptop Basic 14', N'Computación', N'Laptops', 650, 420, 20, 1, N'Precio informado'),
(106, N'Auriculares BT Pro', N'Audio', N'Auriculares', 120, 62, 35, 1, N'Precio informado'),
(107, N'Hub USB-C 7p', N'Accesorios', N'Periféricos', 45, 20, 60, 1, N'Precio informado'),
(108, N'Webcam HD 1080p', N'Accesorios', N'Periféricos', 85, 42, 25, 1, N'Precio informado'),
(109, N'SSD Externo 1TB', N'Almacenamiento', N'Discos', NULL, 75, 18, 1, N'Pendiente de validar'),
(110, N'Parlante Bluetooth', N'Audio', N'Parlantes', 60, 28, 45, 1, N'Precio informado'),
(111, N'Laptop Gaming Pro', N'Computación', N'Laptops', 1800, 1350, 8, 1, N'Precio informado'),
(112, N'Pad Mouse XL', N'Accesorios', N'Periféricos', 22, 8, 0, 0, N'Precio informado');

-- Carga desde la hoja ventas del Excel recuperado
INSERT INTO dbo.ventas (id_venta, fecha_venta, id_cliente, id_producto, cantidad, precio_unitario, descuento, total_venta, canal, nombre_producto, categoria)
VALUES
(1001, '20230110', 1, 101, 2, 1200, 0, 2400, N'Online', N'Laptop Pro 15', N'Computación'),
(1012, '20230425', 2, 101, 1, 1200, 0, 1200, N'Presencial', N'Laptop Pro 15', N'Computación'),
(1002, '20230115', 2, 102, 5, 28, 0, 140, N'Presencial', N'Mouse Inalámbrico', N'Accesorios'),
(1013, '20230506', 3, 102, 8, 28, 0, 224, N'Online', N'Mouse Inalámbrico', N'Accesorios'),
(1003, '20230122', 3, 103, 1, 450, 0.05, 427.5, N'Online', N'Monitor 4K 27"', N'Computación'),
(1004, '20230205', 4, 104, 3, 95, 0, 285, N'Presencial', N'Teclado Mecánico', N'Accesorios'),
(1005, '20230214', 5, 105, 2, 650, 0, 1300, N'Online', N'Laptop Basic 14', N'Computación'),
(1006, '20230228', 1, 106, 4, 120, 0.1, 432, N'Online', N'Auriculares BT Pro', N'Audio'),
(1007, '20230308', 6, 107, 6, 45, 0, 270, N'Presencial', N'Hub USB-C 7p', N'Accesorios'),
(1008, '20230315', 7, 108, 2, 85, 0, 170, N'Online', N'Webcam HD 1080p', N'Accesorios'),
(1009, '20230322', 8, 109, 3, 130, 0.05, 370.5, N'Presencial', N'SSD Externo 1TB', N'Almacenamiento'),
(1010, '20230403', 9, 110, 5, 60, 0, 300, N'Online', N'Parlante Bluetooth', N'Audio'),
(1011, '20230418', 10, 111, 1, 1800, 0, 1800, N'Online', N'Laptop Gaming Pro', N'Computación'),
(1014, '20230520', 4, 103, 2, 450, 0.1, 810, N'Presencial', N'Monitor 4K 27"', N'Computación'),
(1015, '20230530', 5, 104, 4, 95, 0, 380, N'Online', N'Teclado Mecánico', N'Accesorios'),
(1016, '20230608', 6, 105, 2, 650, 0, 1300, N'Presencial', N'Laptop Basic 14', N'Computación'),
(1017, '20230615', 7, 106, 3, 120, 0.05, 342, N'Online', N'Auriculares BT Pro', N'Audio'),
(1018, '20230628', 8, 109, 2, 130, 0, 260, N'Online', N'SSD Externo 1TB', N'Almacenamiento'),
(1019, '20230705', 9, 110, 6, 60, 0, 360, N'Presencial', N'Parlante Bluetooth', N'Audio'),
(1020, '20230719', 10, 108, 3, 85, 0, 255, N'Online', N'Webcam HD 1080p', N'Accesorios'),
(1021, '20230802', 1, 111, 2, 1800, 0.1, 3240, N'Online', N'Laptop Gaming Pro', N'Computación'),
(1022, '20230814', 2, 102, 10, 28, 0, 280, N'Presencial', N'Mouse Inalámbrico', N'Accesorios'),
(1023, '20230825', 3, 105, 1, 650, 0, 650, N'Online', N'Laptop Basic 14', N'Computación'),
(1024, '20230910', 4, 106, 5, 120, 0.05, 570, N'Presencial', N'Auriculares BT Pro', N'Audio'),
(1025, '20230922', 5, 103, 3, 450, 0, 1350, N'Online', N'Monitor 4K 27"', N'Computación'),
(1026, '20231004', 6, 101, 1, 1200, 0, 1200, N'Presencial', N'Laptop Pro 15', N'Computación'),
(1027, '20231018', 7, 107, 8, 45, 0, 360, N'Online', N'Hub USB-C 7p', N'Accesorios'),
(1028, '20231106', 8, 104, 6, 95, 0.1, 513, N'Presencial', N'Teclado Mecánico', N'Accesorios'),
(1029, '20231120', 9, 109, 4, 130, 0, 520, N'Online', N'SSD Externo 1TB', N'Almacenamiento'),
(1030, '20231205', 10, 111, 3, 1800, 0, 5400, N'Online', N'Laptop Gaming Pro', N'Computación'),
(1031, '20231215', 1, 110, 7, 60, 0, 420, N'Presencial', N'Parlante Bluetooth', N'Audio'),
(1032, '20231228', 2, 105, 2, 650, 0.05, 1235, N'Online', N'Laptop Basic 14', N'Computación'),
(1033, '20240108', 3, 101, 2, 1200, 0, 2400, N'Online', N'Laptop Pro 15', N'Computación'),
(1034, '20240115', 4, 102, 6, 28, 0, 168, N'Presencial', N'Mouse Inalámbrico', N'Accesorios'),
(1035, '20240125', 5, 103, 1, 450, 0, 450, N'Online', N'Monitor 4K 27"', N'Computación'),
(1036, '20240203', 6, 104, 4, 95, 0.1, 342, N'Presencial', N'Teclado Mecánico', N'Accesorios'),
(1037, '20240214', 7, 106, 3, 120, 0, 360, N'Online', N'Auriculares BT Pro', N'Audio'),
(1038, '20240222', 8, 109, 2, 130, 0.05, 247, N'Online', N'SSD Externo 1TB', N'Almacenamiento'),
(1039, '20240305', 9, 111, 1, 1800, 0, 1800, N'Presencial', N'Laptop Gaming Pro', N'Computación'),
(1040, '20240318', 10, 105, 3, 650, 0, 1950, N'Online', N'Laptop Basic 14', N'Computación'),
(1041, '20240328', 1, 107, 10, 45, 0, 450, N'Presencial', N'Hub USB-C 7p', N'Accesorios'),
(1042, '20240406', 2, 108, 4, 85, 0, 340, N'Online', N'Webcam HD 1080p', N'Accesorios'),
(1043, '20240420', 3, 110, 8, 60, 0.05, 456, N'Presencial', N'Parlante Bluetooth', N'Audio'),
(1044, '20240504', 4, 101, 2, 1200, 0, 2400, N'Online', N'Laptop Pro 15', N'Computación'),
(1045, '20240518', 5, 103, 3, 450, 0, 1350, N'Presencial', N'Monitor 4K 27"', N'Computación'),
(1046, '20240602', 6, 106, 5, 120, 0.1, 540, N'Online', N'Auriculares BT Pro', N'Audio'),
(1047, '20240615', 7, 109, 3, 130, 0, 390, N'Presencial', N'SSD Externo 1TB', N'Almacenamiento'),
(1048, '20240628', 8, 111, 2, 1800, 0, 3600, N'Online', N'Laptop Gaming Pro', N'Computación'),
(1049, '20240710', 9, 102, 12, 28, 0, 336, N'Presencial', N'Mouse Inalámbrico', N'Accesorios'),
(1050, '20240722', 10, 105, 2, 650, 0.05, 1235, N'Online', N'Laptop Basic 14', N'Computación');

COMMIT TRANSACTION;
END TRY
BEGIN CATCH
 IF @@TRANCOUNT > 0 ROLLBACK TRANSACTION;
 THROW;
END CATCH;
GO
-- Control de carga
SELECT 'categorias' AS tabla, COUNT(*) AS registros FROM dbo.categorias
UNION ALL SELECT 'clientes', COUNT(*) FROM dbo.clientes
UNION ALL SELECT 'productos', COUNT(*) FROM dbo.productos
UNION ALL SELECT 'ventas', COUNT(*) FROM dbo.ventas;

SELECT COUNT(*) AS registros, MIN(fecha_venta) AS primera_venta,
 MAX(fecha_venta) AS ultima_venta, SUM(total_venta) AS total_ventas
FROM dbo.ventas;

GO
-- Validación de campos obligatorios de ventas
SELECT * FROM dbo.ventas
WHERE id_venta IS NULL OR fecha_venta IS NULL OR id_cliente IS NULL
   OR id_producto IS NULL OR cantidad IS NULL OR precio_unitario IS NULL
   OR descuento IS NULL OR total_venta IS NULL;

-- Validación de identificadores duplicados
SELECT id_venta, COUNT(*) AS repeticiones
FROM dbo.ventas GROUP BY id_venta HAVING COUNT(*) > 1;

-- Validación de integridad referencial
SELECT v.* FROM dbo.ventas v
LEFT JOIN dbo.clientes c ON v.id_cliente = c.id_cliente
LEFT JOIN dbo.productos p ON v.id_producto = p.id_producto
WHERE c.id_cliente IS NULL OR p.id_producto IS NULL;

-- Validación de importes y descuentos
SELECT * FROM dbo.ventas
WHERE cantidad <= 0 OR descuento NOT BETWEEN 0 AND 1
   OR total_venta <> ROUND(cantidad * precio_unitario * (1 - descuento), 2);
GO
-- Ejercicio 1: ventas de los últimos 30 días del dataset (inclusive)
-- Se utiliza la fecha máxima del dataset, no la fecha actual del servidor.
SELECT c.nombre_cliente, v.fecha_venta AS fecha_compra, v.total_venta
FROM dbo.ventas v
INNER JOIN dbo.clientes c ON v.id_cliente = c.id_cliente
WHERE v.fecha_venta BETWEEN
    DATEADD(DAY, -29, (SELECT MAX(fecha_venta) FROM dbo.ventas))
    AND (SELECT MAX(fecha_venta) FROM dbo.ventas)
ORDER BY v.fecha_venta DESC;
GO
