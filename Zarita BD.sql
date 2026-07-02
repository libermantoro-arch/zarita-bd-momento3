-- ============================================================
--  ZARITA ORO LAMINADO 18K
--  Script SQL Final - Momento 3
--  Motor: SQL Server
--  Autor: Liberman
-- ============================================================

USE master;
GO

IF DB_ID('ZaritaDB') IS NOT NULL
BEGIN
    ALTER DATABASE ZaritaDB SET SINGLE_USER WITH ROLLBACK IMMEDIATE;
    DROP DATABASE ZaritaDB;
END
GO

CREATE DATABASE ZaritaDB;
GO

USE ZaritaDB;
GO

-- ============================================================
--  DDL - CREACION DE TABLAS
-- ============================================================

CREATE TABLE Clientes (
    ClienteID     INT           IDENTITY(1,1) PRIMARY KEY,
    Nombre        VARCHAR(100)  NOT NULL,
    Apellido      VARCHAR(100)  NOT NULL,
    Telefono      VARCHAR(20)   NULL,
    Email         VARCHAR(120)  NULL,
    Ciudad        VARCHAR(80)   NOT NULL DEFAULT 'Medellin',
    FechaRegistro DATE          NOT NULL DEFAULT GETDATE()
);
GO

CREATE TABLE Categorias (
    CategoriaID   INT          IDENTITY(1,1) PRIMARY KEY,
    NombreCateg   VARCHAR(80)  NOT NULL,
    Descripcion   VARCHAR(200) NULL
);
GO

CREATE TABLE Productos (
    ProductoID     INT             IDENTITY(1,1) PRIMARY KEY,
    Nombre         VARCHAR(150)    NOT NULL,
    CategoriaID    INT             NOT NULL REFERENCES Categorias(CategoriaID),
    PrecioUnitario DECIMAL(10,2)   NOT NULL,
    StockActual    INT             NOT NULL DEFAULT 0,
    Material       VARCHAR(80)     NOT NULL DEFAULT 'Oro Laminado 18K',
    Activo         BIT             NOT NULL DEFAULT 1
);
GO

CREATE TABLE Pedidos (
    PedidoID    INT         IDENTITY(1,1) PRIMARY KEY,
    ClienteID   INT         NOT NULL REFERENCES Clientes(ClienteID),
    FechaPedido DATE        NOT NULL DEFAULT GETDATE(),
    Estado      VARCHAR(30) NOT NULL DEFAULT 'Pendiente',
    CanalVenta  VARCHAR(40) NOT NULL DEFAULT 'Instagram'
);
GO

CREATE TABLE DetallePedidos (
    DetalleID   INT            IDENTITY(1,1) PRIMARY KEY,
    PedidoID    INT            NOT NULL REFERENCES Pedidos(PedidoID),
    ProductoID  INT            NOT NULL REFERENCES Productos(ProductoID),
    Cantidad    INT            NOT NULL DEFAULT 1,
    PrecioVenta DECIMAL(10,2) NOT NULL
);
GO

CREATE TABLE Proveedores (
    ProveedorID   INT           IDENTITY(1,1) PRIMARY KEY,
    NombreEmpresa VARCHAR(120)  NOT NULL,
    Contacto      VARCHAR(100)  NULL,
    Ciudad        VARCHAR(80)   NULL,
    Telefono      VARCHAR(20)   NULL
);
GO

CREATE TABLE Inventario (
    MovimientoID INT          IDENTITY(1,1) PRIMARY KEY,
    ProductoID   INT          NOT NULL REFERENCES Productos(ProductoID),
    ProveedorID  INT          NULL REFERENCES Proveedores(ProveedorID),
    TipoMovim    VARCHAR(20)  NOT NULL,
    Cantidad     INT          NOT NULL,
    FechaMovim   DATE         NOT NULL DEFAULT GETDATE(),
    Observacion  VARCHAR(200) NULL
);
GO

-- ============================================================
--  DML - INSERCION DE DATOS
-- ============================================================

INSERT INTO Categorias (NombreCateg, Descripcion) VALUES
('Collares',   'Collares y cadenas en oro laminado 18K'),
('Pulseras',   'Pulseras y esclavas para dama y caballero'),
('Aretes',     'Aretes colgantes, argollas y studs'),
('Anillos',    'Anillos de moda y compromiso laminados'),
('Dijes',      'Dijes y charms para collar o pulsera'),
('Tobilleras', 'Tobilleras finas en oro laminado');
GO

