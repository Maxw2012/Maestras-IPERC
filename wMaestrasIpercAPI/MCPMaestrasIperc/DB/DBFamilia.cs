using System;
using System.Collections.ObjectModel;
using System.Data;
using System.Data.SqlClient;
using Chinalco.Shared;
using MCPMaestrasIperc.Libreria.TO.DTOs;

namespace MCPMaestrasIperc.DB
{
    internal class DBFamilia
    {
        private string _xError = string.Empty;

        public string Error()
        {
            return _xError;
        }


        public int? InsertarFamilia(DtoFamilia pDto, string pUsuario)
        {
            _xError = string.Empty;
            int? xNuevoId = null;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "ins_Familia_Insert";
                oCmC.Connection = oCn.AbrirModoEscritura();

                oCmC.Parameters.Add("@inSubclase", SqlDbType.Int).Value = pDto.InSubclase;
                oCmC.Parameters.Add("@inClase", SqlDbType.Int).Value = pDto.InClase;
                oCmC.Parameters.Add("@vcFamilia", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pDto.VcFamilia) ? (object)DBNull.Value : pDto.VcFamilia;
                oCmC.Parameters.Add("@vcCodigoFamilia", SqlDbType.VarChar, 8).Value =
                    string.IsNullOrWhiteSpace(pDto.VcCodigoFamilia) ? (object)DBNull.Value : pDto.VcCodigoFamilia;
                oCmC.Parameters.Add("@vcCrea", SqlDbType.VarChar, 50).Value =
                    string.IsNullOrWhiteSpace(pUsuario) ? (object)DBNull.Value : pUsuario;

                var oParamOut = oCmC.Parameters.Add("@inFamilia", SqlDbType.Int);
                oParamOut.Direction = ParameterDirection.Output;

                oCmC.ExecuteNonQuery();

                if (oParamOut.Value != null && oParamOut.Value != DBNull.Value)
                    xNuevoId = Convert.ToInt32(oParamOut.Value);
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBFamilia.InsertarFamilia", ex);
            }
            finally
            {
                oCmC.Parameters.Clear();
                oCmC.Dispose();
                oCn.Dispose();
            }

            return xNuevoId;
        }


        public bool ActualizarFamilia(DtoFamilia pDto, string pUsuario)
        {
            _xError = string.Empty;
            bool xOk = false;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "upd_Familia_Update";
                oCmC.Connection = oCn.AbrirModoEscritura();

                oCmC.Parameters.Add("@inFamilia", SqlDbType.Int).Value = pDto.InFamilia;
                oCmC.Parameters.Add("@inSubclase", SqlDbType.Int).Value = pDto.InSubclase;
                oCmC.Parameters.Add("@inClase", SqlDbType.Int).Value = pDto.InClase;
                oCmC.Parameters.Add("@vcFamilia", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pDto.VcFamilia) ? (object)DBNull.Value : pDto.VcFamilia;
                oCmC.Parameters.Add("@vcCodigoFamilia", SqlDbType.VarChar, 8).Value =
                    string.IsNullOrWhiteSpace(pDto.VcCodigoFamilia) ? (object)DBNull.Value : pDto.VcCodigoFamilia;
                oCmC.Parameters.Add("@vcModifica", SqlDbType.VarChar, 50).Value =
                    string.IsNullOrWhiteSpace(pUsuario) ? (object)DBNull.Value : pUsuario;

                int xFilas = oCmC.ExecuteNonQuery();
                xOk = xFilas > 0;
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBFamilia.ActualizarFamilia", ex);
            }
            finally
            {
                oCmC.Parameters.Clear();
                oCmC.Dispose();
                oCn.Dispose();
            }

            return xOk;
        }


        public Collection<DtoFamilia> ListarFamilias(string pBuscar = null)
        {
            _xError = string.Empty;
            var xLista = new Collection<DtoFamilia>();
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();
            SqlDataReader oSqlR = null;

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "que_Familia_GetAll";
                oCmC.Connection = oCn.AbrirModoLectura();

                oCmC.Parameters.Add("@Buscar", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pBuscar) ? (object)DBNull.Value : pBuscar;

                oSqlR = oCmC.ExecuteReader();

                while (oSqlR.Read())
                {
                    xLista.Add(MapearFamilia(oSqlR));
                }
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBFamilia.ListarFamilias", ex);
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


        public DtoFamilia ObtenerFamilia(int pInFamilia)
        {
            _xError = string.Empty;
            DtoFamilia xDto = null;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();
            SqlDataReader oSqlR = null;

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "que_Familia_GetById";
                oCmC.Connection = oCn.AbrirModoLectura();

                oCmC.Parameters.Add("@inFamilia", SqlDbType.Int).Value = pInFamilia;

                oSqlR = oCmC.ExecuteReader();

                if (oSqlR.Read())
                {
                    xDto = MapearFamilia(oSqlR);
                }
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBFamilia.ObtenerFamilia", ex);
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


        private DtoFamilia MapearFamilia(SqlDataReader oSqlR)
        {
            return new DtoFamilia
            {
                InFamilia = oSqlR["inFamilia"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inFamilia"]),
                InSubclase = oSqlR["inSubclase"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inSubclase"]),
                InClase = oSqlR["inClase"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inClase"]),
                VcFamilia = oSqlR["vcFamilia"] == DBNull.Value ? string.Empty : oSqlR["vcFamilia"].ToString(),
                VcCodigoFamilia = oSqlR["vcCodigoFamilia"] == DBNull.Value ? string.Empty : oSqlR["vcCodigoFamilia"].ToString(),
                DtCreacion = oSqlR["dtCreacion"] == DBNull.Value ? DateTime.MinValue : Convert.ToDateTime(oSqlR["dtCreacion"]),
                VcCrea = oSqlR["vcCrea"] == DBNull.Value ? string.Empty : oSqlR["vcCrea"].ToString(),
                DtModificacion = oSqlR["dtModificacion"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(oSqlR["dtModificacion"]),
                VcModifica = oSqlR["vcModifica"] == DBNull.Value ? string.Empty : oSqlR["vcModifica"].ToString(),
                VcClase = oSqlR["vcClase"] == DBNull.Value ? string.Empty : oSqlR["vcClase"].ToString(),
                VcSubclase = oSqlR["vcSubclase"] == DBNull.Value ? string.Empty : oSqlR["vcSubclase"].ToString()
            };
        }
    }
}