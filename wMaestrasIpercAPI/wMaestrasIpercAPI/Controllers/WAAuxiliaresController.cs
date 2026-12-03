using System;
using System.Collections.ObjectModel;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using Chinalco.Shared;
using MCPAsistencias.BO;
using MCPMaestrasIperc.Librerias.TO.DTOs;
using MCPMaestrasIperc.Librerias.TO.Infrastructure;
using Newtonsoft.Json;

namespace wMaestrasIpercAPI.Controllers
{
    [Authorize(Users = "SMCP")]
    [RoutePrefix("api/auxiliares")]
    public class WAAuxiliaresController : ApiController
    {

        private HttpResponseMessage ConstruirRespuesta<T>(ApiResponse<T> pRespuesta, HttpStatusCode pCodigo)
        {
            var xJson = JsonConvert.SerializeObject(pRespuesta);
            var xHttp = Comun.DevolverRespuestaJSON(xJson);
            xHttp.StatusCode = pCodigo;
            return xHttp;
        }


        [HttpGet]
        [Route("clases")]
        public HttpResponseMessage ListarClases()
        {
            try
            {
                var oBo = new BOAuxiliares();

                var xResultado = oBo.ListarClases();

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<Collection<DtoClase>>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al consultar clases.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<Collection<DtoClase>>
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
                    "WAAuxiliaresController.ListarClases",
                    ex);

                var xErr500 = new ApiResponse<Collection<DtoClase>>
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
        [Route("subclases")]
        public HttpResponseMessage ListarSubclases()
        {
            try
            {
                var oBo = new BOAuxiliares();

                var xResultado = oBo.ListarSubclases();

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<Collection<DtoSubclase>>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al consultar subclases.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<Collection<DtoSubclase>>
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
                    "WAAuxiliaresController.ListarSubclases",
                    ex);

                var xErr500 = new ApiResponse<Collection<DtoSubclase>>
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
        [Route("marcas")]
        public HttpResponseMessage ListarMarcas()
        {
            try
            {
                var oBo = new BOAuxiliares();

                var xResultado = oBo.ListarMarcas();

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<Collection<DtoMarca>>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al consultar marcas.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<Collection<DtoMarca>>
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
                    "WAAuxiliaresController.ListarMarcas",
                    ex);

                var xErr500 = new ApiResponse<Collection<DtoMarca>>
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
        [Route("modelos")]
        public HttpResponseMessage ListarModelos()
        {
            try
            {
                var oBo = new BOAuxiliares();

                var xResultado = oBo.ListarModelos();

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<Collection<DtoModelo>>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al consultar modelos.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<Collection<DtoModelo>>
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
                    "WAAuxiliaresController.ListarModelos",
                    ex);

                var xErr500 = new ApiResponse<Collection<DtoModelo>>
                {
                    IsSuccessful = false,
                    Message = ex.Message,
                    Errors = new Collection<TOError>(),
                    Data = null
                };

                return ConstruirRespuesta(xErr500, HttpStatusCode.InternalServerError);
            }
        }
    }
}