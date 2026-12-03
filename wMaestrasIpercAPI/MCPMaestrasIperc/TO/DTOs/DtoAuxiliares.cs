using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace MCPMaestrasIperc.Librerias.TO.DTOs
{
    public class DtoClase
    {
        public int InClase { get; set; }
        public string VcClase { get; set; }
        public string VcCodigoClase { get; set; }
    }

    public class DtoSubclase
    {
        public int InSubclase { get; set; }
        public int InClase { get; set; }
        public string VcSubclase { get; set; }
        public string VcCodigoSubClase { get; set; }
    }

    public class DtoMarca
    {
        public int InMarca { get; set; }
        public string VcMarca { get; set; }
    }

    public class DtoModelo
    {
        public int InModelo { get; set; }
        public string VcModelo { get; set; }
        public int InMarca { get; set; }
        public string VcDescripcion { get; set; }
    }
}