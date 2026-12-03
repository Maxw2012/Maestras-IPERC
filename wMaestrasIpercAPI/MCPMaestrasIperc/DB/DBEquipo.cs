using System;
using System.Collections.ObjectModel;
using System.Data;
using System.Data.SqlClient;
using Chinalco.Shared;
using MCPMaestrasIperc.Libreria.TO.DTOs;

namespace MCPMaestrasIperc.DB
{
    internal class DBEquipo
    {
        private string _xError = string.Empty;

        public string Error()
        {
            return _xError;
        }


        public int? InsertarEquipo(DtoEquipo pDto, string pUsuario)
        {
            _xError = string.Empty;
            int? xNuevoId = null;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "ins_Equipo_Insert";
                oCmC.Connection = oCn.AbrirModoEscritura();

                oCmC.Parameters.Add("@inFamilia", SqlDbType.Int).Value = pDto.InFamilia;
                oCmC.Parameters.Add("@vcActivoFijo", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pDto.VcActivoFijo) ? (object)DBNull.Value : pDto.VcActivoFijo;
                oCmC.Parameters.Add("@vcIdentificacion", SqlDbType.VarChar, 20).Value =
                    string.IsNullOrWhiteSpace(pDto.VcIdentificacion) ? (object)DBNull.Value : pDto.VcIdentificacion;
                oCmC.Parameters.Add("@vcCodigoActivoFijo", SqlDbType.VarChar, 20).Value =
                    string.IsNullOrWhiteSpace(pDto.VcCodigoActivoFijo) ? (object)DBNull.Value : pDto.VcCodigoActivoFijo;
                oCmC.Parameters.Add("@inMarca", SqlDbType.Int).Value =
                    pDto.InMarca.HasValue ? (object)pDto.InMarca.Value : DBNull.Value;
                oCmC.Parameters.Add("@inModelo", SqlDbType.Int).Value =
                    pDto.InModelo.HasValue ? (object)pDto.InModelo.Value : DBNull.Value;
                oCmC.Parameters.Add("@vcSerie", SqlDbType.VarChar, 40).Value =
                    string.IsNullOrWhiteSpace(pDto.VcSerie) ? (object)DBNull.Value : pDto.VcSerie;
                oCmC.Parameters.Add("@vcObservacion", SqlDbType.VarChar, 255).Value =
                    string.IsNullOrWhiteSpace(pDto.VcObservacion) ? (object)DBNull.Value : pDto.VcObservacion;
                oCmC.Parameters.Add("@inProveedor", SqlDbType.Int).Value =
                    pDto.InProveedor.HasValue ? (object)pDto.InProveedor.Value : DBNull.Value;
                oCmC.Parameters.Add("@inResponsable", SqlDbType.Int).Value =
                    pDto.InResponsable.HasValue ? (object)pDto.InResponsable.Value : DBNull.Value;
                oCmC.Parameters.Add("@vcCrea", SqlDbType.VarChar, 50).Value =
                    string.IsNullOrWhiteSpace(pUsuario) ? (object)DBNull.Value : pUsuario;
                oCmC.Parameters.Add("@inActivoPadre", SqlDbType.Int).Value =
                    pDto.InActivoPadre.HasValue ? (object)pDto.InActivoPadre.Value : DBNull.Value;
                oCmC.Parameters.Add("@inOperativo", SqlDbType.Int).Value =
                    pDto.InOperativo.HasValue ? (object)pDto.InOperativo.Value : DBNull.Value;
                oCmC.Parameters.Add("@inPropietario", SqlDbType.Int).Value =
                    pDto.InPropietario.HasValue ? (object)pDto.InPropietario.Value : DBNull.Value;
                oCmC.Parameters.Add("@inContrato", SqlDbType.Int).Value =
                    pDto.InContrato.HasValue ? (object)pDto.InContrato.Value : DBNull.Value;
                oCmC.Parameters.Add("@inAnnoFabricacion", SqlDbType.Int).Value =
                    pDto.InAnnoFabricacion.HasValue ? (object)pDto.InAnnoFabricacion.Value : DBNull.Value;
                oCmC.Parameters.Add("@inEstado", SqlDbType.Int).Value =
                    pDto.InEstado.HasValue ? (object)pDto.InEstado.Value : DBNull.Value;
                oCmC.Parameters.Add("@dtInicioOperacion", SqlDbType.DateTime).Value =
                    pDto.DtInicioOperacion.HasValue ? (object)pDto.DtInicioOperacion.Value : DBNull.Value;
                oCmC.Parameters.Add("@dtBaja", SqlDbType.DateTime).Value =
                    pDto.DtBaja.HasValue ? (object)pDto.DtBaja.Value : DBNull.Value;
                oCmC.Parameters.Add("@inBaja", SqlDbType.Int).Value =
                    pDto.InBaja.HasValue ? (object)pDto.InBaja.Value : DBNull.Value;
                oCmC.Parameters.Add("@inPlanAnual", SqlDbType.Int).Value =
                    pDto.InPlanAnual.HasValue ? (object)pDto.InPlanAnual.Value : DBNull.Value;
                oCmC.Parameters.Add("@inSAPPM", SqlDbType.Int).Value =
                    pDto.InSAPPM.HasValue ? (object)pDto.InSAPPM.Value : DBNull.Value;

                var oParamOut = oCmC.Parameters.Add("@inActivoFijo", SqlDbType.Int);
                oParamOut.Direction = ParameterDirection.Output;

                oCmC.ExecuteNonQuery();

                if (oParamOut.Value != null && oParamOut.Value != DBNull.Value)
                    xNuevoId = Convert.ToInt32(oParamOut.Value);
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBEquipo.InsertarEquipo", ex);
            }
            finally
            {
                oCmC.Parameters.Clear();
                oCmC.Dispose();
                oCn.Dispose();
            }

