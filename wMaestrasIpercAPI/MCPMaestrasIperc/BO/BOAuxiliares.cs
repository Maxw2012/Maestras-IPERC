using System;
using System.Collections.ObjectModel;
using Chinalco.Shared;
using MCPMaestrasIperc.DB;
using MCPMaestrasIperc.Librerias.TO.DTOs;
using TOError = Chinalco.Shared.TOError;

namespace MCPAsistencias.BO
{
    public class BOAuxiliares
    {
        private readonly DBAuxiliares _DBAuxiliares;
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


        public BOAuxiliares()
        {
            _DBAuxiliares = new DBAuxiliares();
            errLista = new Collection<TOError>();
        }


        public Collection<DtoClase> ListarClases()
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            var xLista = _DBAuxiliares.ListarClases();

            if (!string.IsNullOrEmpty(_DBAuxiliares.Error()))
            {
                _xError = _DBAuxiliares.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xLista;
        }


        public Collection<DtoSubclase> ListarSubclases()
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            var xLista = _DBAuxiliares.ListarSubclases();

            if (!string.IsNullOrEmpty(_DBAuxiliares.Error()))
            {
                _xError = _DBAuxiliares.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xLista;
        }


        public Collection<DtoMarca> ListarMarcas()
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            var xLista = _DBAuxiliares.ListarMarcas();

            if (!string.IsNullOrEmpty(_DBAuxiliares.Error()))
            {
                _xError = _DBAuxiliares.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xLista;
        }


        public Collection<DtoModelo> ListarModelos()
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            var xLista = _DBAuxiliares.ListarModelos();

            if (!string.IsNullOrEmpty(_DBAuxiliares.Error()))
            {
                _xError = _DBAuxiliares.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xLista;
        }
    }
}