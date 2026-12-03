using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MCPMaestrasIperc.Libreria.TO.DTOs
{
    public class DtoFamilia
    {
        public int InFamilia { get; set; }
        public int InSubclase { get; set; }
        public int InClase { get; set; }
        public string VcFamilia { get; set; }
        public string VcCodigoFamilia { get; set; }
        public DateTime DtCreacion { get; set; }
        public string VcCrea { get; set; }
        public DateTime? DtModificacion { get; set; }
        public string VcModifica { get; set; }
        public string VcClase { get; set; }
        public string VcSubclase { get; set; }
    }
}
