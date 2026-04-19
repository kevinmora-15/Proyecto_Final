CREATE DATABASE TiendaDB;
USE TiendaDB;
CREATE TABLE Bodega (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Nombre NVARCHAR(100),
    Ubicacion NVARCHAR(100)
);

CREATE TABLE Producto (
    Id INT PRIMARY KEY IDENTITY(1,1),
    Nombre NVARCHAR(100),
    Precio DECIMAL(10,2),
    Stock INT,
    BodegaId INT,
    FOREIGN KEY (BodegaId) REFERENCES Bodega(Id)
);
