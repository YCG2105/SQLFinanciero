--USE IDFINANCIERO
SELECT DISTINCT
	p.IdPrestamo,
	p.cFolio,
	p.IdCliente,
	c.cNombreCNormal,
	pf.IdPerfilTrans,
	pf.nCapacidadPago,  --- Agregar MAX para obtener ultimo dato----* Ahora se usa el ultimo perfilTrans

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
	
FROM Prestamos p
LEFT JOIN Clientes c ON c.IdCliente = p.IdCliente
LEFT JOIN CorridaFinanciera cf ON cf.IdPrestamo = p.IdPrestamo
	AND cf.nNumPago = 2
LEFT JOIN PerfilTransaccional pf ON pf.IdCliente = p.IdCliente
	AND pf.IdPerfilTrans =(
	SELECT MAX (pt3.IdPerfilTrans)
	FROM dbo.PerfilTransaccional pt3
	WHERE pt3.IdCliente = p.IdCliente
	)

WHERE p.IdEdoPrestamo IN (2,7,10) AND p.IdTipoPlazo IN (1,2,3,4,5,100) AND p.IdCliente <>0 
ORDER BY p.IdPrestamo, p.IdCliente ASC

