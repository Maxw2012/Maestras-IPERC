using System;
using System.Collections.ObjectModel;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using Chinalco.Shared;
using MCPAsistencias.BO;
using MCPAsistencias.Libreria.TO.DTOs;
using MCPMaestrasIperc.Librerias.TO.Infrastructure;
using Newtonsoft.Json;

namespace wMaestrasIpercAPI.Controllers
{
    [Authorize(Users = "SMCP")]
    [RoutePrefix("api/formulario")]
    public class WAFormularioController : ApiController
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
        public HttpResponseMessage ConsultarFormularios(
            string vcOperador = null,
            string vcSupervisor = null,
            string vcEstado = null)
        {
            try
            {
                var oBo = new BOFormulario();

                var xResultado = oBo.ListarFormularios(
                    vcOperador,
                    vcSupervisor,
                    vcEstado);

                if (oBo.Errores().Count > 0)
                {
                    var xErrorResp = new ApiResponse<Collection<DtoFormulario>>
                    {
                        IsSuccessful = false,
                        Message = "Se encontraron errores al consultar formularios.",
                        Errors = oBo.Errores(),
                        Data = null
                    };

                    return ConstruirRespuesta(xErrorResp, HttpStatusCode.BadRequest);
                }

                var xOkResp = new ApiResponse<Collection<DtoFormulario>>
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
                    "WAFormularioController.ConsultarFormularios",
                    ex);

                var xErr500 = new ApiResponse<Collection<DtoFormulario>>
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