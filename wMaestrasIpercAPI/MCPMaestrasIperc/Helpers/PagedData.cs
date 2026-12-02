using System.Collections.ObjectModel;

namespace MCPMaestrasIperc.Librerias.Helpers
{
    /// <summary>
    /// Contenedor genérico de resultados paginados, reutilizable por cualquier BO/Controller del
    /// proyecto que exponga un listado con paginación real (OFFSET/FETCH en el SP), siguiendo
    /// references/07-helpers.md del skill net-creacion-api-mcp. Primer uso real en este proyecto:
    /// REReclamo.Consultar (que_REReclamo_Consultar), primer SP paginado del backend legado.
    /// </summary>
    /// <typeparam name="T">Tipo de DTO de fila individual contenido en Items.</typeparam>
    public class PagedData<T>
    {
        /// <summary>Filas de la página actual (o el listado completo en modo sin paginar). Nunca null.</summary>
        public Collection<T> Items { get; set; }

        /// <summary>Número de página actual (1-based). En modo sin paginar se fija en 1.</summary>
        public int PageNumber { get; set; }

        /// <summary>Tamaño de página solicitado. En modo sin paginar se fija en Items.Count.</summary>
        public int PageSize { get; set; }

        /// <summary>Total de registros que cumplen el filtro (sin considerar paginación).</summary>
        public int TotalRecords { get; set; }

        /// <summary>
        /// Total de páginas calculado a partir de TotalRecords/PageSize. Valida PageSize &gt; 0 antes
        /// de dividir para evitar una división por cero (p. ej. si TotalRecords o PageSize llegan en 0).
        /// </summary>
        public int TotalPages { get; set; }

        /// <summary>
        /// Constructor obligatorio: inicializa todas las propiedades con valores por defecto seguros
        /// (Items nunca null, resto de propiedades numéricas en 0).
        /// </summary>
        public PagedData()
        {
            this.Items = new Collection<T>();
            this.PageNumber = 0;
            this.PageSize = 0;
            this.TotalRecords = 0;
            this.TotalPages = 0;
        }

        /// <summary>
        /// Calcula y asigna TotalPages a partir de TotalRecords y PageSize ya establecidos.
        /// Si PageSize es menor o igual a 0, fija TotalPages en 1 para evitar división por cero
        /// (caso típico: modo sin paginar, donde PageSize = Items.Count puede ser 0 si no hay filas).
        /// </summary>
        public void CalcularTotalPages()
        {
            if (this.PageSize <= 0)
            {
                this.TotalPages = this.TotalRecords > 0 ? 1 : 0;
                return;
            }
            this.TotalPages = (this.TotalRecords + this.PageSize - 1) / this.PageSize;
        }
    }
}
