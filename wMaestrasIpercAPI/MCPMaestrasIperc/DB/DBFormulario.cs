using System;
using System.Collections.ObjectModel;
using System.Data;
using System.Data.SqlClient;
using Chinalco.Shared;
using MCPAsistencias.Libreria.TO.DTOs;
using MCPMaestrasIperc.DB;

namespace MCPAsistencias.DB
{
    internal class DBFormulario
    {
        private string _xError = string.Empty;

        public string Error()
        {
            return _xError;
        }


        public Collection<DtoFormulario> ListarFormularios(
            string pOperador = null,
            string pSupervisor = null,
            string pEstado = null)
        {
            _xError = string.Empty;
            var xLista = new Collection<DtoFormulario>();
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();
            SqlDataReader oSqlR = null;

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "que_IpercContinuoFormulario_GetAll";
                oCmC.Connection = oCn.AbrirModoLectura();

                oCmC.Parameters.Add("@Operador", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pOperador) ? (object)DBNull.Value : pOperador;
                oCmC.Parameters.Add("@Supervisor", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pSupervisor) ? (object)DBNull.Value : pSupervisor;
                oCmC.Parameters.Add("@Estado", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pEstado) ? (object)DBNull.Value : pEstado;

                oSqlR = oCmC.ExecuteReader();

                while (oSqlR.Read())
                {
                    xLista.Add(MapearFormulario(oSqlR));
                }
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPAsistencias", "DBFormulario.ListarFormularios", ex);
            }
            finally
            {
                if (oSqlR != null)
                {
                    if (!oSqlR.IsClosed) oSqlR.Close();
                    oSqlR.Dispose();
                }

                oCmC.Parameters.Clear();
                oCmC.Dispose();
                oCn.Dispose();
            }

            return xLista;
        }


        private DtoFormulario MapearFormulario(SqlDataReader oSqlR)
        {
            return new DtoFormulario
            {
                InFormulario = oSqlR["inFormulario"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inFormulario"]),
                VcCodigoFormulario = oSqlR["vcCodigoFormulario"] == DBNull.Value ? string.Empty : oSqlR["vcCodigoFormulario"].ToString(),
                Operador = oSqlR["Operador"] == DBNull.Value ? string.Empty : oSqlR["Operador"].ToString(),
                Supervisor = oSqlR["Supervisor"] == DBNull.Value ? string.Empty : oSqlR["Supervisor"].ToString(),
                VcActivoFijo = oSqlR["vcActivoFijo"] == DBNull.Value ? string.Empty : oSqlR["vcActivoFijo"].ToString(),
                DtFechaRegistro = oSqlR["dtFechaRegistro"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(oSqlR["dtFechaRegistro"]),
                DtFechaAprobacion = oSqlR["dtFechaAprobacion"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(oSqlR["dtFechaAprobacion"]),
                DtFechaConfirmacion = oSqlR["dtFechaConfirmacion"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(oSqlR["dtFechaConfirmacion"]),
                DtFechaFinalizacion = oSqlR["dtFechaFinalizacion"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(oSqlR["dtFechaFinalizacion"]),
                VcEstado = oSqlR["vcEstado"] == DBNull.Value ? string.Empty : oSqlR["vcEstado"].ToString(),
                VcMotivoEliminacion = oSqlR["vcMotivoEliminacion"] == DBNull.Value ? string.Empty : oSqlR["vcMotivoEliminacion"].ToString(),
                InMotivoEliminacion = oSqlR["inMotivoEliminacion"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inMotivoEliminacion"]),
                VcUsuarioRegistro = oSqlR["vcUsuarioRegistro"] == DBNull.Value ? string.Empty : oSqlR["vcUsuarioRegistro"].ToString()
            };
        }
    }
}