            return xNuevoId;
        }


        public bool ActualizarEquipo(DtoEquipo pDto, string pUsuario)
        {
            _xError = string.Empty;
            bool xOk = false;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "upd_Equipo_Update";
                oCmC.Connection = oCn.AbrirModoEscritura();

                oCmC.Parameters.Add("@inActivoFijo", SqlDbType.Int).Value = pDto.InActivoFijo;
                oCmC.Parameters.Add("@inFamilia", SqlDbType.Int).Value = pDto.InFamilia;
                oCmC.Parameters.Add("@vcActivoFijo", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pDto.VcActivoFijo) ? (object)DBNull.Value : pDto.VcActivoFijo;
                oCmC.Parameters.Add("@vcIdentificacion", SqlDbType.VarChar, 20).Value =
                    string.IsNullOrWhiteSpace(pDto.VcIdentificacion) ? (object)DBNull.Value : pDto.VcIdentificacion;
                oCmC.Parameters.Add("@vcCodigoActivoFijo", SqlDbType.VarChar, 20).Value =
                    string.IsNullOrWhiteSpace(pDto.VcCodigoActivoFijo) ? (object)DBNull.Value : pDto.VcCodigoActivoFijo;
                oCmC.Parameters.Add("@inMarca", SqlDbType.Int).Value =
                    pDto.InMarca.HasValue ? (object)pDto.InMarca.Value : DBNull.Value;
                oCmC.Parameters.Add("@inModelo", SqlDbType.Int).Value =
                    pDto.InModelo.HasValue ? (object)pDto.InModelo.Value : DBNull.Value;
                oCmC.Parameters.Add("@vcSerie", SqlDbType.VarChar, 40).Value =
                    string.IsNullOrWhiteSpace(pDto.VcSerie) ? (object)DBNull.Value : pDto.VcSerie;
                oCmC.Parameters.Add("@vcObservacion", SqlDbType.VarChar, 255).Value =
                    string.IsNullOrWhiteSpace(pDto.VcObservacion) ? (object)DBNull.Value : pDto.VcObservacion;
                oCmC.Parameters.Add("@inProveedor", SqlDbType.Int).Value =
                    pDto.InProveedor.HasValue ? (object)pDto.InProveedor.Value : DBNull.Value;
                oCmC.Parameters.Add("@inResponsable", SqlDbType.Int).Value =
                    pDto.InResponsable.HasValue ? (object)pDto.InResponsable.Value : DBNull.Value;
                oCmC.Parameters.Add("@vcModifica", SqlDbType.VarChar, 50).Value =
                    string.IsNullOrWhiteSpace(pUsuario) ? (object)DBNull.Value : pUsuario;
                oCmC.Parameters.Add("@inActivoPadre", SqlDbType.Int).Value =
                    pDto.InActivoPadre.HasValue ? (object)pDto.InActivoPadre.Value : DBNull.Value;
                oCmC.Parameters.Add("@inOperativo", SqlDbType.Int).Value =
                    pDto.InOperativo.HasValue ? (object)pDto.InOperativo.Value : DBNull.Value;
                oCmC.Parameters.Add("@inPropietario", SqlDbType.Int).Value =
                    pDto.InPropietario.HasValue ? (object)pDto.InPropietario.Value : DBNull.Value;
                oCmC.Parameters.Add("@inContrato", SqlDbType.Int).Value =
                    pDto.InContrato.HasValue ? (object)pDto.InContrato.Value : DBNull.Value;
                oCmC.Parameters.Add("@inAnnoFabricacion", SqlDbType.Int).Value =
                    pDto.InAnnoFabricacion.HasValue ? (object)pDto.InAnnoFabricacion.Value : DBNull.Value;
                oCmC.Parameters.Add("@inEstado", SqlDbType.Int).Value =
                    pDto.InEstado.HasValue ? (object)pDto.InEstado.Value : DBNull.Value;
                oCmC.Parameters.Add("@dtInicioOperacion", SqlDbType.DateTime).Value =
                    pDto.DtInicioOperacion.HasValue ? (object)pDto.DtInicioOperacion.Value : DBNull.Value;
                oCmC.Parameters.Add("@dtBaja", SqlDbType.DateTime).Value =
                    pDto.DtBaja.HasValue ? (object)pDto.DtBaja.Value : DBNull.Value;
                oCmC.Parameters.Add("@inBaja", SqlDbType.Int).Value =
                    pDto.InBaja.HasValue ? (object)pDto.InBaja.Value : DBNull.Value;
                oCmC.Parameters.Add("@inPlanAnual", SqlDbType.Int).Value =
                    pDto.InPlanAnual.HasValue ? (object)pDto.InPlanAnual.Value : DBNull.Value;
                oCmC.Parameters.Add("@inSAPPM", SqlDbType.Int).Value =
                    pDto.InSAPPM.HasValue ? (object)pDto.InSAPPM.Value : DBNull.Value;

                int xFilas = oCmC.ExecuteNonQuery();
                xOk = xFilas > 0;
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBEquipo.ActualizarEquipo", ex);
            }
            finally
            {
                oCmC.Parameters.Clear();
                oCmC.Dispose();
                oCn.Dispose();
            }

