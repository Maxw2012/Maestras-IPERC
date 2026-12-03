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
    public class BODispositivoEquipo
    {
        private readonly DBDispositivoEquipo _DBDispositivoEquipo;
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


        public BODispositivoEquipo()
        {
            _DBDispositivoEquipo = new DBDispositivoEquipo();
            errLista = new Collection<TOError>();
        }

        private static TOError DesdeErrorMap(int pCodigo)
        {
            var xLocal = ErrorMap.Obtener(pCodigo);
            return new TOError { Key = xLocal != null ? xLocal.Codigo : pCodigo, Descripcion = xLocal != null ? xLocal.Mensaje : string.Empty };
        }


        public int? InsertarDispositivoEquipo(DtoDispositivoEquipo pDto, string pUsuario)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            if (pDto == null)
            {
                _xError = "El objeto dispositivo-equipo no puede ser nulo.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            if (pDto.InDispositivo <= 0)
            {
                _xError = "Debe indicar un dispositivo válido.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            if (pDto.InEquipo <= 0)
            {
                _xError = "Debe indicar un equipo válido.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            if (pDto.DtFechaInicio == DateTime.MinValue)
            {
                _xError = "La fecha de inicio es obligatoria.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            if (pDto.DtFechaFinal.HasValue && pDto.DtFechaFinal.Value < pDto.DtFechaInicio)
            {
                _xError = "La fecha final no puede ser menor que la fecha de inicio.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            var xNuevoId = _DBDispositivoEquipo.InsertarDispositivoEquipo(pDto, pUsuario);

            if (!string.IsNullOrEmpty(_DBDispositivoEquipo.Error()))
            {
                _xError = _DBDispositivoEquipo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xNuevoId;
        }


        public bool ActualizarDispositivoEquipo(DtoDispositivoEquipo pDto, string pUsuario)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            if (pDto == null || pDto.InDispositivoEquipo <= 0)
            {
                _xError = "Debe indicar un registro dispositivo-equipo válido para actualizar.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            if (pDto.InDispositivo <= 0)
            {
                _xError = "Debe indicar un dispositivo válido.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            if (pDto.InEquipo <= 0)
            {
                _xError = "Debe indicar un equipo válido.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            if (pDto.DtFechaInicio == DateTime.MinValue)
            {
                _xError = "La fecha de inicio es obligatoria.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            if (pDto.DtFechaFinal.HasValue && pDto.DtFechaFinal.Value < pDto.DtFechaInicio)
            {
                _xError = "La fecha final no puede ser menor que la fecha de inicio.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            var xOk = _DBDispositivoEquipo.ActualizarDispositivoEquipo(pDto, pUsuario);

            if (!string.IsNullOrEmpty(_DBDispositivoEquipo.Error()))
            {
                _xError = _DBDispositivoEquipo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }
            else if (!xOk)
            {
                _xError = "No se encontró el registro dispositivo-equipo a actualizar.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xOk;
        }


        public bool EliminarDispositivoEquipo(int pInDispositivoEquipo, string pUsuario)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            if (pInDispositivoEquipo <= 0)
            {
                _xError = "Debe indicar un identificador de dispositivo-equipo válido.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            var xOk = _DBDispositivoEquipo.EliminarDispositivoEquipo(pInDispositivoEquipo, pUsuario);

            if (!string.IsNullOrEmpty(_DBDispositivoEquipo.Error()))
            {
                _xError = _DBDispositivoEquipo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }
            else if (!xOk)
            {
                _xError = "No se encontró el registro dispositivo-equipo a eliminar.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xOk;
        }


        public Collection<DtoDispositivoEquipo> ListarDispositivoEquipo(string pBuscar = null)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            var xLista = _DBDispositivoEquipo.ListarDispositivoEquipo(pBuscar);

            if (!string.IsNullOrEmpty(_DBDispositivoEquipo.Error()))
            {
                _xError = _DBDispositivoEquipo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xLista;
        }


        public DtoDispositivoEquipo ObtenerDispositivoEquipo(int pInDispositivoEquipo)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            DtoDispositivoEquipo xDto = null;

            if (pInDispositivoEquipo <= 0)
            {
                _xError = "Debe indicar un identificador de dispositivo-equipo válido.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            xDto = _DBDispositivoEquipo.ObtenerDispositivoEquipo(pInDispositivoEquipo);

            if (!string.IsNullOrEmpty(_DBDispositivoEquipo.Error()))
            {
                _xError = _DBDispositivoEquipo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }
            else if (xDto == null)
            {
                _xError = "No se encontró el registro dispositivo-equipo solicitado.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xDto;
        }
    }
}