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
    [RoutePrefix("api/familia")]
    public class WAFamiliaController : ApiController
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
        public HttpResponseMessage ConsultarFamilias(string vcBuscar = null)
        {
            try
            {
                var oBo = new BOFamilia();

                var xResultado = oBo.ListarFamilias(vcBuscar);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<Collection<DtoFamilia>>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al consultar familias.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<Collection<DtoFamilia>>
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
                    "WAFamiliaController.ConsultarFamilias",
                    ex);

                var xErr500 = new ApiResponse<Collection<DtoFamilia>>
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
        [Route("obtener/{inFamilia:int}")]
        public HttpResponseMessage ObtenerFamilia(int inFamilia)
        {
            try
            {
                var oBo = new BOFamilia();

                var xResultado = oBo.ObtenerFamilia(inFamilia);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<DtoFamilia>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al obtener la familia.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                if (xResultado == null)
                {
                    var xNotFoundResp = new ApiResponse<DtoFamilia>
                    {
                        IsSuccessful = false,
                        Message = "No se encontró la familia solicitada.",
                        Errors = new Collection<TOError>(),
                        Data = null
                    };

                    return ConstruirRespuesta(xNotFoundResp, HttpStatusCode.NotFound);
                }

                var xOkResp = new ApiResponse<DtoFamilia>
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
                    "WAFamiliaController.ObtenerFamilia",
                    ex);

                var xErr500 = new ApiResponse<DtoFamilia>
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
        public HttpResponseMessage InsertarFamilia([FromBody] DtoFamilia pDto, string vcUsuario = null)
        {
            try
            {
                var oBo = new BOFamilia();

                var xNuevoId = oBo.InsertarFamilia(pDto, vcUsuario);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<int?>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al registrar la familia.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<int?>
                {
                    IsSuccessful = true,
                    Message = "Familia registrada correctamente.",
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
                    "WAFamiliaController.InsertarFamilia",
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
        public HttpResponseMessage ActualizarFamilia([FromBody] DtoFamilia pDto, string vcUsuario = null)
        {
            try
            {
                var oBo = new BOFamilia();

                var xOk = oBo.ActualizarFamilia(pDto, vcUsuario);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<bool>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al actualizar la familia.",
                        Errors = oBo.Errores(),
                        Data = false
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<bool>
                {
                    IsSuccessful = true,
                    Message = "Familia actualizada correctamente.",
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
                    "WAFamiliaController.ActualizarFamilia",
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