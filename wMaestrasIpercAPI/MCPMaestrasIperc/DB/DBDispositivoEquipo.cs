using System;
using System.Collections.ObjectModel;
using System.Data;
using System.Data.SqlClient;
using Chinalco.Shared;
using MCPMaestrasIperc.Libreria.TO.DTOs;

namespace MCPMaestrasIperc.DB
{
    internal class DBDispositivoEquipo
    {
        private string _xError = string.Empty;

        public string Error()
        {
            return _xError;
        }


        public int? InsertarDispositivoEquipo(DtoDispositivoEquipo pDto, string pUsuario)
        {
            _xError = string.Empty;
            int? xNuevoId = null;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "ins_DispositivoEquipo_Insert";
                oCmC.Connection = oCn.AbrirModoEscritura();

                oCmC.Parameters.Add("@inDispositivo", SqlDbType.Int).Value = pDto.InDispositivo;
                oCmC.Parameters.Add("@inEquipo", SqlDbType.Int).Value = pDto.InEquipo;
                oCmC.Parameters.Add("@inEstado", SqlDbType.Int).Value = pDto.InEstado;
                oCmC.Parameters.Add("@dtFechaInicio", SqlDbType.DateTime).Value = pDto.DtFechaInicio;
                oCmC.Parameters.Add("@dtFechaFinal", SqlDbType.DateTime).Value =
                    pDto.DtFechaFinal.HasValue ? (object)pDto.DtFechaFinal.Value : DBNull.Value;
                oCmC.Parameters.Add("@vcUsuarioRegistro", SqlDbType.VarChar, 50).Value =
                    string.IsNullOrWhiteSpace(pUsuario) ? (object)DBNull.Value : pUsuario;

                var oParamOut = oCmC.Parameters.Add("@inDispositivoEquipo", SqlDbType.Int);
                oParamOut.Direction = ParameterDirection.Output;

                oCmC.ExecuteNonQuery();

                if (oParamOut.Value != null && oParamOut.Value != DBNull.Value)
                    xNuevoId = Convert.ToInt32(oParamOut.Value);
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBDispositivoEquipo.InsertarDispositivoEquipo", ex);
            }
            finally
            {
                oCmC.Parameters.Clear();
                oCmC.Dispose();
                oCn.Dispose();
            }

            return xNuevoId;
        }


        public bool ActualizarDispositivoEquipo(DtoDispositivoEquipo pDto, string pUsuario)
        {
            _xError = string.Empty;
            bool xOk = false;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "upd_DispositivoEquipo_Update";
                oCmC.Connection = oCn.AbrirModoEscritura();

                oCmC.Parameters.Add("@inDispositivoEquipo", SqlDbType.Int).Value = pDto.InDispositivoEquipo;
                oCmC.Parameters.Add("@inDispositivo", SqlDbType.Int).Value = pDto.InDispositivo;
                oCmC.Parameters.Add("@inEquipo", SqlDbType.Int).Value = pDto.InEquipo;
                oCmC.Parameters.Add("@inEstado", SqlDbType.Int).Value = pDto.InEstado;
                oCmC.Parameters.Add("@dtFechaInicio", SqlDbType.DateTime).Value = pDto.DtFechaInicio;
                oCmC.Parameters.Add("@dtFechaFinal", SqlDbType.DateTime).Value =
                    pDto.DtFechaFinal.HasValue ? (object)pDto.DtFechaFinal.Value : DBNull.Value;
                oCmC.Parameters.Add("@vcUsuarioModificacion", SqlDbType.VarChar, 50).Value =
                    string.IsNullOrWhiteSpace(pUsuario) ? (object)DBNull.Value : pUsuario;

                int xFilas = oCmC.ExecuteNonQuery();
                xOk = xFilas > 0;
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBDispositivoEquipo.ActualizarDispositivoEquipo", ex);
            }
            finally
            {
                oCmC.Parameters.Clear();
                oCmC.Dispose();
                oCn.Dispose();
            }

