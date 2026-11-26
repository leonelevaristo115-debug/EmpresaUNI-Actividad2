USE EmpresaUNI;
GO

INSERT INTO dbo.Centros (NumeroCentro, NombreCentro, Ciudad)
SELECT v.NumeroCentro, v.NombreCentro, v.Ciudad
FROM (VALUES
    ('000201', N'Tiendas Ángel Flores Ropa', N'Culiacán'),
    ('000202', N'Tiendas Ángel Flores Muebles', N'Culiacán'),
    ('000203', N'Tiendas Ángel Flores Cajas', N'Culiacán'),
    ('049001', N'La Primavera Ropa', N'Culiacán'),
    ('049002', N'La Primavera Muebles', N'Culiacán'),
    ('049003', N'La Primavera Cajas', N'Culiacán')
) AS v(NumeroCentro, NombreCentro, Ciudad)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Centros c WHERE c.NumeroCentro = v.NumeroCentro
);
GO

INSERT INTO dbo.Empleados (
    Nombre, ApellidoPaterno, ApellidoMaterno, FechaNacimiento,
    RFC, NumeroCentro, Puesto, DescripcionPuesto, EsDirectivo
)
SELECT v.Nombre, v.ApellidoPaterno, v.ApellidoMaterno, v.FechaNacimiento,
       v.RFC, v.NumeroCentro, v.Puesto, v.DescripcionPuesto, v.EsDirectivo
FROM (VALUES
    (N'Jesus', N'Vega', N'Castro', CAST('1988-03-26' AS DATE), 'VECJ880326XXX', '000201', N'Vendedor', N'Atención y venta en piso', CAST(0 AS BIT)),
    (N'Jose', N'Lopez', N'Perez', CAST('1980-01-01' AS DATE), 'LOPJ800101XXX', '049003', N'Gerente', N'Supervisión de sucursal y cajas', CAST(1 AS BIT)),
    (N'Mariana', N'Soto', N'Ruiz', CAST('1995-07-14' AS DATE), 'SORM950714XXX', '000202', N'Asesor', N'Asesoría en línea de muebles', CAST(0 AS BIT)),
    (N'Carlos', N'Mendoza', N'Luna', CAST('1985-11-02' AS DATE), 'MELC851102XXX', '049001', N'Subgerente', N'Coordinación de área', CAST(1 AS BIT)),
    (N'Elena', N'Diaz', N'Morales', CAST('1998-05-19' AS DATE), 'DIME980519XXX', '000203', N'Cajera', N'Cobro y cierre de caja', CAST(0 AS BIT))
) AS v(Nombre, ApellidoPaterno, ApellidoMaterno, FechaNacimiento, RFC, NumeroCentro, Puesto, DescripcionPuesto, EsDirectivo)
WHERE NOT EXISTS (
    SELECT 1 FROM dbo.Empleados e WHERE e.RFC = v.RFC
);
GO

INSERT INTO dbo.Directivos (NumeroEmpleado, NumeroCentroSupervisado, PrestacionCombustible)
SELECT e.NumeroEmpleado, e.NumeroCentro, CAST(1 AS BIT)
FROM dbo.Empleados e
WHERE e.RFC IN ('LOPJ800101XXX', 'MELC851102XXX')
  AND NOT EXISTS (
      SELECT 1 FROM dbo.Directivos d WHERE d.NumeroEmpleado = e.NumeroEmpleado
  );
GO
USE EmpresaUNI;
GO

SELECT name AS NombreTabla
FROM sys.tables
ORDER BY name;
USE EmpresaUNI;
GO

SELECT * FROM dbo.Centros;

USE EmpresaUNI;
GO

SELECT * FROM dbo.Empleados;

USE EmpresaUNI;
GO

SELECT * FROM dbo.Directivos;

USE EmpresaUNI;
GO

SELECT
    e.NumeroEmpleado AS [Numero de Empleado],
    e.Nombre,
    e.ApellidoPaterno AS [Apellido Paterno],
    e.ApellidoMaterno AS [Apellido Materno],
    CONVERT(VARCHAR(10), e.FechaNacimiento, 103) AS [Fecha de Nacimiento],
    e.RFC,
    c.NombreCentro AS [Nombre Centro],
    e.Puesto,
    e.DescripcionPuesto AS [Descripcion del Puesto],
    CASE WHEN e.EsDirectivo = 1 THEN 'Si' ELSE 'No' END AS [¿Es Directivo?]
FROM dbo.Empleados e
INNER JOIN dbo.Centros c
    ON e.NumeroCentro = c.NumeroCentro
ORDER BY e.NumeroEmpleado;

select 