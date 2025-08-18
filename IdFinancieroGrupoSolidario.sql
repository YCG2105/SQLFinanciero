SELECT
	p.IdPrestamo,
	p.cFolio,
	p.IdGrupoSolidario,
	gs.cNombre,
	c.cNombreCNormal,
	c.IdCliente,
	pf.IdPerfilTrans,
	pf.nCapacidadPago, --- Agregar MAX para obtener ultimo dato----Ahora se usa el último PerfilTrans
	CASE
	    WHEN p.IdTipoPlazo = 1 THEN 'Semanal'
        WHEN p.IdTipoPlazo = 2 THEN 'Quincenal'
        WHEN p.IdTipoPlazo = 3 THEN 'Mensual'
        WHEN p.IdTipoPlazo = 4 THEN 'Catorcenal'
        WHEN p.IdTipoPlazo = 5 THEN 'Decenal'
        WHEN p.IdTipoPlazo = 100 THEN 'Diario'
    ELSE NULL
    END AS TipoPlazo, 
	cf.nCapital,
	cf.nInteres,
	CASE
	    WHEN p.IdTipoPlazo = 1 THEN ((cf.nCapital+cf.nInteres) * 4)
        WHEN p.IdTipoPlazo = 2 THEN ((cf.nCapital+cf.nInteres) * 2)
        WHEN p.IdTipoPlazo = 3 THEN (cf.nCapital +cf.nInteres)
        WHEN p.IdTipoPlazo = 4 THEN ((cf.nCapital+cf.nInteres) * 2.21)
        WHEN p.IdTipoPlazo = 5 THEN ((cf.nCapital+cf.nInteres) * 3)
        WHEN p.IdTipoPlazo = 100 THEN ((cf.nCapital+cf.nInteres) * 30)
    ELSE 0
    END AS PagoMensualEsperado, ---De aqui se tomó el capital de la segunda letra mas su interes y se multiplico según su tipo de plazo

			
	CASE
	    WHEN p.IdTipoPlazo = 1 THEN ((cf.nCapital+cf.nInteres) * 4)*3
        WHEN p.IdTipoPlazo = 2 THEN ((cf.nCapital+cf.nInteres) * 2)*3
        WHEN p.IdTipoPlazo = 3 THEN (cf.nCapital +cf.nInteres)*3
        WHEN p.IdTipoPlazo = 4 THEN ((cf.nCapital+cf.nInteres) * 2.21)*3
        WHEN p.IdTipoPlazo = 5 THEN ((cf.nCapital+cf.nInteres) * 3)*3
        WHEN p.IdTipoPlazo = 100 THEN ((cf.nCapital+cf.nInteres) * 30)*3
    ELSE 0
    END AS PagoMensualAjustado, ---Se ajustó multiplicando x 3
	pf.DteRevision,

	c.nIngreso,
	c.nIngresoOtro
FROM Prestamos P
LEFT JOIN dbo.GrupoSolidario gs ON gs.IdGrupoSolidario = p.IdGrupoSolidario
LEFT JOIN RelGrupoSCliente rgsc ON rgsc.IdGrupoSolidario = p.IdGrupoSolidario

LEFT JOIN dbo.Clientes c ON c.IdCliente = rgsc.IdCliente
LEFT JOIN dbo.CorridaFinanciera cf ON cf.IdPrestamo = p.IdPrestamo
    AND cf.nNumPago = 2

LEFT JOIN dbo.PerfilTransaccional pf ON pf.IdCliente = c.IdCliente
AND pf.IdPerfilTrans = (
    SELECT TOP (1) pt3.IdPerfilTrans
    FROM dbo.PerfilTransaccional pt3
    WHERE pt3.IdCliente = c.IdCliente
    ORDER BY pt3.IdPerfilTrans DESC
 )	
WHERE p.IdEdoPrestamo IN (2,7,10) AND p.IdTipoPlazo IN (1,2,3,4,5,100) AND p.IdGrupoSolidario <>0
ORDER BY gs.IdGrupoSolidario, p.IdPrestamo
