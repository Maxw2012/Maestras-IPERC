using System;
using System.Collections.ObjectModel;
using Chinalco.Shared;
using MCPMaestrasIperc.DB;
using MCPMaestrasIperc.Libreria.TO.DTOs;
using TOError = Chinalco.Shared.TOError;

namespace MCPMaestrasIperc.BO
{
    public class BODispositivo
    {
        private readonly DBDispositivo _DBDispositivo;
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


        public BODispositivo()
        {
            _DBDispositivo = new DBDispositivo();
            errLista = new Collection<TOError>();
        }


        public int? InsertarDispositivo(DtoDispositivo pDto, string pUsuario)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            if (pDto == null)
            {
                _xError = "El objeto dispositivo no puede ser nulo.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            if (string.IsNullOrWhiteSpace(pDto.VcDispositivo))
            {
                _xError = "El nombre del dispositivo es obligatorio.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            var xNuevoId = _DBDispositivo.InsertarDispositivo(pDto, pUsuario);

            if (!string.IsNullOrEmpty(_DBDispositivo.Error()))
            {
                _xError = _DBDispositivo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xNuevoId;
        }


        public bool ActualizarDispositivo(DtoDispositivo pDto, string pUsuario)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            if (pDto == null || pDto.InDispositivo <= 0)
            {
                _xError = "Debe indicar un dispositivo válido para actualizar.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            if (string.IsNullOrWhiteSpace(pDto.VcDispositivo))
            {
                _xError = "El nombre del dispositivo es obligatorio.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            var xOk = _DBDispositivo.ActualizarDispositivo(pDto, pUsuario);

            if (!string.IsNullOrEmpty(_DBDispositivo.Error()))
            {
                _xError = _DBDispositivo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }
            else if (!xOk)
            {
                _xError = "No se encontró el dispositivo a actualizar.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xOk;
        }


        public bool EliminarDispositivo(int pInDispositivo, string pUsuario)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            if (pInDispositivo <= 0)
            {
                _xError = "Debe indicar un identificador de dispositivo válido.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return false;
            }

            var xOk = _DBDispositivo.EliminarDispositivo(pInDispositivo, pUsuario);

            if (!string.IsNullOrEmpty(_DBDispositivo.Error()))
            {
                _xError = _DBDispositivo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }
            else if (!xOk)
            {
                _xError = "No se encontró el dispositivo a eliminar.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xOk;
        }


        public Collection<DtoDispositivo> ListarDispositivos(string pBuscar = null)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            var xLista = _DBDispositivo.ListarDispositivos(pBuscar);

            if (!string.IsNullOrEmpty(_DBDispositivo.Error()))
            {
                _xError = _DBDispositivo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xLista;
        }


        public DtoDispositivo ObtenerDispositivo(int pInDispositivo)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            DtoDispositivo xDto = null;

            if (pInDispositivo <= 0)
            {
                _xError = "Debe indicar un identificador de dispositivo válido.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
                return null;
            }

            xDto = _DBDispositivo.ObtenerDispositivo(pInDispositivo);

            if (!string.IsNullOrEmpty(_DBDispositivo.Error()))
            {
                _xError = _DBDispositivo.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }
            else if (xDto == null)
            {
                _xError = "No se encontró el dispositivo solicitado.";
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xDto;
        }
    }
}