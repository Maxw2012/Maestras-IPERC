using System.Collections.Generic;

namespace MCPMaestrasIperc.Librerias.Helpers
{
    /// <summary>
    /// Catálogo estático de errores de negocio predefinidos, reutilizable por cualquier BO del
    /// proyecto, siguiendo references/07-helpers.md del skill net-creacion-api-mcp. Antes de
    /// instanciar un TOError inline en un BO nuevo, revisar primero si el error ya existe aquí.
    /// Se inicia vacío/con los códigos genéricos base: el dominio REAreaRelacionada no tenía
    /// errores de negocio predefinidos previos a esta migración (dominio nuevo en este catálogo).
    /// </summary>
    public static class ErrorMap
    {
        /// <summary>Código genérico: cuerpo de la solicitud nulo o vacío.</summary>
        public const int CuerpoSolicitudObligatorio = 1001;

        /// <summary>Código genérico: identificador obligatorio no enviado o menor/igual a 0.</summary>
        public const int IdentificadorObligatorio = 1002;

        /// <summary>Código genérico: campo de texto obligatorio no enviado o vacío.</summary>
        public const int CampoTextoObligatorio = 1003;

        /// <summary>Catálogo de errores predefinidos, indexado por código.</summary>
        public static readonly Dictionary<int, TOError> Catalogo = new Dictionary<int, TOError>
        {
            { CuerpoSolicitudObligatorio, new TOError(CuerpoSolicitudObligatorio, "El cuerpo de la solicitud es obligatorio.") },
            { IdentificadorObligatorio, new TOError(IdentificadorObligatorio, "El identificador es obligatorio y debe ser mayor a 0.") },
            { CampoTextoObligatorio, new TOError(CampoTextoObligatorio, "El campo de texto es obligatorio.") },
        };

        /// <summary>
        /// Obtiene una copia nueva del TOError predefinido para el código dado, para evitar que
        /// distintos llamadores muten la misma instancia compartida del catálogo.
        /// </summary>
        /// <param name="pCodigo">Código de error a buscar en el catálogo.</param>
        /// <returns>Nueva instancia de TOError con el mismo código/mensaje; null si el código no existe.</returns>
        public static TOError Obtener(int pCodigo)
        {
            TOError xOriginal;
            if (!Catalogo.TryGetValue(pCodigo, out xOriginal)) return null;
            return new TOError(xOriginal.Codigo, xOriginal.Mensaje);
        }
    }
}
