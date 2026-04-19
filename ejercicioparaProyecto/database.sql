-- =============================================
USE TiendaDB;
GO

-- =============================================
-- TABLA: BODEGA
-- Referenciada en: bodega.aspx.cs
-- SELECT * FROM BODEGA
-- =============================================
CREATE TABLE BODEGA (
    Id          INT PRIMARY KEY IDENTITY(1,1),
    Nombre      NVARCHAR(100)   NOT NULL,
    Ubicacion   NVARCHAR(150)   NULL
);
GO

-- =============================================
-- TABLA: ARTICULO
-- Referenciada en: Producto.aspx.cs
-- SELECT * FROM ARTICULO
-- =============================================
CREATE TABLE ARTICULO (
    Id          INT PRIMARY KEY IDENTITY(1,1),
    Nombre      NVARCHAR(100)   NOT NULL,
    Precio      DECIMAL(10,2)   NOT NULL,
    Stock       INT             NOT NULL DEFAULT 0,
    BodegaId    INT             NULL,
    FOREIGN KEY (BodegaId) REFERENCES BODEGA(Id)
);
GO

-- =============================================
-- DATOS DE PRUEBA
-- =============================================
INSERT INTO BODEGA (Nombre, Ubicacion) VALUES
    ('Bodega Central', 'Edificio A - Planta Baja'),
    ('Bodega Norte',   'Edificio B - Piso 1');

INSERT INTO ARTICULO (Nombre, Precio, Stock, BodegaId) VALUES
    ('Producto A', 1500.00, 50, 1),
    ('Producto B',  800.00, 30, 1),
    ('Producto C', 2200.00, 20, 2);
GO

-- =============================================
-- VERIFICACION
-- =============================================
SELECT * FROM BODEGA;
SELECT * FROM ARTICULO;
GO