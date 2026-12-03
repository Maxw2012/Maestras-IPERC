using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MCPMaestrasIperc.Libreria.TO.DTOs
{
    public class DtoEquipo
    {
        public int InActivoFijo { get; set; }
        public int InFamilia { get; set; }
        public string VcActivoFijo { get; set; }
        public string VcIdentificacion { get; set; }
        public string VcCodigoActivoFijo { get; set; }
        public int? InMarca { get; set; }
        public int? InModelo { get; set; }
        public string VcSerie { get; set; }
        public string VcObservacion { get; set; }
        public int? InProveedor { get; set; }
        public int? InResponsable { get; set; }
        public DateTime DtCreacion { get; set; }
        public string VcCrea { get; set; }
        public DateTime? DtModificacion { get; set; }
        public string VcModifica { get; set; }
        public int? InActivoPadre { get; set; }
        public int? InOperativo { get; set; }
        public int? InPropietario { get; set; }
        public int? InContrato { get; set; }
        public int? InAnnoFabricacion { get; set; }
        public int? InEstado { get; set; }
        public DateTime? DtInicioOperacion { get; set; }
        public DateTime? DtBaja { get; set; }
        public int? InBaja { get; set; }
        public int? InPlanAnual { get; set; }
        public int? InSAPPM { get; set; }
        public string VcMarca { get; set; }
        public string VcModelo { get; set; }
        public string VcFamilia { get; set; }

    }
}