using System;
using System.Collections.ObjectModel;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using Chinalco.Shared;
using MCPMaestrasIperc.BO;
using MCPMaestrasIperc.Libreria.TO.DTOs;
using MCPMaestrasIperc.Librerias.TO.Infrastructure;
using Newtonsoft.Json;

namespace MCPMaestrasIpercAPI.Controllers
{
    [Authorize(Users = "SMCP")]
    [RoutePrefix("api/equipo")]
    public class WAEquipoController : ApiController
    {

        private HttpResponseMessage ConstruirRespuesta<T>(ApiResponse<T> pRespuesta, HttpStatusCode pCodigo)
        {
            var xJson = JsonConvert.SerializeObject(pRespuesta);
            var xHttp = Comun.DevolverRespuestaJSON(xJson);
            xHttp.StatusCode = pCodigo;
            return xHttp;
        }


        [HttpGet]
        [Route("consultar")]
        public HttpResponseMessage ConsultarEquipos(string vcBuscar = null)
        {
            try
            {
                var oBo = new BOEquipo();

                var xResultado = oBo.ListarEquipos(vcBuscar);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<Collection<DtoEquipo>>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al consultar equipos.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<Collection<DtoEquipo>>
                {
                    IsSuccessful = true,
                    Message = string.Empty,
                    Errors = new Collection<TOError>(),
                    Data = xResultado,
                    Meta = null
                };

                return ConstruirRespuesta(xOkResp, HttpStatusCode.OK);
            }
            catch (Exception ex)
            {
                Comun.EventosGrabar(
                    "MCPMaestrasIpercAPI",
                    "WAEquipoController.ConsultarEquipos",
                    ex);

                var xErr500 = new ApiResponse<Collection<DtoEquipo>>
                {
                    IsSuccessful = false,
                    Message = ex.Message,
                    Errors = new Collection<TOError>(),
                    Data = null
                };

                return ConstruirRespuesta(xErr500, HttpStatusCode.InternalServerError);
            }
        }


        [HttpGet]
        [Route("obtener/{inActivoFijo:int}")]
        public HttpResponseMessage ObtenerEquipo(int inActivoFijo)
        {
            try
            {
                var oBo = new BOEquipo();

                var xResultado = oBo.ObtenerEquipo(inActivoFijo);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<DtoEquipo>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al obtener el equipo.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                if (xResultado == null)
                {
                    var xNotFoundResp = new ApiResponse<DtoEquipo>
                    {
                        IsSuccessful = false,
                        Message = "No se encontró el equipo solicitado.",
                        Errors = new Collection<TOError>(),
                        Data = null
                    };

                    return ConstruirRespuesta(xNotFoundResp, HttpStatusCode.NotFound);
                }

                var xOkResp = new ApiResponse<DtoEquipo>
                {
                    IsSuccessful = true,
                    Message = string.Empty,
                    Errors = new Collection<TOError>(),
                    Data = xResultado,
                    Meta = null
                };

                return ConstruirRespuesta(xOkResp, HttpStatusCode.OK);
            }
            catch (Exception ex)
            {
                Comun.EventosGrabar(
                    "MCPMaestrasIpercAPI",
                    "WAEquipoController.ObtenerEquipo",
                    ex);

                var xErr500 = new ApiResponse<DtoEquipo>
                {
                    IsSuccessful = false,
                    Message = ex.Message,
                    Errors = new Collection<TOError>(),
                    Data = null
                };

                return ConstruirRespuesta(xErr500, HttpStatusCode.InternalServerError);
            }
        }


        [HttpPost]
        [Route("insertar")]
        public HttpResponseMessage InsertarEquipo([FromBody] DtoEquipo pDto, string vcUsuario = null)
        {
            try
            {
                var oBo = new BOEquipo();

                var xNuevoId = oBo.InsertarEquipo(pDto, vcUsuario);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<int?>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al registrar el equipo.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<int?>
                {
                    IsSuccessful = true,
                    Message = "Equipo registrado correctamente.",
                    Errors = new Collection<TOError>(),
                    Data = xNuevoId,
                    Meta = null
                };

                return ConstruirRespuesta(xOkResp, HttpStatusCode.OK);
            }
            catch (Exception ex)
            {
                Comun.EventosGrabar(
                    "MCPMaestrasIpercAPI",
                    "WAEquipoController.InsertarEquipo",
                    ex);

                var xErr500 = new ApiResponse<int?>
                {
                    IsSuccessful = false,
                    Message = ex.Message,
                    Errors = new Collection<TOError>(),
                    Data = null
                };

                return ConstruirRespuesta(xErr500, HttpStatusCode.InternalServerError);
            }
        }


        [HttpPut]
        [Route("actualizar")]
        public HttpResponseMessage ActualizarEquipo([FromBody] DtoEquipo pDto, string vcUsuario = null)
        {
            try
            {
                var oBo = new BOEquipo();

                var xOk = oBo.ActualizarEquipo(pDto, vcUsuario);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<bool>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al actualizar el equipo.",
                        Errors = oBo.Errores(),
                        Data = false
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<bool>
                {
                    IsSuccessful = true,
                    Message = "Equipo actualizado correctamente.",
                    Errors = new Collection<TOError>(),
                    Data = xOk,
                    Meta = null
                };

                return ConstruirRespuesta(xOkResp, HttpStatusCode.OK);
            }
            catch (Exception ex)
            {
                Comun.EventosGrabar(
                    "MCPMaestrasIpercAPI",
                    "WAEquipoController.ActualizarEquipo",
                    ex);

                var xErr500 = new ApiResponse<bool>
                {
                    IsSuccessful = false,
                    Message = ex.Message,
                    Errors = new Collection<TOError>(),
                    Data = false
                };

                return ConstruirRespuesta(xErr500, HttpStatusCode.InternalServerError);
            }
        }
    }
}