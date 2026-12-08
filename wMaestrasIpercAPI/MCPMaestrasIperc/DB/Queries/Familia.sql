USE [BD_SSOIPERC]
GO

/* ============================================================
   CRUD - Tabla [BD_Activos].[dbo].[AFFamilia]
   Los SPs viven en BD_SSOIPERC pero operan sobre BD_Activos
   ============================================================ */

-- ============================================================
-- INSERT
-- ============================================================
USE [BD_SSOIPERC]
GO

CREATE OR ALTER PROCEDURE [dbo].[ins_Familia_Insert]
    @inSubclase      INT,
    @inClase         INT,
    @vcFamilia       VARCHAR(100) = NULL,
    @vcCodigoFamilia VARCHAR(8)   = NULL,
    @vcCrea          VARCHAR(50),
    @inFamilia       INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    -- Generar código automáticamente si no se proporciona
    IF NULLIF(LTRIM(RTRIM(@vcCodigoFamilia)), '') IS NULL
    BEGIN
        DECLARE @inCorrelativo INT;
        DECLARE @vcPrefijo VARCHAR(4);

        -- Construir prefijo: 1 dígito de clase + 3 de subclase
        SET @vcPrefijo =
            CAST(@inClase AS VARCHAR(1)) +
            RIGHT('000' + CAST(@inSubclase AS VARCHAR(3)), 3);

        -- Obtener el máximo correlativo según el prefijo del código
        SELECT @inCorrelativo = ISNULL(
            MAX(TRY_CAST(RIGHT(vcCodigoFamilia, 4) AS INT)), 0
        ) + 1
        FROM [BD_Activos].[dbo].[AFFamilia]
        WHERE LEFT(vcCodigoFamilia, 4) = @vcPrefijo;

        -- Construir código completo
        SET @vcCodigoFamilia =
            @vcPrefijo +
            RIGHT('0000' + CAST(@inCorrelativo AS VARCHAR(4)), 4);
    END;

    -- Generar ID de familia
    SET @inFamilia = ISNULL(
        (SELECT MAX(inFamilia)
         FROM [BD_Activos].[dbo].[AFFamilia]), 0
    ) + 1;

    -- Insertar familia
    INSERT INTO [BD_Activos].[dbo].[AFFamilia]
    (
        inFamilia,
        inSubclase,
        inClase,
        vcFamilia,
        vcCodigoFamilia,
        dtCreacion,
        vcCrea
    )
    VALUES
    (
        @inFamilia,
        @inSubclase,
        @inClase,
        @vcFamilia,
        @vcCodigoFamilia,
        GETDATE(),
        @vcCrea
    );

    RETURN @inFamilia;
END
GO


-- ============================================================
-- UPDATE
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[upd_Familia_Update]
    @inFamilia       INT,
    @inSubclase      INT,
    @inClase         INT,
    @vcFamilia       VARCHAR(100) = NULL,
    @vcCodigoFamilia VARCHAR(8)   = NULL,
    @vcModifica      VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE [BD_Activos].[dbo].[AFFamilia]
       SET inSubclase      = @inSubclase,
           inClase         = @inClase,
           vcFamilia       = @vcFamilia,
           vcCodigoFamilia = @vcCodigoFamilia,
           dtModificacion  = GETDATE(),
           vcModifica      = @vcModifica
     WHERE inFamilia       = @inFamilia;
END
GO


-- ============================================================
-- GET ALL (con filtro opcional) + JOIN Clase/Subclase
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[que_Familia_GetAll]
    @Buscar VARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT f.inFamilia,
           f.inSubclase,
           f.inClase,
           f.vcFamilia,
           f.vcCodigoFamilia,
           f.dtCreacion,
           f.vcCrea,
           f.dtModificacion,
           f.vcModifica,
           c.vcClase        AS vcClase,
           c.vcCodigoClase  AS vcCodigoClase,
           s.vcSubclase     AS vcSubclase,
           s.vcCodigoSubClase AS vcCodigoSubClase
      FROM [BD_Activos].[dbo].[AFFamilia] f
      LEFT JOIN [BD_Activos].[dbo].[AFClase]    c ON c.inClase    = f.inClase
      LEFT JOIN [BD_Activos].[dbo].[AFSubclase] s ON s.inSubclase = f.inSubclase
     WHERE (@Buscar IS NULL
            OR f.vcFamilia       LIKE '%' + @Buscar + '%'
            OR f.vcCodigoFamilia LIKE '%' + @Buscar + '%')
     ORDER BY f.vcFamilia;
END
GO


-- ============================================================
-- GET BY ID + JOIN Clase/Subclase
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[que_Familia_GetById]
    @inFamilia INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT f.inFamilia,
           f.inSubclase,
           f.inClase,
           f.vcFamilia,
           f.vcCodigoFamilia,
           f.dtCreacion,
           f.vcCrea,
           f.dtModificacion,
           f.vcModifica,
           c.vcClase        AS vcClase,
           c.vcCodigoClase  AS vcCodigoClase,
           s.vcSubclase     AS vcSubclase,
           s.vcCodigoSubClase AS vcCodigoSubClase
      FROM [BD_Activos].[dbo].[AFFamilia] f
      LEFT JOIN [BD_Activos].[dbo].[AFClase]    c ON c.inClase    = f.inClase
      LEFT JOIN [BD_Activos].[dbo].[AFSubclase] s ON s.inSubclase = f.inSubclase
     WHERE f.inFamilia = @inFamilia;
END
GO