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

namespace wMaestrasIpercAPI.Controllers
{
    [Authorize(Users = "SMCP")]
    [RoutePrefix("api/dispositivoequipo")]
    public class WADispositivoEquipoController : ApiController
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
        public HttpResponseMessage ConsultarDispositivoEquipo(string vcBuscar = null)
        {
            try
            {
                var oBo = new BODispositivoEquipo();

                var xResultado = oBo.ListarDispositivoEquipo(vcBuscar);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<Collection<DtoDispositivoEquipo>>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al consultar registros dispositivo-equipo.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<Collection<DtoDispositivoEquipo>>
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
                    "wMaestrasIpercAPI",
                    "WADispositivoEquipoController.ConsultarDispositivoEquipo",
                    ex);

                var xErr500 = new ApiResponse<Collection<DtoDispositivoEquipo>>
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
        [Route("obtener/{inDispositivoEquipo:int}")]
        public HttpResponseMessage ObtenerDispositivoEquipo(int inDispositivoEquipo)
        {
            try
            {
                var oBo = new BODispositivoEquipo();

                var xResultado = oBo.ObtenerDispositivoEquipo(inDispositivoEquipo);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<DtoDispositivoEquipo>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al obtener el registro dispositivo-equipo.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                if (xResultado == null)
                {
                    var xNotFoundResp = new ApiResponse<DtoDispositivoEquipo>
                    {
                        IsSuccessful = false,
                        Message = "No se encontró el registro solicitado.",
                        Errors = new Collection<TOError>(),
                        Data = null
                    };

                    return ConstruirRespuesta(xNotFoundResp, HttpStatusCode.NotFound);
                }

                var xOkResp = new ApiResponse<DtoDispositivoEquipo>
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
                    "wMaestrasIpercAPI",
                    "WADispositivoEquipoController.ObtenerDispositivoEquipo",
                    ex);

                var xErr500 = new ApiResponse<DtoDispositivoEquipo>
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
        public HttpResponseMessage InsertarDispositivoEquipo([FromBody] DtoDispositivoEquipo pDto, string vcUsuario = null)
        {
            try
            {
                var oBo = new BODispositivoEquipo();

                var xNuevoId = oBo.InsertarDispositivoEquipo(pDto, vcUsuario);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<int?>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al registrar el dispositivo-equipo.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<int?>
                {
                    IsSuccessful = true,
                    Message = "Registro dispositivo-equipo creado correctamente.",
                    Errors = new Collection<TOError>(),
                    Data = xNuevoId,
                    Meta = null
                };

                return ConstruirRespuesta(xOkResp, HttpStatusCode.OK);
            }
            catch (Exception ex)
            {
                Comun.EventosGrabar(
                    "wMaestrasIpercAPI",
                    "WADispositivoEquipoController.InsertarDispositivoEquipo",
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
        public HttpResponseMessage ActualizarDispositivoEquipo([FromBody] DtoDispositivoEquipo pDto, string vcUsuario = null)
        {
            try
            {
                var oBo = new BODispositivoEquipo();

                var xOk = oBo.ActualizarDispositivoEquipo(pDto, vcUsuario);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<bool>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al actualizar el dispositivo-equipo.",
                        Errors = oBo.Errores(),
                        Data = false
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<bool>
                {
                    IsSuccessful = true,
                    Message = "Registro dispositivo-equipo actualizado correctamente.",
                    Errors = new Collection<TOError>(),
                    Data = xOk,
                    Meta = null
                };

                return ConstruirRespuesta(xOkResp, HttpStatusCode.OK);
            }
            catch (Exception ex)
            {
                Comun.EventosGrabar(
                    "wMaestrasIpercAPI",
                    "WADispositivoEquipoController.ActualizarDispositivoEquipo",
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


        [HttpDelete]
        [Route("eliminar/{inDispositivoEquipo:int}")]
        public HttpResponseMessage EliminarDispositivoEquipo(int inDispositivoEquipo, string vcUsuario = null)
        {
            try
            {
                var oBo = new BODispositivoEquipo();

                var xOk = oBo.EliminarDispositivoEquipo(inDispositivoEquipo, vcUsuario);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<bool>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al eliminar el dispositivo-equipo.",
                        Errors = oBo.Errores(),
                        Data = false
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<bool>
                {
                    IsSuccessful = true,
                    Message = "Registro dispositivo-equipo eliminado correctamente.",
                    Errors = new Collection<TOError>(),
                    Data = xOk,
                    Meta = null
                };

                return ConstruirRespuesta(xOkResp, HttpStatusCode.OK);
            }
            catch (Exception ex)
            {
                Comun.EventosGrabar(
                    "wMaestrasIpercAPI",
                    "WADispositivoEquipoController.EliminarDispositivoEquipo",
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