INSERT INTO Proveedores (NombreEmpresa, Contacto, Ciudad, Telefono) VALUES
('Belatriz Colombia',              'Andres Paniagua',    'Medellin', '3201234567'),
('Importadora Dorada S.A.S.',      'Marcela Torres', 'Bogota',   '3157654321'),
('Accesorios Premium Ltda.',       'Jorge Salazar',  'Medellin', '3009876543');
GO

INSERT INTO Clientes (Nombre, Apellido, Telefono, Email, Ciudad) VALUES
('Valentina', 'Gomez',    '3104561234', 'vale.gomez@gmail.com',   'Medellin'),
('Daniela',   'Rios',     '3158769023', 'dani.rios@hotmail.com',  'Bogota'),
('Camila',    'Herrera',  '3003214567', 'cami.herrera@gmail.com', 'Medellin'),
('Juliana',   'Montoya',  '3217896534', 'juli.montoya@yahoo.com', 'Pereira'),
('Sofia',     'Vargas',   '3134567890', 'sofi.vargas@gmail.com',  'Medellin'),
('Andrea',    'Castro',   '3006543210', 'andrea.c@outlook.com',   'Cali'),
('Natalia',   'Ospina',   '3189012345', 'nata.ospina@gmail.com',  'Medellin'),
('Melissa',   'Jimenez',  '3112345678', 'meli.jim@gmail.com',     'Manizales'),
('Laura',     'Sanchez',  '3167890123', 'laura.san@gmail.com',    'Medellin'),
('Paola',     'Martinez', '3194567890', 'paola.mtz@hotmail.com',  'Barranquilla');
GO

INSERT INTO Productos (Nombre, CategoriaID, PrecioUnitario, StockActual) VALUES
('Collar Versace Dorado Fino',   1,  85000, 15),
('Collar Perla Colgante',        1,  72000, 10),
('Collar Figaro 60cm',           1,  95000,  8),
('Pulsera Cubana Ancha',         2,  68000, 20),
('Pulsera Esclava Lisa',         2,  45000, 25),
('Pulsera Corazon Calado',       2,  52000, 18),
('Aretes Argolla Texturada 3cm', 3,  38000, 30),
('Aretes Mariposa Colgante',     3,  42000, 22),
('Aretes Marquesa Zirconia',     3,  55000, 16),
('Anillo Solitario Zirconia',    4,  75000, 12),
('Anillo Eternidad Pave',        4,  88000,  9),
('Dije Letra Personalizada',     5,  28000, 40),
('Dije Corazon Partido',         5,  32000, 35),
('Dije Virgen del Carmen',       5,  35000, 28),
('Tobillera Bolitas Doradas',    6,  40000, 20),
('Tobillera Estrella Fina',      6,  45000, 15);
GO

INSERT INTO Pedidos (ClienteID, FechaPedido, Estado, CanalVenta) VALUES
(1,  '2025-01-10', 'Entregado',  'Instagram'),
(2,  '2025-01-15', 'Entregado',  'WhatsApp'),
(3,  '2025-02-03', 'Entregado',  'Instagram'),
(4,  '2025-02-20', 'Entregado',  'Sitio Web'),
(5,  '2025-03-05', 'Entregado',  'Instagram'),
(1,  '2025-03-18', 'Entregado',  'WhatsApp'),
(6,  '2025-04-02', 'Entregado',  'Instagram'),
(7,  '2025-04-15', 'Enviado',    'Sitio Web'),
(8,  '2025-05-01', 'En proceso', 'WhatsApp'),
(3,  '2025-05-20', 'Pendiente',  'Instagram'),
(9,  '2025-06-01', 'Entregado',  'Instagram'),
(10, '2025-06-10', 'Enviado',    'WhatsApp');
GO

INSERT INTO DetallePedidos (PedidoID, ProductoID, Cantidad, PrecioVenta) VALUES
(1,  1,  1, 85000),
(1,  7,  2, 38000),
(2,  4,  1, 68000),
(2,  12, 2, 28000),
(3,  9,  1, 55000),
(3,  15, 1, 40000),
(4,  3,  1, 95000),
(4,  10, 1, 75000),
(5,  6,  1, 52000),
(5,  13, 1, 32000),
(6,  11, 1, 88000),
(6,  14, 1, 35000),
(7,  2,  1, 72000),
(7,  5,  1, 45000),
(8,  8,  2, 42000),
(9,  16, 1, 45000),
(9,  12, 3, 28000),
(10, 1,  2, 85000),
(11, 4,  1, 68000),
(11, 7,  1, 38000),
(12, 10, 1, 75000),
(12, 15, 1, 40000);
GO

