using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MCPAsistencias.Libreria.TO.DTOs
{
    public class DtoFormulario
    {
        public int InFormulario { get; set; }
        public string VcCodigoFormulario { get; set; }
        public string Operador { get; set; }
        public string Supervisor { get; set; }
        public string VcActivoFijo { get; set; }
        public DateTime? DtFechaRegistro { get; set; }
        public DateTime? DtFechaAprobacion { get; set; }
        public DateTime? DtFechaConfirmacion { get; set; }
        public DateTime? DtFechaFinalizacion { get; set; }
        public string VcEstado { get; set; }
        public string VcMotivoEliminacion { get; set; }
        public int? InMotivoEliminacion { get; set; }
        public string VcUsuarioRegistro { get; set; }
    }
}