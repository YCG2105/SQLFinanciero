SELECT P.IdPrestamo,P.cFolio,
    CASE
        WHEN p.IdCliente <> 0 THEN p.IdCliente
        WHEN p.IdClienteMoral <> 0 THEN p.IdClienteMoral
        ELSE p.IdGrupoSolidario
    END AS ID,
    CASE
        WHEN p.IdCliente <> 0 THEN 'Persona Física'
        WHEN p.IdClienteMoral <> 0 THEN 'Persona moral'
        ELSE 'Grupo solidario'
        END AS  [Tipo de cliente],
    CASE
         WHEN p.IdCliente <> 0 THEN c.cNombreCNormal
        WHEN p.IdClienteMoral <> 0 THEN e.cNombre
        ELSE gs.cNombre
    END AS Cliente
    
FROM dbo.Prestamos p
LEFT JOIN dbo.Clientes c ON c.IdCliente = p.IdCliente
LEFT JOIN dbo.Empresas e ON e.IdEmpresa = p.IdClienteMoral
LEFT JOIN dbo.GrupoSolidario gs ON gs.IdGrupoSolidario = p.IdGrupoSolidario
WHERE p.IdEdoPrestamo IN (2,7,10) AND P.IdClienteMoral <> 0
