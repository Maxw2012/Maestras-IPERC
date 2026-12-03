USE [BD_SSOIPERC]
GO

/* ============================================================
   CRUD - Tabla [BD_SSOIPERC].[dbo].[DispositivoEquipo]
   PK: inDispositivoEquipo (IDENTITY)
   FK: inDispositivo -> Dispositivo, inEquipo -> AFActivoFijo (BD_Activos)
   ============================================================ */

-- ============================================================
-- INSERT
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[ins_DispositivoEquipo_Insert]
    @inDispositivo       INT,
    @inEquipo            INT,
    @inEstado            INT,
    @dtFechaInicio       DATETIME,
    @dtFechaFinal        DATETIME     = NULL,
    @vcUsuarioRegistro   VARCHAR(50)  = NULL,
    @inDispositivoEquipo INT OUTPUT
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO [BD_SSOIPERC].[dbo].[DispositivoEquipo]
    (
        inDispositivo, inEquipo, inEstado, dtFechaInicio, dtFechaFinal,
        vcUsuarioRegistro, dtFechaRegistro
    )
    VALUES
    (
        @inDispositivo, @inEquipo, @inEstado, @dtFechaInicio, @dtFechaFinal,
        @vcUsuarioRegistro, GETDATE()
    );

    SET @inDispositivoEquipo = CAST(SCOPE_IDENTITY() AS INT);

    RETURN @inDispositivoEquipo;
END
GO


-- ============================================================
-- UPDATE (sin SET NOCOUNT ON para que ExecuteNonQuery devuelva filas)
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[upd_DispositivoEquipo_Update]
    @inDispositivoEquipo      INT,
    @inDispositivo            INT,
    @inEquipo                 INT,
    @inEstado                 INT,
    @dtFechaInicio            DATETIME,
    @dtFechaFinal             DATETIME     = NULL,
    @vcUsuarioModificacion    VARCHAR(50)
AS
BEGIN
    UPDATE [BD_SSOIPERC].[dbo].[DispositivoEquipo]
       SET inDispositivo           = @inDispositivo,
           inEquipo                = @inEquipo,
           inEstado                = @inEstado,
           dtFechaInicio           = @dtFechaInicio,
           dtFechaFinal            = @dtFechaFinal,
           vcUsuarioModificacion   = @vcUsuarioModificacion,
           dtFechaModificacion     = GETDATE()
     WHERE inDispositivoEquipo     = @inDispositivoEquipo;
END
GO


-- ============================================================
-- DELETE (baja lógica: inEstado = 0 + cierre de asignación)
-- sin SET NOCOUNT ON
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[del_DispositivoEquipo_Delete]
    @inDispositivoEquipo      INT,
    @vcUsuarioModificacion    VARCHAR(50)
AS
BEGIN
    UPDATE [BD_SSOIPERC].[dbo].[DispositivoEquipo]
       SET inEstado               = 0,
           dtFechaFinal           = ISNULL(dtFechaFinal, GETDATE()),
           vcUsuarioModificacion  = @vcUsuarioModificacion,
           dtFechaModificacion    = GETDATE()
     WHERE inDispositivoEquipo    = @inDispositivoEquipo;
END
GO


-- ============================================================
-- GET ALL (con JOIN a Dispositivo y AFActivoFijo)
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[que_DispositivoEquipo_GetAll]
    @Buscar VARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT DE.inDispositivoEquipo,
           DE.inDispositivo,
           D.vcDispositivo,
           D.vcMAC,
           DE.inEquipo,
           A.vcActivoFijo,
           A.vcIdentificacion,
           A.vcCodigoActivoFijo,
           DE.inEstado,
           DE.dtFechaInicio,
           DE.dtFechaFinal,
           DE.vcUsuarioRegistro,
           DE.dtFechaRegistro,
           DE.vcUsuarioModificacion,
           DE.dtFechaModificacion
      FROM [BD_SSOIPERC].[dbo].[DispositivoEquipo] DE
      LEFT JOIN [BD_SSOIPERC].[dbo].[Dispositivo] D ON D.inDispositivo = DE.inDispositivo
      LEFT JOIN [BD_Activos].[dbo].[AFActivoFijo] A ON A.inActivoFijo  = DE.inEquipo
     WHERE (@Buscar IS NULL
            OR D.vcDispositivo       LIKE '%' + @Buscar + '%'
            OR D.vcMAC               LIKE '%' + @Buscar + '%'
            OR A.vcActivoFijo        LIKE '%' + @Buscar + '%'
            OR A.vcIdentificacion    LIKE '%' + @Buscar + '%'
            OR A.vcCodigoActivoFijo  LIKE '%' + @Buscar + '%')
     ORDER BY DE.inDispositivoEquipo DESC;
END
GO


-- ============================================================
-- GET BY ID (con JOIN a Dispositivo y AFActivoFijo)
-- ============================================================
CREATE OR ALTER PROCEDURE [dbo].[que_DispositivoEquipo_GetById]
    @inDispositivoEquipo INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT DE.inDispositivoEquipo,
           DE.inDispositivo,
           D.vcDispositivo,
           D.vcMAC,
           DE.inEquipo,
           A.vcActivoFijo,
           A.vcIdentificacion,
           A.vcCodigoActivoFijo,
           DE.inEstado,
           DE.dtFechaInicio,
           DE.dtFechaFinal,
           DE.vcUsuarioRegistro,
           DE.dtFechaRegistro,
           DE.vcUsuarioModificacion,
           DE.dtFechaModificacion
      FROM [BD_SSOIPERC].[dbo].[DispositivoEquipo] DE
      LEFT JOIN [BD_SSOIPERC].[dbo].[Dispositivo] D ON D.inDispositivo = DE.inDispositivo
      LEFT JOIN [BD_Activos].[dbo].[AFActivoFijo] A ON A.inActivoFijo  = DE.inEquipo
     WHERE DE.inDispositivoEquipo = @inDispositivoEquipo;
END
GO