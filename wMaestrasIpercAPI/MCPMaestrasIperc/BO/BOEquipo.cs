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
    public class BOEquipo
    {
        private readonly DBEquipo _DBEquipo;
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


        public BOEquipo()
        {
            _DBEquipo = new DBEquipo();
            errLista = new Collection<TOError>();
        }

        private static TOError DesdeErrorMap(int pCodigo)
        {
            var xLocal = ErrorMap.Obtener(pCodigo);
            return new TOError { Key = xLocal != null ? xLocal.Codigo : pCodigo, Descripcion = xLocal != null ? xLocal.Mensaje : string.Empty };
        }


        public int? InsertarEquipo(DtoEquipo pDto, string pUsuario)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            if (pDto == null)
            {
                _xError = "El objeto equipo no puede ser nulo.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            if (pDto.InFamilia <= 0)
            {
                _xError = "Debe indicar una familia válida.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            if (string.IsNullOrWhiteSpace(pDto.VcActivoFijo))
            {
                _xError = "El nombre del activo fijo es obligatorio.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            if (!string.IsNullOrWhiteSpace(pDto.VcIdentificacion) && pDto.VcIdentificacion.Length > 20)
            {
                _xError = "La identificación no puede superar los 20 caracteres.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            var xNuevoId = _DBEquipo.InsertarEquipo(pDto, pUsuario);

            if (!string.IsNullOrEmpty(_DBEquipo.Error()))
            {
                _xError = _DBEquipo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xNuevoId;
        }


        public bool ActualizarEquipo(DtoEquipo pDto, string pUsuario)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            if (pDto == null || pDto.InActivoFijo <= 0)
            {
                _xError = "Debe indicar un equipo válido para actualizar.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            if (pDto.InFamilia <= 0)
            {
                _xError = "Debe indicar una familia válida.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            if (string.IsNullOrWhiteSpace(pDto.VcActivoFijo))
            {
                _xError = "El nombre del activo fijo es obligatorio.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            var xOk = _DBEquipo.ActualizarEquipo(pDto, pUsuario);

            if (!string.IsNullOrEmpty(_DBEquipo.Error()))
            {
                _xError = _DBEquipo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }
            else if (!xOk)
            {
                _xError = "No se encontró el equipo a actualizar.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xOk;
        }


        public Collection<DtoEquipo> ListarEquipos(string pBuscar = null)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            var xLista = _DBEquipo.ListarEquipos(pBuscar);

            if (!string.IsNullOrEmpty(_DBEquipo.Error()))
            {
                _xError = _DBEquipo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xLista;
        }


        public DtoEquipo ObtenerEquipo(int pInActivoFijo)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            DtoEquipo xDto = null;

            if (pInActivoFijo <= 0)
            {
                _xError = "Debe indicar un identificador de equipo válido.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            xDto = _DBEquipo.ObtenerEquipo(pInActivoFijo);

            if (!string.IsNullOrEmpty(_DBEquipo.Error()))
            {
                _xError = _DBEquipo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }
            else if (xDto == null)
            {
                _xError = "No se encontró el equipo solicitado.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xDto;
        }
    }
}