INSERT INTO Inventario (ProductoID, ProveedorID, TipoMovim, Cantidad, FechaMovim, Observacion) VALUES
(1,  1,    'Entrada', 20, '2024-12-01', 'Pedido inicial temporada enero'),
(2,  1,    'Entrada', 15, '2024-12-01', 'Pedido inicial temporada enero'),
(3,  2,    'Entrada', 12, '2024-12-05', 'Reposicion collares Figaro'),
(4,  3,    'Entrada', 30, '2024-12-10', 'Stock pulseras cubanas'),
(7,  1,    'Entrada', 40, '2025-01-05', 'Reposicion aretes argolla'),
(12, 2,    'Entrada', 50, '2025-01-10', 'Dijes letras alta demanda'),
(10, 3,    'Entrada', 15, '2025-02-01', 'Anillos solitario temporada San Valentin'),
(1,  1,    'Salida',   5, '2025-03-01', 'Ajuste por devolucion'),
(4,  NULL, 'Ajuste',  -2, '2025-04-01', 'Ajuste por dano en empaque');
GO

-- ============================================================
--  STORED PROCEDURE 1
--  Reporte de compras por cliente en rango de fechas
-- ============================================================

CREATE PROCEDURE sp_ReporteComprasCliente
    @ClienteID   INT,
    @FechaInicio DATE,
    @FechaFin    DATE
AS
BEGIN
    SET NOCOUNT ON

    IF @FechaInicio > @FechaFin
    BEGIN
        RAISERROR('La fecha de inicio no puede ser mayor que la fecha fin.', 16, 1)
        RETURN
    END

    SELECT
        c.ClienteID,
        c.Nombre + ' ' + c.Apellido       AS Cliente,
        c.Ciudad,
        p.PedidoID,
        p.FechaPedido,
        p.Estado,
        p.CanalVenta,
        pr.Nombre                          AS Producto,
        dp.Cantidad,
        dp.PrecioVenta,
        dp.Cantidad * dp.PrecioVenta       AS Subtotal
    FROM Clientes        c
    INNER JOIN Pedidos        p  ON c.ClienteID   = p.ClienteID
    INNER JOIN DetallePedidos dp ON p.PedidoID    = dp.PedidoID
    INNER JOIN Productos      pr ON dp.ProductoID = pr.ProductoID
    WHERE c.ClienteID   = @ClienteID
      AND p.FechaPedido BETWEEN @FechaInicio AND @FechaFin
    ORDER BY p.FechaPedido, p.PedidoID

    SELECT
        c.Nombre + ' ' + c.Apellido            AS Cliente,
        COUNT(DISTINCT p.PedidoID)              AS TotalPedidos,
        SUM(dp.Cantidad)                        AS UnidadesCompradas,
        SUM(dp.Cantidad * dp.PrecioVenta)       AS TotalGastado
    FROM Clientes        c
    INNER JOIN Pedidos        p  ON c.ClienteID   = p.ClienteID
    INNER JOIN DetallePedidos dp ON p.PedidoID    = dp.PedidoID
    WHERE c.ClienteID   = @ClienteID
      AND p.FechaPedido BETWEEN @FechaInicio AND @FechaFin
    GROUP BY c.Nombre, c.Apellido
END
GO

-- ============================================================
--  STORED PROCEDURE 2
--  Registrar pedido completo con descuento de stock
-- ============================================================

CREATE PROCEDURE sp_RegistrarPedido
    @ClienteID  INT,
    @CanalVenta VARCHAR(40),
    @ProductoID INT,
    @Cantidad   INT
AS
BEGIN
    SET NOCOUNT ON
    BEGIN TRANSACTION

    BEGIN TRY
        DECLARE @StockActual INT
        DECLARE @Precio      DECIMAL(10,2)

        SELECT @StockActual = StockActual,
               @Precio      = PrecioUnitario
        FROM   Productos
        WHERE  ProductoID = @ProductoID AND Activo = 1

        IF @StockActual IS NULL
        BEGIN
            RAISERROR('Producto no encontrado o inactivo.', 16, 1)
            ROLLBACK TRANSACTION
            RETURN
        END

        IF @StockActual < @Cantidad
        BEGIN
            RAISERROR('Stock insuficiente. Disponible: %d unidades.', 16, 1, @StockActual)
            ROLLBACK TRANSACTION
            RETURN
        END

        DECLARE @NuevoPedidoID INT

        INSERT INTO Pedidos (ClienteID, FechaPedido, Estado, CanalVenta)
        VALUES (@ClienteID, GETDATE(), 'Pendiente', @CanalVenta)

        SET @NuevoPedidoID = SCOPE_IDENTITY()

        INSERT INTO DetallePedidos (PedidoID, ProductoID, Cantidad, PrecioVenta)
        VALUES (@NuevoPedidoID, @ProductoID, @Cantidad, @Precio)

        UPDATE Productos
        SET    StockActual = StockActual - @Cantidad
        WHERE  ProductoID  = @ProductoID

        INSERT INTO Inventario (ProductoID, ProveedorID, TipoMovim, Cantidad, FechaMovim, Observacion)
        VALUES (@ProductoID, NULL, 'Salida', @Cantidad, GETDATE(),
                'Salida automatica por Pedido #' + CAST(@NuevoPedidoID AS VARCHAR))

        COMMIT TRANSACTION

        SELECT @NuevoPedidoID AS PedidoCreado,
               'Pedido registrado exitosamente.' AS Mensaje
    END TRY
    BEGIN CATCH
        ROLLBACK TRANSACTION
        SELECT ERROR_MESSAGE() AS Error
    END CATCH
