USE [BD_SSOIPERC]
GO

/* ============================================================
   CRUD - Tabla [BD_SSOIPERC].[dbo].[Dispositivo]
   ============================================================ */

-- ============================================================
-- INSERT
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[ins_Dispositivo_Insert]
    @vcDispositivo   VARCHAR(100),
    @vcMarca         VARCHAR(100) = NULL,
    @vcMAC           VARCHAR(50)  = NULL,
    @inEstado        INT          = NULL,
    @vcUsuarioRegistro VARCHAR(50),
    @inDispositivo   INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    SET @inDispositivo = ISNULL((SELECT MAX(inDispositivo) FROM [BD_SSOIPERC].[dbo].[Dispositivo]), 0) + 1;

    INSERT INTO [BD_SSOIPERC].[dbo].[Dispositivo]
    (
        inDispositivo, vcDispositivo, vcMarca, vcMAC, inEstado,
        vcUsuarioRegistro, dtFechaRegistro
    )
    VALUES
    (
        @inDispositivo, @vcDispositivo, @vcMarca, @vcMAC, @inEstado,
        @vcUsuarioRegistro, GETDATE()
    );

    RETURN @inDispositivo;
END
GO


-- ============================================================
-- UPDATE
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[upd_Dispositivo_Update]
    @inDispositivo   INT,
    @vcDispositivo   VARCHAR(100),
    @vcMarca         VARCHAR(100) = NULL,
    @vcMAC           VARCHAR(50)  = NULL,
    @inEstado        INT          = NULL,
    @vcUsuarioModificacion VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE [BD_SSOIPERC].[dbo].[Dispositivo]
       SET vcDispositivo          = @vcDispositivo,
           vcMarca                = @vcMarca,
           vcMAC                  = @vcMAC,
           inEstado               = @inEstado,
           vcUsuarioModificacion  = @vcUsuarioModificacion,
           dtFechaModificacion    = GETDATE()
     WHERE inDispositivo          = @inDispositivo;
END
GO


-- ============================================================
-- DELETE
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[del_Dispositivo_Delete]
    @inDispositivo INT,
    @vcUsuarioModificacion VARCHAR(50)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE [BD_SSOIPERC].[dbo].[Dispositivo]
       SET inEstado              = 0,
           vcUsuarioModificacion = @vcUsuarioModificacion,
           dtFechaModificacion   = GETDATE()
     WHERE inDispositivo         = @inDispositivo;
END
GO


-- ============================================================
-- GET ALL (con filtro opcional)
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[que_Dispositivo_GetAll]
    @Buscar VARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT inDispositivo,
           vcDispositivo,
           vcMarca,
           vcMAC,
           inEstado,
           vcUsuarioRegistro,
           dtFechaRegistro,
           vcUsuarioModificacion,
           dtFechaModificacion
      FROM [BD_SSOIPERC].[dbo].[Dispositivo]
     WHERE (@Buscar IS NULL
            OR vcDispositivo LIKE '%' + @Buscar + '%'
            OR vcMarca       LIKE '%' + @Buscar + '%'
            OR vcMAC         LIKE '%' + @Buscar + '%')
     ORDER BY vcDispositivo;
END
GO


-- ============================================================
-- GET BY ID
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[que_Dispositivo_GetById]
    @inDispositivo INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT inDispositivo,
           vcDispositivo,
           vcMarca,
           vcMAC,
           inEstado,
           vcUsuarioRegistro,
           dtFechaRegistro,
           vcUsuarioModificacion,
           dtFechaModificacion
      FROM [BD_SSOIPERC].[dbo].[Dispositivo]
     WHERE inDispositivo = @inDispositivo;
END
GO