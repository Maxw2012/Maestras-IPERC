using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MCPMaestrasIperc.Libreria.TO.DTOs
{
    public class DtoDispositivo
    {
        public int InDispositivo { get; set; }
        public string VcDispositivo { get; set; }
        public string VcMarca { get; set; }
        public string VcMAC { get; set; }
        public int? InEstado { get; set; }
        public string VcUsuarioRegistro { get; set; }
        public DateTime DtFechaRegistro { get; set; }
        public string VcUsuarioModificacion { get; set; }
        public DateTime? DtFechaModificacion { get; set; }
    }
}