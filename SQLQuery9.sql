IF NOT EXISTS (SELECT name FROM sys.databases WHERE name = N'EmpresaUNI')
BEGIN
    CREATE DATABASE EmpresaUNI;
END;
GO

USE EmpresaUNI;
GO

IF OBJECT_ID(N'dbo.Centros', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Centros (
        NumeroCentro CHAR(6) NOT NULL,
        NombreCentro NVARCHAR(100) NOT NULL,
        Ciudad NVARCHAR(60) NOT NULL,
        CONSTRAINT PK_Centros PRIMARY KEY (NumeroCentro)
    );
END;
GO

IF OBJECT_ID(N'dbo.Empleados', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Empleados (
        NumeroEmpleado INT IDENTITY(1,1) NOT NULL,
        Nombre NVARCHAR(60) NOT NULL,
        ApellidoPaterno NVARCHAR(60) NOT NULL,
        ApellidoMaterno NVARCHAR(60) NOT NULL,
        FechaNacimiento DATE NOT NULL,
        RFC VARCHAR(13) NOT NULL,
        NumeroCentro CHAR(6) NOT NULL,
        Puesto NVARCHAR(60) NOT NULL,
        DescripcionPuesto NVARCHAR(150) NOT NULL,
        EsDirectivo BIT NOT NULL DEFAULT 0,
        CONSTRAINT PK_Empleados PRIMARY KEY (NumeroEmpleado),
        CONSTRAINT UQ_Empleados_RFC UNIQUE (RFC),
        CONSTRAINT FK_Empleados_Centros FOREIGN KEY (NumeroCentro)
            REFERENCES dbo.Centros (NumeroCentro)
    );
END;
GO

IF OBJECT_ID(N'dbo.Directivos', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.Directivos (
        NumeroEmpleado INT NOT NULL,
        NumeroCentroSupervisado CHAR(6) NOT NULL,
        PrestacionCombustible BIT NOT NULL DEFAULT 0,
        CONSTRAINT PK_Directivos PRIMARY KEY (NumeroEmpleado),
        CONSTRAINT FK_Directivos_Empleados FOREIGN KEY (NumeroEmpleado)
            REFERENCES dbo.Empleados (NumeroEmpleado),
        CONSTRAINT FK_Directivos_Centros FOREIGN KEY (NumeroCentroSupervisado)
            REFERENCES dbo.Centros (NumeroCentro)
    );
END;
GO