END
GO

-- ============================================================
--  CONSULTAS CON JOINS
-- ============================================================

-- INNER JOIN 1: Clientes con total de compras
SELECT
    c.ClienteID,
    c.Nombre + ' ' + c.Apellido        AS Cliente,
    c.Ciudad,
    COUNT(DISTINCT p.PedidoID)          AS CantidadPedidos,
    SUM(dp.Cantidad * dp.PrecioVenta)   AS TotalCompras
FROM Clientes        c
INNER JOIN Pedidos        p  ON c.ClienteID   = p.ClienteID
INNER JOIN DetallePedidos dp ON p.PedidoID    = dp.PedidoID
GROUP BY c.ClienteID, c.Nombre, c.Apellido, c.Ciudad
ORDER BY TotalCompras DESC
GO

-- INNER JOIN 2: Productos mas vendidos por categoria
SELECT
    cat.NombreCateg                     AS Categoria,
    pr.Nombre                           AS Producto,
    SUM(dp.Cantidad)                    AS UnidadesVendidas,
    SUM(dp.Cantidad * dp.PrecioVenta)   AS IngresoTotal
FROM DetallePedidos dp
INNER JOIN Productos  pr  ON dp.ProductoID  = pr.ProductoID
INNER JOIN Categorias cat ON pr.CategoriaID = cat.CategoriaID
GROUP BY cat.NombreCateg, pr.Nombre
ORDER BY IngresoTotal DESC
GO

-- LEFT JOIN: Todos los clientes, hayan comprado o no
SELECT
    c.ClienteID,
    c.Nombre + ' ' + c.Apellido                  AS Cliente,
    c.Ciudad,
    c.Email,
    COUNT(p.PedidoID)                             AS PedidosRealizados,
    ISNULL(SUM(dp.Cantidad * dp.PrecioVenta), 0)  AS TotalHistorico
FROM Clientes        c
LEFT JOIN Pedidos        p  ON c.ClienteID  = p.ClienteID
LEFT JOIN DetallePedidos dp ON p.PedidoID   = dp.PedidoID
GROUP BY c.ClienteID, c.Nombre, c.Apellido, c.Ciudad, c.Email
ORDER BY TotalHistorico DESC
GO

-- INNER JOIN 3: Detalle completo de todos los pedidos
SELECT
    p.PedidoID,
    p.FechaPedido,
    p.CanalVenta,
    p.Estado,
    c.Nombre + ' ' + c.Apellido        AS Cliente,
    pr.Nombre                           AS Producto,
    cat.NombreCateg                     AS Categoria,
    dp.Cantidad,
    dp.PrecioVenta,
    dp.Cantidad * dp.PrecioVenta        AS Subtotal
FROM Pedidos         p
INNER JOIN Clientes       c   ON p.ClienteID    = c.ClienteID
INNER JOIN DetallePedidos dp  ON p.PedidoID     = dp.PedidoID
INNER JOIN Productos      pr  ON dp.ProductoID  = pr.ProductoID
INNER JOIN Categorias     cat ON pr.CategoriaID = cat.CategoriaID
ORDER BY p.FechaPedido DESC
GO

-- ============================================================
--  EJECUCION DE EJEMPLO - Stored Procedures
-- ============================================================

-- SP1: Compras de Valentina (ClienteID=1) en 2025
EXEC sp_ReporteComprasCliente
    @ClienteID   = 1,
    @FechaInicio = '2025-01-01',
    @FechaFin    = '2025-12-31'
GO

-- SP2: Registrar nuevo pedido
EXEC sp_RegistrarPedido
    @ClienteID  = 5,
    @CanalVenta = 'Instagram',
    @ProductoID = 3,
    @Cantidad   = 1
GO
