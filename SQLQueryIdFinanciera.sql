USE IDFINANCIERO
GO

SELECT * FROM dbo.PerfilTransaccional
SELECT * FROM dbo.Clientes

SELECT * FROM dbo.Prestamos WHERE IdCliente = 312 AND nMontoTotal= 50000

SELECT * FROM dbo.PagosPrestamo WHERE IdPrestamo = 19279

SELECT Column_name FROM INFORMATION_SCHEMA.Columns WHERE TABLE_NAME = 'Clientes'
SELECT TOP 10 * FROM dbo.Clientes
/*
Rosas Muedano Elisa IdCliente = 312, IdPrestamo = 19279
*/

SELECT TOP 10 * FROM dbo.GrupoSolidario

--RelGrupoSClientes

SELECT
    c.IdCliente,
    c.cNombreCNormal AS NombreCompleto,
    c.nIngreso AS IngresoCliente,
    p.IdGrupoSolidario,
    SUM(p.nMontoTotal) AS PagoEsperadoGrupal
FROM Clientes c
JOIN Prestamos p ON c.IdCliente = p.IdCliente
GROUP BY c.IdCliente, c.cNombreCNormal, c.nIngreso, p.IdGrupoSolidario
ORDER BY IngresoCliente DESC



SELECT TOP 10 nIngreso, * FROM Clientes 


SELECT * FROM dbo.RelGrupoSCliente ORDER BY IdCliente, IdRelGrupoSCliente

SELECT
    c.cNombreCNormal AS Cliente,
    gs.Cnombre AS GrupoSolidario,
    rgs.IdGrupoSolidario AS GrupoSolidarioID,
    SUM(pp.nPagoTotal) AS MontoTotal
FROM dbo.Clientes c
INNER JOIN dbo.RelGrupoSCliente rgs ON rgs.IdCliente = c.IdCliente
LEFT JOIN dbo.GrupoSolidario gs ON gs.IdGrupoSolidario = rgs.IdGrupoSolidario
INNER JOIN dbo.PagosPrestamo pp ON pp.IdClienteFac = c.IdCliente
GROUP BY c.cNombreCNormal, gs.cNombre,gs.cNombre



SELECT TOP 10 * FROM dbo.Prestamos

SELECT TOP 50 * FROM dbo.Clientes ORDER BY IdCliente desc

SELECT TOP 10 * FROM dbo.PagosPrestamo


--SELECT
--    c.cNombreCNormal AS NombreCompleto,
--    gs.cNombre AS GrupoSolidario,

--    c.nIngreso AS IngresoCliente
--FROM dbo.Clientes c
--INNER JOIN gru
SELECT TOP 10 * FROM dbo.RelGrupoSCliente

SELECT * FROM dbo.Clientes WHERE IdCliente = 0
SELECT * FROM dbo.Prestamos WHERE TRY_CAST(cFolio AS int)  BETWEEN '13270' AND '14000'
SELECT * FROM dbo.Prestamos WHERE cFolio LIKE '000743'  --IdPrestamo: 3314

SELECT
    c.cNombreCNormal AS Cliente,
    rgs.IdGrupoSolidario AS GSolidarioID,
   SUM( rgs.nMonto) AS Monto,
    gs.CNombre AS GrupoSolidario
FROM dbo.Clientes c
INNER JOIN dbo.RelGrupoSCliente rgs ON rgs.IdCliente = c.IdCliente
LEFT JOIN dbo.GrupoSolidario gs ON gs.IdGrupoSolidario = rgs.IdGrupoSolidario

GROUP BY c.cNombreCNormal, rgs.IdGrupoSolidario, gs.cNombre
ORDER BY GrupoSolidario
