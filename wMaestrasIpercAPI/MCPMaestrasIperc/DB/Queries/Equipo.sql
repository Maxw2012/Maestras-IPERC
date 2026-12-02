USE [BD_SSOIPERC]
GO

/* ============================================================
   CRUD - Tabla [BD_Activos].[dbo].[AFActivoFijo]
   Los SPs viven en BD_SSOIPERC pero operan sobre BD_Activos
   ============================================================ */

-- ============================================================
-- INSERT
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[ins_Equipo_Insert]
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
    @vcCrea           VARCHAR(50),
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
    @inSAPPM          INT          = NULL,
    @inActivoFijo     INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    SET @inActivoFijo = ISNULL((SELECT MAX(inActivoFijo) FROM [BD_Activos].[dbo].[AFActivoFijo]), 0) + 1;

    INSERT INTO [BD_Activos].[dbo].[AFActivoFijo]
    (
        inActivoFijo, inFamilia, vcActivoFijo, vcIdentificacion, vcCodigoActivoFijo,
        inMarca, inModelo, vcSerie, vcObservacion, inProveedor, inResponsable,
        dtCreacion, vcCrea, inActivoPadre, inOperativo, inpropietario, incontrato,
        inAnnoFabricacion, inEstado, dtInicioOperacion, dtBaja, inBaja,
        inPlanAnual, inSAPPM
    )
    VALUES
    (
        @inActivoFijo, @inFamilia, @vcActivoFijo, @vcIdentificacion, @vcCodigoActivoFijo,
        @inMarca, @inModelo, @vcSerie, @vcObservacion, @inProveedor, @inResponsable,
        GETDATE(), @vcCrea, @inActivoPadre, @inOperativo, @inPropietario, @inContrato,
        @inAnnoFabricacion, @inEstado, @dtInicioOperacion, @dtBaja, @inBaja,
        @inPlanAnual, @inSAPPM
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
-- GET ALL (con filtro opcional)
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[que_Equipo_GetAll]
    @Buscar VARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT inActivoFijo,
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
           dtModificacion,
           vcModifica,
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
      FROM [BD_Activos].[dbo].[AFActivoFijo]
     WHERE (@Buscar IS NULL
            OR vcActivoFijo       LIKE '%' + @Buscar + '%'
            OR vcIdentificacion   LIKE '%' + @Buscar + '%'
            OR vcCodigoActivoFijo LIKE '%' + @Buscar + '%')
     ORDER BY vcActivoFijo;
END
GO


-- ============================================================
-- GET BY ID
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[que_Equipo_GetById]
    @inActivoFijo INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT inActivoFijo,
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
           dtModificacion,
           vcModifica,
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
      FROM [BD_Activos].[dbo].[AFActivoFijo]
     WHERE inActivoFijo = @inActivoFijo;
END
GO