            return xOk;
        }


        public bool EliminarDispositivoEquipo(int pInDispositivoEquipo, string pUsuario)
        {
            _xError = string.Empty;
            bool xOk = false;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "del_DispositivoEquipo_Delete";
                oCmC.Connection = oCn.AbrirModoEscritura();

                oCmC.Parameters.Add("@inDispositivoEquipo", SqlDbType.Int).Value = pInDispositivoEquipo;
                oCmC.Parameters.Add("@vcUsuarioModificacion", SqlDbType.VarChar, 50).Value =
                    string.IsNullOrWhiteSpace(pUsuario) ? (object)DBNull.Value : pUsuario;

                int xFilas = oCmC.ExecuteNonQuery();
                xOk = xFilas > 0;
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBDispositivoEquipo.EliminarDispositivoEquipo", ex);
            }
            finally
            {
                oCmC.Parameters.Clear();
                oCmC.Dispose();
                oCn.Dispose();
            }

            return xOk;
        }


        public Collection<DtoDispositivoEquipo> ListarDispositivoEquipo(string pBuscar = null)
        {
            _xError = string.Empty;
            var xLista = new Collection<DtoDispositivoEquipo>();
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();
            SqlDataReader oSqlR = null;

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "que_DispositivoEquipo_GetAll";
                oCmC.Connection = oCn.AbrirModoLectura();

                oCmC.Parameters.Add("@Buscar", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pBuscar) ? (object)DBNull.Value : pBuscar;

                oSqlR = oCmC.ExecuteReader();

                while (oSqlR.Read())
                {
                    xLista.Add(MapearDispositivoEquipo(oSqlR));
                }
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBDispositivoEquipo.ListarDispositivoEquipo", ex);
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


        public DtoDispositivoEquipo ObtenerDispositivoEquipo(int pInDispositivoEquipo)
        {
            _xError = string.Empty;
            DtoDispositivoEquipo xDto = null;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();
            SqlDataReader oSqlR = null;

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "que_DispositivoEquipo_GetById";
                oCmC.Connection = oCn.AbrirModoLectura();

                oCmC.Parameters.Add("@inDispositivoEquipo", SqlDbType.Int).Value = pInDispositivoEquipo;

                oSqlR = oCmC.ExecuteReader();

                if (oSqlR.Read())
                {
                    xDto = MapearDispositivoEquipo(oSqlR);
                }
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBDispositivoEquipo.ObtenerDispositivoEquipo", ex);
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

            return xDto;
        }


        private DtoDispositivoEquipo MapearDispositivoEquipo(SqlDataReader oSqlR)
        {
            return new DtoDispositivoEquipo
            {
                InDispositivoEquipo = oSqlR["inDispositivoEquipo"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inDispositivoEquipo"]),
                InDispositivo = oSqlR["inDispositivo"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inDispositivo"]),
                VcDispositivo = oSqlR["vcDispositivo"] == DBNull.Value ? string.Empty : oSqlR["vcDispositivo"].ToString(),
                VcMAC = oSqlR["vcMAC"] == DBNull.Value ? string.Empty : oSqlR["vcMAC"].ToString(),
                InEquipo = oSqlR["inEquipo"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inEquipo"]),
                VcActivoFijo = oSqlR["vcActivoFijo"] == DBNull.Value ? string.Empty : oSqlR["vcActivoFijo"].ToString(),
                VcIdentificacion = oSqlR["vcIdentificacion"] == DBNull.Value ? string.Empty : oSqlR["vcIdentificacion"].ToString(),
                VcCodigoActivoFijo = oSqlR["vcCodigoActivoFijo"] == DBNull.Value ? string.Empty : oSqlR["vcCodigoActivoFijo"].ToString(),
                InEstado = oSqlR["inEstado"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inEstado"]),
                DtFechaInicio = oSqlR["dtFechaInicio"] == DBNull.Value ? DateTime.MinValue : Convert.ToDateTime(oSqlR["dtFechaInicio"]),
                DtFechaFinal = oSqlR["dtFechaFinal"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(oSqlR["dtFechaFinal"]),
                VcUsuarioRegistro = oSqlR["vcUsuarioRegistro"] == DBNull.Value ? string.Empty : oSqlR["vcUsuarioRegistro"].ToString(),
                DtFechaRegistro = oSqlR["dtFechaRegistro"] == DBNull.Value ? DateTime.MinValue : Convert.ToDateTime(oSqlR["dtFechaRegistro"]),
                VcUsuarioModificacion = oSqlR["vcUsuarioModificacion"] == DBNull.Value ? string.Empty : oSqlR["vcUsuarioModificacion"].ToString(),
                DtFechaModificacion = oSqlR["dtFechaModificacion"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(oSqlR["dtFechaModificacion"])
            };
        }
    }
}