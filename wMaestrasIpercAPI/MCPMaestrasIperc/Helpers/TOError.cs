using System;

namespace MCPMaestrasIperc.Librerias.Helpers
{
    /// <summary>
    /// Representa un error de negocio o técnico acumulado por la capa BO para ser devuelto
    /// al cliente vía el controller. Contenedor puro (sin lógica), siguiendo el patrón
    /// documentado en references/06-bo-logica-negocio.md del skill net-creacion-api-mcp.
    /// </summary>
    public class TOError
    {
        /// <summary>Código interno del error (0 = error de negocio sin catálogo previo en ErrorMap).</summary>
        public int Codigo { get; set; }

        /// <summary>Mensaje descriptivo del error, apto para mostrar al usuario final.</summary>
        public string Mensaje { get; set; }

        /// <summary>
        /// Constructor obligatorio: inicializa las propiedades con valores por defecto seguros.
        /// </summary>
        public TOError()
        {
            this.Codigo = 0;
            this.Mensaje = string.Empty;
        }

        /// <summary>
        /// Construye un TOError explícito con código y mensaje conocidos.
        /// </summary>
        /// <param name="pCodigo">Código interno del error.</param>
        /// <param name="pMensaje">Mensaje descriptivo del error.</param>
        public TOError(int pCodigo, string pMensaje)
        {
            this.Codigo = pCodigo;
            this.Mensaje = pMensaje ?? string.Empty;
        }
    }
}
