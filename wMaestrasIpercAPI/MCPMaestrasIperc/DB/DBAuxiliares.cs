using System;
using System.Collections.ObjectModel;
using System.Data;
using System.Data.SqlClient;
using Chinalco.Shared;
using MCPMaestrasIperc.Librerias.TO.DTOs;
using MCPMaestrasIperc.DB;

namespace MCPMaestrasIperc.DB
{
    internal class DBAuxiliares
    {
        private string _xError = string.Empty;

        public string Error()
        {
            return _xError;
        }


        public Collection<DtoClase> ListarClases()
        {
            _xError = string.Empty;
            var xLista = new Collection<DtoClase>();
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();
            SqlDataReader oSqlR = null;

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "que_Clase_GetAll";
                oCmC.Connection = oCn.AbrirModoLectura();

                oSqlR = oCmC.ExecuteReader();

                while (oSqlR.Read())
                {
                    xLista.Add(new DtoClase
                    {
                        InClase = oSqlR["inClase"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inClase"]),
                        VcClase = oSqlR["vcClase"] == DBNull.Value ? string.Empty : oSqlR["vcClase"].ToString(),
                        VcCodigoClase = oSqlR["vcCodigoClase"] == DBNull.Value ? string.Empty : oSqlR["vcCodigoClase"].ToString()
                    });
                }
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBAuxiliares.ListarClases", ex);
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


        public Collection<DtoSubclase> ListarSubclases()
        {
            _xError = string.Empty;
            var xLista = new Collection<DtoSubclase>();
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();
            SqlDataReader oSqlR = null;

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "que_Subclase_GetAll";
                oCmC.Connection = oCn.AbrirModoLectura();

                oSqlR = oCmC.ExecuteReader();

                while (oSqlR.Read())
                {
                    xLista.Add(new DtoSubclase
                    {
                        InSubclase = oSqlR["inSubclase"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inSubclase"]),
                        InClase = oSqlR["inClase"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inClase"]),
                        VcSubclase = oSqlR["vcSubclase"] == DBNull.Value ? string.Empty : oSqlR["vcSubclase"].ToString(),
                        VcCodigoSubClase = oSqlR["vcCodigoSubClase"] == DBNull.Value ? string.Empty : oSqlR["vcCodigoSubClase"].ToString()
                    });
                }
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBAuxiliares.ListarSubclases", ex);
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


        public Collection<DtoMarca> ListarMarcas()
        {
            _xError = string.Empty;
            var xLista = new Collection<DtoMarca>();
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();
            SqlDataReader oSqlR = null;

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "que_Marca_GetAll";
                oCmC.Connection = oCn.AbrirModoLectura();

                oSqlR = oCmC.ExecuteReader();

                while (oSqlR.Read())
                {
                    xLista.Add(new DtoMarca
                    {
                        InMarca = oSqlR["inMarca"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inMarca"]),
                        VcMarca = oSqlR["vcMarca"] == DBNull.Value ? string.Empty : oSqlR["vcMarca"].ToString()
                    });
                }
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBAuxiliares.ListarMarcas", ex);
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


        public Collection<DtoModelo> ListarModelos()
        {
            _xError = string.Empty;
            var xLista = new Collection<DtoModelo>();
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();
            SqlDataReader oSqlR = null;

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "que_Modelo_GetAll";
                oCmC.Connection = oCn.AbrirModoLectura();

                oSqlR = oCmC.ExecuteReader();

                while (oSqlR.Read())
                {
                    xLista.Add(new DtoModelo
                    {
                        InModelo = oSqlR["inModelo"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inModelo"]),
                        VcModelo = oSqlR["vcModelo"] == DBNull.Value ? string.Empty : oSqlR["vcModelo"].ToString(),
                        InMarca = oSqlR["inMarca"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inMarca"]),
                        VcDescripcion = oSqlR["vcDescripcion"] == DBNull.Value ? string.Empty : oSqlR["vcDescripcion"].ToString()
                    });
                }
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBAuxiliares.ListarModelos", ex);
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
    }
}