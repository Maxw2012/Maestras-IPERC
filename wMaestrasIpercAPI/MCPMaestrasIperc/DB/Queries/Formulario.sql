/****** Script for SelectTopNRows command from SSMS  ******/
CREATE OR ALTER PROCEDURE [dbo].[que_IpercContinuoFormulario_GetAll]
    @Operador   VARCHAR(100) = NULL,
    @Supervisor VARCHAR(100) = NULL,
    @Estado     VARCHAR(100) = NULL
AS
BEGIN
    SET NOCOUNT ON;

    SELECT TOP (1000)
           F.[inFormulario]
          ,F.[vcCodigoFormulario]
          ,CONCAT(O.vcPrimerNombre, ' ', O.vcApellidoPaterno) AS Operador
          ,CONCAT(P.vcPrimerNombre, ' ', P.vcApellidoPaterno) AS Supervisor
          ,A.vcActivoFijo
          ,F.[dtFechaRegistro]
          ,F.[dtFechaAprobacion]
          ,F.[dtFechaConfirmacion]
          ,F.[dtFechaFinalizacion]
          ,EST.vcNombreDetalle AS vcEstado
          ,MOT.vcNombreDetalle AS vcMotivoEliminacion
          ,F.[inMotivoEliminacion]
          ,F.[vcUsuarioRegistro]
      FROM [BD_SSOIPERC].[dbo].[IpercContinuoFormulario] F
      LEFT JOIN [BD_Personal].[dbo].[Personal] P  ON P.kInPersonal = F.inSupervisor
      LEFT JOIN [BD_Personal].[dbo].[Personal] O  ON O.kInPersonal = F.inOperador
      LEFT JOIN [BD_Activos].[dbo].[AFActivoFijo] A ON A.inActivoFijo = F.inEquipo
      LEFT JOIN [BD_SSOIPERC].[dbo].[IpercContinuoMaestroDetalle] EST ON EST.inMaestroDetalle = F.inEstado
      LEFT JOIN [BD_SSOIPERC].[dbo].[IpercContinuoMaestroDetalle] MOT ON MOT.inMaestroDetalle = F.inMotivoEliminacion
     WHERE (@Operador IS NULL
            OR CONCAT(O.vcPrimerNombre, ' ', O.vcApellidoPaterno) LIKE '%' + @Operador + '%')
       AND (@Supervisor IS NULL
            OR CONCAT(P.vcPrimerNombre, ' ', P.vcApellidoPaterno) LIKE '%' + @Supervisor + '%')
       AND (@Estado IS NULL
            OR EST.vcNombreDetalle LIKE '%' + @Estado + '%')
     ORDER BY F.[dtFechaRegistro] DESC;
END
GO
