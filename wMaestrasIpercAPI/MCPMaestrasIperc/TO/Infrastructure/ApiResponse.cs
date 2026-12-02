using System;
using System.Collections.ObjectModel;
using Chinalco.Shared;
using Newtonsoft.Json;

namespace MCPMaestrasIperc.Librerias.TO.Infrastructure
{
    /// <summary>
    /// Envoltorio estándar para respuestas de API, siguiendo LITERALMENTE la plantilla
    /// "DTOs de Infraestructura y Respuesta de API" de references/04-to-dto.md del skill
    /// net-creacion-api-mcp (líneas 104-195), con UNA desviación documentada y decidida
    /// explícitamente por el usuario (Q-BACK-014/Q-BACK-015/Q-BACK-016, ver
    /// progress/questions_backend.md y docs/06-back_end/API_BUILD_CONTEXT.md):
    /// <c>Errors</c> es <see cref="Collection{T}"/> de <see cref="Chinalco.Shared.TOError"/>
    /// (no <c>Collection&lt;string&gt;</c> como en la plantilla literal), para poder combinar
    /// el shape "Enfoque Moderno/Paginado" de references/08-api-controllers.md (que exige
    /// <c>Collection&lt;TOError&gt;</c> en caso de error) con este envoltorio ApiResponse&lt;T&gt;.
    /// No existe en Chinalco.Shared (MCPShared.dll) ningún tipo ApiResponse/MetaDTO/Pagination*
    /// (confirmado por reflexión, Q-BACK-014) - es infraestructura propia de este proyecto.
    /// </summary>
    public class ApiResponse<T>
    {
        /// <summary>Indica si la operación se completó exitosamente.</summary>
        [JsonProperty("success")]
        public bool IsSuccessful { get; set; }

        /// <summary>Mensaje descriptivo de la operación (éxito o error general).</summary>
        [JsonProperty("message")]
        public string Message { get; set; }

        /// <summary>
        /// Lista de errores de negocio/validación (TOError real de Chinalco.Shared,
        /// Key/Descripcion) — vacía si IsSuccessful es true.
        /// </summary>
        [JsonProperty("errors")]
        public Collection<TOError> Errors { get; set; }

        /// <summary>Datos de la respuesta (null si hubo error de validación).</summary>
        [JsonProperty("data")]
        public T Data { get; set; }

        /// <summary>Metadatos adicionales (p. ej. paginación); se omite del JSON si es null.</summary>
        [JsonProperty("meta", NullValueHandling = NullValueHandling.Ignore)]
        public MetaDTO Meta { get; set; }

        /// <summary>
        /// Constructor obligatorio: inicializa todas las propiedades con valores por defecto seguros.
        /// </summary>
        public ApiResponse()
        {
            this.IsSuccessful = false;
            this.Message = string.Empty;
            this.Errors = new Collection<TOError>();
        }
    }

    /// <summary>
    /// Metadatos de la respuesta (por ahora solo información de paginación).
    /// </summary>
    public class MetaDTO
    {
        /// <summary>Información de paginación de la respuesta (null si el endpoint no pagina).</summary>
        [JsonProperty("pagination")]
        public PaginationResponseDTO Pagination { get; set; }
    }

    /// <summary>
    /// Parámetros estándar de paginación para solicitudes de listados/consultas.
    /// </summary>
    public class PaginationRequestDTO
    {
        /// <summary>Número de página solicitado (1-based).</summary>
        [JsonProperty("page")]
        public int PageNumber { get; set; }

        /// <summary>Cantidad de registros por página.</summary>
        [JsonProperty("limit")]
        public int PageSize { get; set; }

        /// <summary>
        /// Constructor obligatorio: valores por defecto de paginación (página 1, 10 registros).
        /// </summary>
        public PaginationRequestDTO()
        {
            this.PageNumber = 1;
            this.PageSize = 10;
        }
    }

    /// <summary>
    /// Respuesta estandarizada con información de paginación (usada dentro de MetaDTO).
    /// </summary>
    public class PaginationResponseDTO
    {
        /// <summary>Número de página actual (1-based).</summary>
        [JsonProperty("page")]
        public int PageNumber { get; set; }

        /// <summary>Cantidad de registros por página.</summary>
        [JsonProperty("limit")]
        public int PageSize { get; set; }

        /// <summary>Total de registros encontrados (sin paginar).</summary>
        [JsonProperty("totalRegistros")]
        public int TotalCount { get; set; }

        /// <summary>
        /// Total de páginas calculado a partir de <see cref="TotalCount"/> y <see cref="PageSize"/>.
        /// Propiedad de solo lectura calculada (excepción permitida en DTOs de infraestructura,
        /// ver references/04-to-dto.md líneas 8 y 184-185).
        /// </summary>
        [JsonProperty("TotalPaginas")]
        public int TotalPages => this.PageSize > 0 ? (int)Math.Ceiling((double)this.TotalCount / this.PageSize) : 0;

        /// <summary>
        /// Constructor obligatorio: valores por defecto seguros.
        /// </summary>
        public PaginationResponseDTO()
        {
            this.TotalCount = 0;
            this.PageNumber = 1;
            this.PageSize = 10;
        }
    }
}
