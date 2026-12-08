
USE [BD_SSOIPERC]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO

ALTER PROCEDURE [dbo].[ins_Equipo_Insert]
    @inFamilia         INT,
    @vcActivoFijo      VARCHAR(100),
    @vcIdentificacion  VARCHAR(20)  = NULL,
    @vcCodigoActivoFijo VARCHAR(20) = NULL,
    @inMarca           INT          = NULL,
    @inModelo          INT          = NULL,
    @vcSerie           VARCHAR(40)  = NULL,
    @vcObservacion     VARCHAR(255) = NULL,
    @inProveedor       INT          = NULL,
    @inResponsable     INT          = NULL,
    @vcCrea            VARCHAR(50),
    @inActivoPadre     INT          = NULL,
    @inOperativo       INT          = NULL,
    @inPropietario     INT          = NULL,
    @inContrato        INT          = NULL,
    @inAnnoFabricacion INT          = NULL,
    @inEstado          INT          = NULL,
    @dtInicioOperacion DATETIME     = NULL,
    @dtBaja            DATETIME     = NULL,
    @inBaja            INT          = NULL,
    @inPlanAnual       INT          = NULL,
    @inSAPPM           INT          = NULL,
    @inActivoFijo      INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    SET @inActivoFijo = ISNULL(
        (SELECT MAX(inActivoFijo)
         FROM [BD_Activos].[dbo].[AFActivoFijo]), 0
    ) + 1;

    -- Generar código automáticamente solo si es NULL
    IF @vcCodigoActivoFijo IS NULL
    BEGIN
        SET @vcCodigoActivoFijo = 'AF' + RIGHT(
            '00000000' + CAST(@inActivoFijo AS VARCHAR(8)), 8
        );
    END;

    INSERT INTO [BD_Activos].[dbo].[AFActivoFijo]
    (
        inActivoFijo,
        inFamilia,
        vcActivoFijo,
        vcIdentificacion,
        vcCodigoActivoFijo,
        inMarca,
        inModelo,
        vcSerie,
        vcObservacion,
        inProveedor,
        inResponsable,
        dtCreacion,
        vcCrea,
        inActivoPadre,
        inOperativo,
        inpropietario,
        incontrato,
        inAnnoFabricacion,
        inEstado,
        dtInicioOperacion,
        dtBaja,
        inBaja,
        inPlanAnual,
        inSAPPM
    )
    VALUES
    (
        @inActivoFijo,
        @inFamilia,
        @vcActivoFijo,
        @vcIdentificacion,
        @vcCodigoActivoFijo,
        @inMarca,
        @inModelo,
        @vcSerie,
        @vcObservacion,
        @inProveedor,
        @inResponsable,
        GETDATE(),
        @vcCrea,
        @inActivoPadre,
        @inOperativo,
        @inPropietario,
        @inContrato,
        @inAnnoFabricacion,
        @inEstado,
        @dtInicioOperacion,
        @dtBaja,
        @inBaja,
        @inPlanAnual,
        @inSAPPM
    );

    RETURN @inActivoFijo;
END
GO



-- ============================================================
-- UPDATE
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[upd_Equipo_Update]
    @inActivoFijo     INT,
    @inFamilia        INT,
    @vcActivoFijo     VARCHAR(100),
    @vcIdentificacion VARCHAR(20)  = NULL,
    @vcCodigoActivoFijo VARCHAR(20) = NULL,
    @inMarca          INT          = NULL,
    @inModelo         INT          = NULL,
    @vcSerie          VARCHAR(40)  = NULL,
    @vcObservacion    VARCHAR(255) = NULL,
    @inProveedor      INT          = NULL,
    @inResponsable    INT          = NULL,
    @vcModifica       VARCHAR(50),
    @inActivoPadre    INT          = NULL,
    @inOperativo      INT          = NULL,
    @inPropietario    INT          = NULL,
    @inContrato       INT          = NULL,
    @inAnnoFabricacion INT         = NULL,
    @inEstado         INT          = NULL,
    @dtInicioOperacion DATETIME    = NULL,
    @dtBaja           DATETIME     = NULL,
    @inBaja           INT          = NULL,
    @inPlanAnual      INT          = NULL,
    @inSAPPM          INT          = NULL
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE [BD_Activos].[dbo].[AFActivoFijo]
       SET inFamilia        = @inFamilia,
           vcActivoFijo     = @vcActivoFijo,
           vcIdentificacion = @vcIdentificacion,
           vcCodigoActivoFijo = @vcCodigoActivoFijo,
           inMarca          = @inMarca,
           inModelo         = @inModelo,
           vcSerie          = @vcSerie,
           vcObservacion    = @vcObservacion,
           inProveedor      = @inProveedor,
           inResponsable    = @inResponsable,
           dtModificacion   = GETDATE(),
           vcModifica       = @vcModifica,
           inActivoPadre    = @inActivoPadre,
           inOperativo      = @inOperativo,
           inpropietario    = @inPropietario,
           incontrato       = @inContrato,
           inAnnoFabricacion = @inAnnoFabricacion,
           inEstado         = @inEstado,
           dtInicioOperacion = @dtInicioOperacion,
           dtBaja           = @dtBaja,
           inBaja           = @inBaja,
           inPlanAnual      = @inPlanAnual,
           inSAPPM          = @inSAPPM
     WHERE inActivoFijo     = @inActivoFijo;
