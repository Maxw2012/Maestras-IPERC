USE [BD_SSOIPERC]
GO

/* ============================================================
   CRUD - Tabla [BD_Activos].[dbo].[AFFamilia]
   Los SPs viven en BD_SSOIPERC pero operan sobre BD_Activos
   ============================================================ */

-- ============================================================
-- INSERT
-- ============================================================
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

    SET @inFamilia = ISNULL((SELECT MAX(inFamilia) FROM [BD_Activos].[dbo].[AFFamilia]), 0) + 1;

    INSERT INTO [BD_Activos].[dbo].[AFFamilia]
    (
        inFamilia, inSubclase, inClase, vcFamilia, vcCodigoFamilia,
        dtCreacion, vcCrea
    )
    VALUES
    (
        @inFamilia, @inSubclase, @inClase, @vcFamilia, @vcCodigoFamilia,
        GETDATE(), @vcCrea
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