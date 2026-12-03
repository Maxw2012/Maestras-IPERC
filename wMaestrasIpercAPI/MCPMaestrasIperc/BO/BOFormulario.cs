using System;
using System.Collections.ObjectModel;
using Chinalco.Shared;
using MCPAsistencias.DB;
using MCPAsistencias.Libreria.TO.DTOs;
using TOError = Chinalco.Shared.TOError;

namespace MCPAsistencias.BO
{
    public class BOFormulario
    {
        private readonly DBFormulario _DBFormulario;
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


        public BOFormulario()
        {
            _DBFormulario = new DBFormulario();
            errLista = new Collection<TOError>();
        }


        public Collection<DtoFormulario> ListarFormularios(
            string pOperador = null,
            string pSupervisor = null,
            string pEstado = null)
        {
            errLista = new Collection<TOError>();
            _xError = string.Empty;

            var xLista = _DBFormulario.ListarFormularios(pOperador, pSupervisor, pEstado);

            if (!string.IsNullOrEmpty(_DBFormulario.Error()))
            {
                _xError = _DBFormulario.Error();
                errLista.Add(new TOError { Key = 0, Descripcion = _xError });
            }

            return xLista;
        }
    }
}