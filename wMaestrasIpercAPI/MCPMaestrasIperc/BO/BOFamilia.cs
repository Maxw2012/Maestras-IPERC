using System;
using System.Collections.ObjectModel;
using System.Diagnostics;
using MCPMaestrasIperc.DB;
using MCPMaestrasIperc.Libreria.TO.DTOs;
using MCPMaestrasIperc.Librerias.Helpers;
using Newtonsoft.Json;
using TOError = Chinalco.Shared.TOError;

namespace MCPMaestrasIperc.BO
{
    public class BOFamilia
    {
        private readonly DBFamilia _DBFamilia;
        private string _xError = string.Empty;
        private Collection<TOError> errLista;


        public Collection<TOError> Errores()
        {
            return errLista;
        }


        public string Error()
        {
            return _xError;
        }


        public BOFamilia()
        {
            _DBFamilia = new DBFamilia();
            errLista = new Collection<TOError>();
        }

        private static TOError DesdeErrorMap(int pCodigo)
        {
            var xLocal = ErrorMap.Obtener(pCodigo);
            return new TOError { Key = xLocal != null ? xLocal.Codigo : pCodigo, Descripcion = xLocal != null ? xLocal.Mensaje : string.Empty };
        }


        public int? InsertarFamilia(DtoFamilia pDto, string pUsuario)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            if (pDto == null)
            {
                _xError = "El objeto familia no puede ser nulo.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            if (string.IsNullOrWhiteSpace(pDto.VcFamilia))
            {
                _xError = "El nombre de la familia es obligatorio.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            var xNuevoId = _DBFamilia.InsertarFamilia(pDto, pUsuario);

            if (!string.IsNullOrEmpty(_DBFamilia.Error()))
            {
                _xError = _DBFamilia.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xNuevoId;
        }


        public bool ActualizarFamilia(DtoFamilia pDto, string pUsuario)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            if (pDto == null || pDto.InFamilia <= 0)
            {
                _xError = "Debe indicar una familia válida para actualizar.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            if (string.IsNullOrWhiteSpace(pDto.VcFamilia))
            {
                _xError = "El nombre de la familia es obligatorio.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            var xOk = _DBFamilia.ActualizarFamilia(pDto, pUsuario);

            if (!string.IsNullOrEmpty(_DBFamilia.Error()))
            {
                _xError = _DBFamilia.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }
            else if (!xOk)
            {
                _xError = "No se encontró la familia a actualizar.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xOk;
        }


        public Collection<DtoFamilia> ListarFamilias(string pBuscar = null)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            var xLista = _DBFamilia.ListarFamilias(pBuscar);

            if (!string.IsNullOrEmpty(_DBFamilia.Error()))
            {
                _xError = _DBFamilia.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xLista;
        }


        public DtoFamilia ObtenerFamilia(int pInFamilia)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            DtoFamilia xDto = null;

            if (pInFamilia <= 0)
            {
                _xError = "Debe indicar un identificador de familia válido.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            xDto = _DBFamilia.ObtenerFamilia(pInFamilia);

            if (!string.IsNullOrEmpty(_DBFamilia.Error()))
            {
                _xError = _DBFamilia.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }
            else if (xDto == null)
            {
                _xError = "No se encontró la familia solicitada.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xDto;
        }
    }
}