            return xOk;
        }


        public Collection<DtoEquipo> ListarEquipos(string pBuscar = null)
        {
            _xError = string.Empty;
            var xLista = new Collection<DtoEquipo>();
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();
            SqlDataReader oSqlR = null;

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "que_Equipo_GetAll";
                oCmC.Connection = oCn.AbrirModoLectura();

                oCmC.Parameters.Add("@Buscar", SqlDbType.VarChar, 100).Value =
                    string.IsNullOrWhiteSpace(pBuscar) ? (object)DBNull.Value : pBuscar;

                oSqlR = oCmC.ExecuteReader();

                while (oSqlR.Read())
                {
                    xLista.Add(MapearEquipo(oSqlR));
                }
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBEquipo.ListarEquipos", ex);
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


        public DtoEquipo ObtenerEquipo(int pInActivoFijo)
        {
            _xError = string.Empty;
            DtoEquipo xDto = null;
            var oCn = new DBConexion();
            SqlCommand oCmC = new SqlCommand();
            SqlDataReader oSqlR = null;

            try
            {
                oCmC.CommandType = CommandType.StoredProcedure;
                oCmC.CommandText = "que_Equipo_GetById";
                oCmC.Connection = oCn.AbrirModoLectura();

                oCmC.Parameters.Add("@inActivoFijo", SqlDbType.Int).Value = pInActivoFijo;

                oSqlR = oCmC.ExecuteReader();

                if (oSqlR.Read())
                {
                    xDto = MapearEquipo(oSqlR);
                }
            }
            catch (Exception ex)
            {
                _xError = ex.Message;
                Comun.EventosGrabar("MCPMaestrasIperc", "DBEquipo.ObtenerEquipo", ex);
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


        private DtoEquipo MapearEquipo(SqlDataReader oSqlR)
        {
            return new DtoEquipo
            {
                InActivoFijo = oSqlR["inActivoFijo"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inActivoFijo"]),
                InFamilia = oSqlR["inFamilia"] == DBNull.Value ? 0 : Convert.ToInt32(oSqlR["inFamilia"]),
                VcActivoFijo = oSqlR["vcActivoFijo"] == DBNull.Value ? string.Empty : oSqlR["vcActivoFijo"].ToString(),
                VcIdentificacion = oSqlR["vcIdentificacion"] == DBNull.Value ? string.Empty : oSqlR["vcIdentificacion"].ToString(),
                VcCodigoActivoFijo = oSqlR["vcCodigoActivoFijo"] == DBNull.Value ? string.Empty : oSqlR["vcCodigoActivoFijo"].ToString(),
                InMarca = oSqlR["inMarca"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inMarca"]),
                InModelo = oSqlR["inModelo"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inModelo"]),
                VcSerie = oSqlR["vcSerie"] == DBNull.Value ? string.Empty : oSqlR["vcSerie"].ToString(),
                VcObservacion = oSqlR["vcObservacion"] == DBNull.Value ? string.Empty : oSqlR["vcObservacion"].ToString(),
                InProveedor = oSqlR["inProveedor"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inProveedor"]),
                InResponsable = oSqlR["inResponsable"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inResponsable"]),
                DtCreacion = oSqlR["dtCreacion"] == DBNull.Value ? DateTime.MinValue : Convert.ToDateTime(oSqlR["dtCreacion"]),
                VcCrea = oSqlR["vcCrea"] == DBNull.Value ? string.Empty : oSqlR["vcCrea"].ToString(),
                DtModificacion = oSqlR["dtModificacion"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(oSqlR["dtModificacion"]),
                VcModifica = oSqlR["vcModifica"] == DBNull.Value ? string.Empty : oSqlR["vcModifica"].ToString(),
                InActivoPadre = oSqlR["inActivoPadre"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inActivoPadre"]),
                InOperativo = oSqlR["inOperativo"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inOperativo"]),
                InPropietario = oSqlR["inpropietario"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inpropietario"]),
                InContrato = oSqlR["incontrato"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["incontrato"]),
                InAnnoFabricacion = oSqlR["inAnnoFabricacion"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inAnnoFabricacion"]),
                InEstado = oSqlR["inEstado"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inEstado"]),
                DtInicioOperacion = oSqlR["dtInicioOperacion"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(oSqlR["dtInicioOperacion"]),
                DtBaja = oSqlR["dtBaja"] == DBNull.Value ? (DateTime?)null : Convert.ToDateTime(oSqlR["dtBaja"]),
                InBaja = oSqlR["inBaja"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inBaja"]),
                InPlanAnual = oSqlR["inPlanAnual"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inPlanAnual"]),
                InSAPPM = oSqlR["inSAPPM"] == DBNull.Value ? (int?)null : Convert.ToInt32(oSqlR["inSAPPM"]),
                VcMarca = oSqlR["vcMarca"] == DBNull.Value ? string.Empty : oSqlR["vcMarca"].ToString(),
                VcModelo = oSqlR["vcModelo"] == DBNull.Value ? string.Empty : oSqlR["vcModelo"].ToString(),
                VcFamilia = oSqlR["vcFamilia"] == DBNull.Value ? string.Empty : oSqlR["vcFamilia"].ToString(),

            };
        }
    }
}