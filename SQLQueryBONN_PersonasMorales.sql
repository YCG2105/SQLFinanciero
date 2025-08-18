SELECT
	p.IdPrestamo AS [PrestamoID],
	p.cFolio AS [Folio del Prestamo],
	
	e.cNombre AS [Empresa],
	e.cRazonSocial AS [Razón Social],
	----- Armado de perfil Trans

	pf.DteRevision AS [Fecha de Revisión],
	pf.nCapacidadPago AS [Capacidad de pago],  --- Agregar MAX para obtener ultimo dato----* Ahora se usa el ultimo perfilTrans
	pf.nFrecuenciaEsperada AS [Frecuencia de pago al mes],
	pf.nPagoMensualEsperado AS [Pago Mensual esperado],
	pf.cOrigenRecursos AS [Origen de Recursos],
	pf.cDestinoRecursos AS [Destino de Recursos],
	pf.cTipoCliente AS [Tipo de prestamo], ----Preguntar por esta columna
		CASE
		WHEN pf.nDivisaEsperada = 0 THEN 'MXN'
		WHEN pf.nDivisaEsperada = 1 THEN 'USD'
		WHEN pf.nDivisaEsperada = 8 THEN 'EUR'
		ELSE 'Otra divisa'
	END AS [Divisa esperada],

		CASE
	    WHEN p.IdTipoPlazo = 1 THEN 'Semanal'
        WHEN p.IdTipoPlazo = 2 THEN 'Quincenal'
        WHEN p.IdTipoPlazo = 3 THEN 'Mensual'
        WHEN p.IdTipoPlazo = 4 THEN 'Catorcenal'
        WHEN p.IdTipoPlazo = 5 THEN 'Decenal'
        WHEN p.IdTipoPlazo = 100 THEN 'Diario'
    ELSE NULL
    END AS [Tipo de Plazo], 
	

	(cf.nCapital + cf.nInteres) AS [Valor de la letra],

	
	e.nIngresos,
	e.nIngresoOtro

FROM Prestamos p
LEFT JOIN Empresas e ON e.IdEmpresa = p.IdClienteMoral
LEFT JOIN dbo.CorridaFinanciera cf ON cf.IdPrestamo = p.IdPrestamo
	AND cf.nNumPago =(
		SELECT TOP (1) cf2.nNumPago
		FROM dbo.CorridaFinanciera cf2
		WHERE cf2.IdPrestamo = p.IdPrestamo
		AND cf2.nNumPago IN (1,2)
		ORDER BY cf2.nNumPago ASC
	)
LEFT JOIN PerfilTransaccional pf ON pf.IdClienteMoral = p.IdClienteMoral
AND pf.IdPerfilTrans = (
    SELECT TOP (1) pt3.IdPerfilTrans
    FROM dbo.PerfilTransaccional pt3
    WHERE pt3.IdClienteMoral = e.IdEmpresa
    ORDER BY pt3.IdPerfilTrans DESC
 )	
WHERE p.IdEdoPrestamo IN (2,7,10) AND p.IdTipoPlazo IN (1,2,3,4,5,100) AND p.IdClienteMoral <>0 
ORDER BY p.IdPrestamo