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
    [RoutePrefix("api/dispositivo")]
    public class WADispositivoController : ApiController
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
        public HttpResponseMessage ConsultarDispositivos(string vcBuscar = null)
        {
            try
            {
                var oBo = new BODispositivo();

                var xResultado = oBo.ListarDispositivos(vcBuscar);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<Collection<DtoDispositivo>>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al consultar dispositivos.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<Collection<DtoDispositivo>>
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
                    "WADispositivoController.ConsultarDispositivos",
                    ex);

                var xErr500 = new ApiResponse<Collection<DtoDispositivo>>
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
        [Route("obtener/{inDispositivo:int}")]
        public HttpResponseMessage ObtenerDispositivo(int inDispositivo)
        {
            try
            {
                var oBo = new BODispositivo();

                var xResultado = oBo.ObtenerDispositivo(inDispositivo);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<DtoDispositivo>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al obtener el dispositivo.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                if (xResultado == null)
                {
                    var xNotFoundResp = new ApiResponse<DtoDispositivo>
                    {
                        IsSuccessful = false,
                        Message = "No se encontró el dispositivo solicitado.",
                        Errors = new Collection<TOError>(),
                        Data = null
                    };

                    return ConstruirRespuesta(xNotFoundResp, HttpStatusCode.NotFound);
                }

                var xOkResp = new ApiResponse<DtoDispositivo>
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
                    "WADispositivoController.ObtenerDispositivo",
                    ex);

                var xErr500 = new ApiResponse<DtoDispositivo>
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
        public HttpResponseMessage InsertarDispositivo([FromBody] DtoDispositivo pDto, string vcUsuario = null)
        {
            try
            {
                var oBo = new BODispositivo();

                var xNuevoId = oBo.InsertarDispositivo(pDto, vcUsuario);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<int?>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al registrar el dispositivo.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<int?>
                {
                    IsSuccessful = true,
                    Message = "Dispositivo registrado correctamente.",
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
                    "WADispositivoController.InsertarDispositivo",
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
        public HttpResponseMessage ActualizarDispositivo([FromBody] DtoDispositivo pDto, string vcUsuario = null)
        {
            try
            {
                var oBo = new BODispositivo();

                var xOk = oBo.ActualizarDispositivo(pDto, vcUsuario);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<bool>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al actualizar el dispositivo.",
                        Errors = oBo.Errores(),
                        Data = false
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<bool>
                {
                    IsSuccessful = true,
                    Message = "Dispositivo actualizado correctamente.",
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
                    "WADispositivoController.ActualizarDispositivo",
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
        [Route("eliminar/{inDispositivo:int}")]
        public HttpResponseMessage EliminarDispositivo(int inDispositivo, string vcUsuario = null)
        {
            try
            {
                var oBo = new BODispositivo();

                var xOk = oBo.EliminarDispositivo(inDispositivo, vcUsuario);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<bool>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al eliminar el dispositivo.",
                        Errors = oBo.Errores(),
                        Data = false
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<bool>
                {
                    IsSuccessful = true,
                    Message = "Dispositivo eliminado correctamente.",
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
                    "WADispositivoController.EliminarDispositivo",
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