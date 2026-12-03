using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MCPMaestrasIperc.Libreria.TO.DTOs
{
    public class DtoDispositivoEquipo
    {
        public int InDispositivoEquipo { get; set; }
        public int InDispositivo { get; set; }
        public string VcDispositivo { get; set; }
        public string VcMAC { get; set; }
        public int InEquipo { get; set; }
        public string VcActivoFijo { get; set; }
        public string VcIdentificacion { get; set; }
        public string VcCodigoActivoFijo { get; set; }
        public int InEstado { get; set; }
        public DateTime DtFechaInicio { get; set; }
        public DateTime? DtFechaFinal { get; set; }
        public string VcUsuarioRegistro { get; set; }
        public DateTime DtFechaRegistro { get; set; }
        public string VcUsuarioModificacion { get; set; }
        public DateTime? DtFechaModificacion { get; set; }
    }
}