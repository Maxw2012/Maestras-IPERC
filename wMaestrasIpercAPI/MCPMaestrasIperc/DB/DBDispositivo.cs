using System;
using System.Collections.ObjectModel;
using System.Data;
using System.Data.SqlClient;
using Chinalco.Shared;
using MCPMaestrasIperc.DB;
using MCPMaestrasIperc.Libreria.TO.DTOs;

namespace MCPMaestrasIperc.DB
{
    internal class DBDispositivo
    {
        private string _xError = string.Empty;

        public string Error()
        {
            return _xError;
        }


        public int? InsertarDispositivo(DtoDispositivo pDto, string pUsuario)
        {
            _xError = string.Empty;
            int? xNuevoId = null;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "ins_Dispositivo_Insert";
                oCmC.Connection = oCn.AbrirModoEscritura();

                oCmC.Parameters.Add("@vcDispositivo", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pDto.VcDispositivo) ? (object)DBNull.Value : pDto.VcDispositivo;
                oCmC.Parameters.Add("@vcMarca", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pDto.VcMarca) ? (object)DBNull.Value : pDto.VcMarca;
                oCmC.Parameters.Add("@vcMAC", SqlDbType.VarChar, 50).Value =
                    string.IsNullOrWhiteSpace(pDto.VcMAC) ? (object)DBNull.Value : pDto.VcMAC;
                oCmC.Parameters.Add("@inEstado", SqlDbType.Int).Value =
                    pDto.InEstado.HasValue ? (object)pDto.InEstado.Value : DBNull.Value;
                oCmC.Parameters.Add("@vcUsuarioRegistro", SqlDbType.VarChar, 50).Value =
                    string.IsNullOrWhiteSpace(pUsuario) ? (object)DBNull.Value : pUsuario;

                var oParamOut = oCmC.Parameters.Add("@inDispositivo", SqlDbType.Int);
                oParamOut.Direction = ParameterDirection.Output;

                oCmC.ExecuteNonQuery();

                if (oParamOut.Value != null && oParamOut.Value != DBNull.Value)
                    xNuevoId = Convert.ToInt32(oParamOut.Value);
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPAsistencias", "DBDispositivo.InsertarDispositivo", ex);
            }
            finally
            {
                oCmC.Parameters.Clear();
                oCmC.Dispose();
                oCn.Dispose();
            }

            return xNuevoId;
        }


        public bool ActualizarDispositivo(DtoDispositivo pDto, string pUsuario)
        {
            _xError = string.Empty;
            bool xOk = false;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "upd_Dispositivo_Update";
                oCmC.Connection = oCn.AbrirModoEscritura();

                oCmC.Parameters.Add("@inDispositivo", SqlDbType.Int).Value = pDto.InDispositivo;
                oCmC.Parameters.Add("@vcDispositivo", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pDto.VcDispositivo) ? (object)DBNull.Value : pDto.VcDispositivo;
                oCmC.Parameters.Add("@vcMarca", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pDto.VcMarca) ? (object)DBNull.Value : pDto.VcMarca;
                oCmC.Parameters.Add("@vcMAC", SqlDbType.VarChar, 50).Value =
                    string.IsNullOrWhiteSpace(pDto.VcMAC) ? (object)DBNull.Value : pDto.VcMAC;
                oCmC.Parameters.Add("@inEstado", SqlDbType.Int).Value =
                    pDto.InEstado.HasValue ? (object)pDto.InEstado.Value : DBNull.Value;
                oCmC.Parameters.Add("@vcUsuarioModificacion", SqlDbType.VarChar, 50).Value =
                    string.IsNullOrWhiteSpace(pUsuario) ? (object)DBNull.Value : pUsuario;

                int xFilas = oCmC.ExecuteNonQuery();
                xOk = xFilas > 0;
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPAsistencias", "DBDispositivo.ActualizarDispositivo", ex);
            }
            finally
            {
                oCmC.Parameters.Clear();
                oCmC.Dispose();
                oCn.Dispose();
            }

            return xOk;
        }


        public bool EliminarDispositivo(int pInDispositivo, string pUsuario)
        {
            _xError = string.Empty;
            bool xOk = false;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "del_Dispositivo_Delete";
                oCmC.Connection = oCn.AbrirModoEscritura();

                oCmC.Parameters.Add("@inDispositivo", SqlDbType.Int).Value = pInDispositivo;
                oCmC.Parameters.Add("@vcUsuarioModificacion", SqlDbType.VarChar, 50).Value =
                    string.IsNullOrWhiteSpace(pUsuario) ? (object)DBNull.Value : pUsuario;

                int xFilas = oCmC.ExecuteNonQuery();
                xOk = xFilas > 0;
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPAsistencias", "DBDispositivo.EliminarDispositivo", ex);
            }
            finally
            {
                oCmC.Parameters.Clear();
                oCmC.Dispose();
                oCn.Dispose();
            }

            return xOk;
        }


        public Collection<DtoDispositivo> ListarDispositivos(string pBuscar = null)
        {
            _xError = string.Empty;
            var xLista = new Collection<DtoDispositivo>();
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();
            SqlDataReader oSqlR = null;

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "que_Dispositivo_GetAll";
                oCmC.Connection = oCn.AbrirModoLectura();

                oCmC.Parameters.Add("@Buscar", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pBuscar) ? (object)DBNull.Value : pBuscar;

                oSqlR = oCmC.ExecuteReader();

                while (oSqlR.Read())
                {
                    xLista.Add(MapearDispositivo(oSqlR));
                }
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPAsistencias", "DBDispositivo.ListarDispositivos", ex);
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


        public DtoDispositivo ObtenerDispositivo(int pInDispositivo)
        {
            _xError = string.Empty;
            DtoDispositivo xDto = null;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();
            SqlDataReader oSqlR = null;

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "que_Dispositivo_GetById";
                oCmC.Connection = oCn.AbrirModoLectura();

                oCmC.Parameters.Add("@inDispositivo", SqlDbType.Int).Value = pInDispositivo;

                oSqlR = oCmC.ExecuteReader();

                if (oSqlR.Read())
                {
                    xDto = MapearDispositivo(oSqlR);
                }
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPAsistencias", "DBDispositivo.ObtenerDispositivo", ex);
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


        private DtoDispositivo MapearDispositivo(SqlDataReader oSqlR)
        {
            return new DtoDispositivo
            {
                InDispositivo = oSqlR["inDispositivo"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inDispositivo"]),
                VcDispositivo = oSqlR["vcDispositivo"] == DBNull.Value ? string.Empty : oSqlR["vcDispositivo"].ToString(),
                VcMarca = oSqlR["vcMarca"] == DBNull.Value ? string.Empty : oSqlR["vcMarca"].ToString(),
                VcMAC = oSqlR["vcMAC"] == DBNull.Value ? string.Empty : oSqlR["vcMAC"].ToString(),
                InEstado = oSqlR["inEstado"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inEstado"]),
                VcUsuarioRegistro = oSqlR["vcUsuarioRegistro"] == DBNull.Value ? string.Empty : oSqlR["vcUsuarioRegistro"].ToString(),
                DtFechaRegistro = oSqlR["dtFechaRegistro"] == DBNull.Value ? DateTime.MinValue : Convert.ToDateTime(oSqlR["dtFechaRegistro"]),
                VcUsuarioModificacion = oSqlR["vcUsuarioModificacion"] == DBNull.Value ? string.Empty : oSqlR["vcUsuarioModificacion"].ToString(),
                DtFechaModificacion = oSqlR["dtFechaModificacion"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(oSqlR["dtFechaModificacion"])
            };
        }
    }
}