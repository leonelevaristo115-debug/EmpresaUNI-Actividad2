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
    CASE WHEN e.EsDirectivo = 1 THEN 'Si' ELSE 'No' END AS [¿Es Directivo?],
    cs.NombreCentro AS [Centro Supervisado],
    CASE
        WHEN e.EsDirectivo = 0 THEN 'N/A'
        WHEN d.PrestacionCombustible = 1 THEN 'Si'
        ELSE 'No'
    END AS [Prestacion Combustible]
FROM dbo.Empleados e
INNER JOIN dbo.Centros c
    ON e.NumeroCentro = c.NumeroCentro
LEFT JOIN dbo.Directivos d
    ON e.NumeroEmpleado = d.NumeroEmpleado
LEFT JOIN dbo.Centros cs
    ON d.NumeroCentroSupervisado = cs.NumeroCentro
ORDER BY e.NumeroEmpleado;
GO