END
GO


-- ============================================================
-- GET ALL (con filtro opcional) + JOIN Familia/Marca/Modelo
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[que_Equipo_GetAll]
    @Buscar VARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT a.inActivoFijo,
           a.inFamilia,
           a.vcActivoFijo,
           a.vcIdentificacion,
           a.vcCodigoActivoFijo,
           a.inMarca,
           a.inModelo,
           a.vcSerie,
           a.vcObservacion,
           a.inProveedor,
           a.inResponsable,
           a.dtCreacion,
           a.vcCrea,
           a.dtModificacion,
           a.vcModifica,
           a.inActivoPadre,
           a.inOperativo,
           a.inpropietario,
           a.incontrato,
           a.inAnnoFabricacion,
           a.inEstado,
           a.dtInicioOperacion,
           a.dtBaja,
           a.inBaja,
           a.inPlanAnual,
           a.inSAPPM,
           f.vcFamilia         AS vcFamilia,
           f.vcCodigoFamilia   AS vcCodigoFamilia,
           m.vcMarca           AS vcMarca,
           mo.vcModelo         AS vcModelo,
           mo.vcDescripcion    AS vcModeloDescripcion
      FROM [BD_Activos].[dbo].[AFActivoFijo] a
      LEFT JOIN [BD_Activos].[dbo].[AFFamilia] f  ON f.inFamilia = a.inFamilia
      LEFT JOIN [BD_Activos].[dbo].[AFMarca]   m  ON m.inMarca   = a.inMarca
      LEFT JOIN [BD_Activos].[dbo].[AFModelo]  mo ON mo.inModelo = a.inModelo
     WHERE (@Buscar IS NULL
            OR a.vcActivoFijo       LIKE '%' + @Buscar + '%'
            OR a.vcIdentificacion   LIKE '%' + @Buscar + '%'
            OR a.vcCodigoActivoFijo LIKE '%' + @Buscar + '%')
     ORDER BY a.vcActivoFijo;
END
GO


-- ============================================================
-- GET BY ID + JOIN Familia/Marca/Modelo
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[que_Equipo_GetById]
    @inActivoFijo INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT a.inActivoFijo,
           a.inFamilia,
           a.vcActivoFijo,
           a.vcIdentificacion,
           a.vcCodigoActivoFijo,
           a.inMarca,
           a.inModelo,
           a.vcSerie,
           a.vcObservacion,
           a.inProveedor,
           a.inResponsable,
           a.dtCreacion,
           a.vcCrea,
           a.dtModificacion,
           a.vcModifica,
           a.inActivoPadre,
           a.inOperativo,
           a.inpropietario,
           a.incontrato,
           a.inAnnoFabricacion,
           a.inEstado,
           a.dtInicioOperacion,
           a.dtBaja,
           a.inBaja,
           a.inPlanAnual,
           a.inSAPPM,
           f.vcFamilia         AS vcFamilia,
           f.vcCodigoFamilia   AS vcCodigoFamilia,
           m.vcMarca           AS vcMarca,
           mo.vcModelo         AS vcModelo,
           mo.vcDescripcion    AS vcModeloDescripcion
      FROM [BD_Activos].[dbo].[AFActivoFijo] a
      LEFT JOIN [BD_Activos].[dbo].[AFFamilia] f  ON f.inFamilia = a.inFamilia
      LEFT JOIN [BD_Activos].[dbo].[AFMarca]   m  ON m.inMarca   = a.inMarca
      LEFT JOIN [BD_Activos].[dbo].[AFModelo]  mo ON mo.inModelo = a.inModelo
     WHERE a.inActivoFijo = @inActivoFijo;
END
GO