USE [BD_SSOIPERC]
GO

CREATE OR ALTER PROCEDURE [dbo].[que_Clase_GetAll]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT inClase, vcClase, vcCodigoClase
      FROM [BD_Activos].[dbo].[AFClase]
     ORDER BY inClase;
END
GO

CREATE OR ALTER PROCEDURE [dbo].[que_Subclase_GetAll]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT inSubclase, inClase, vcSubclase, vcCodigoSubClase
      FROM [BD_Activos].[dbo].[AFSubclase]
     ORDER BY inSubclase;
END
GO

CREATE OR ALTER PROCEDURE [dbo].[que_Marca_GetAll]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT inMarca, vcMarca
      FROM [BD_Activos].[dbo].[AFMarca]
     ORDER BY inMarca;
END
GO

CREATE OR ALTER PROCEDURE [dbo].[que_Modelo_GetAll]
AS
BEGIN
    SET NOCOUNT ON;

    SELECT inModelo, vcModelo, inMarca, vcDescripcion
      FROM [BD_Activos].[dbo].[AFModelo]
     ORDER BY inModelo;
END
GO