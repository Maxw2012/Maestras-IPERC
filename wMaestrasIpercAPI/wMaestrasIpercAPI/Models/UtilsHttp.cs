using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

using System.Net;
using System.Net.Http;
using System.Web.Http;
using System.Collections.ObjectModel;
using System.Web.Script.Serialization;

using Chinalco.Shared;

namespace Chinalco.Dispositivo.Web
{
    public class UtilsHttp
    {
        public static HttpResponseMessage RespuestaHttpPost(bool pResultado, Collection<TOError> pLstErrores)
        {
            HttpResponseMessage oHttp = new HttpResponseMessage();
            HttpRequestMessage oRequest = new HttpRequestMessage();
            JavaScriptSerializer oJSon = new JavaScriptSerializer();
            var configuration = new HttpConfiguration();
            TOResult oResult = new TOResult();
            string xResult = string.Empty;
          
            oRequest.SetConfiguration(configuration);

            if (pResultado)
            {
                oResult.Codigo = 200;
                oResult.Valor = "OK";

                oHttp = oRequest.CreateResponse(HttpStatusCode.OK);
                xResult = oJSon.Serialize(oResult);
                oHttp.Content = new StringContent(xResult, System.Text.Encoding.UTF8, "application/json");
            }
            else
            {
                if (pLstErrores.Count == 0) pLstErrores.Add(new TOError(400, "Error en la respuesta de WEBAPI"));

                xResult = oJSon.Serialize(pLstErrores);
                oHttp = oRequest.CreateResponse(HttpStatusCode.NotFound, new HttpError(xResult));
            }

            return (oHttp);

        }

        public static HttpResponseMessage RespuestaHttpPost(bool pResultado, Collection<TOError> pLstErrores, string pRespuesta)
        {
            HttpResponseMessage oHttp = new HttpResponseMessage();
            HttpRequestMessage oRequest = new HttpRequestMessage();
            JavaScriptSerializer oJSon = new JavaScriptSerializer();
            var configuration = new HttpConfiguration();
            TOResult oResult = new TOResult();
            string xResult = string.Empty;

            oRequest.SetConfiguration(configuration);

            if (pResultado)
            {
                oResult.Codigo = 200;
                oResult.Valor = pRespuesta;

                oHttp = oRequest.CreateResponse(HttpStatusCode.OK);
                xResult = oJSon.Serialize(oResult);
                oHttp.Content = new StringContent(xResult, System.Text.Encoding.UTF8, "application/json");
            }
            else
            {
                if (pLstErrores.Count == 0) pLstErrores.Add(new TOError(400, "Error en la respuesta de WEBAPI"));

                xResult = oJSon.Serialize(pLstErrores);
                oHttp = oRequest.CreateResponse(HttpStatusCode.NotFound, new HttpError(xResult));
            }

            return (oHttp);

        }

        public static HttpResponseMessage ErrorWebAPI(string pMensajeError)
        {
            HttpResponseMessage oHttp = new HttpResponseMessage();
            HttpRequestMessage oRequest = new HttpRequestMessage();
            JavaScriptSerializer oJSon = new JavaScriptSerializer();
            Collection<TOError> oLstError = new Collection<TOError>();
            var configuration = new HttpConfiguration();
            
            string xResult = string.Empty;

            oRequest.SetConfiguration(configuration);

            oLstError.Add(new TOError(404, pMensajeError));                           

            xResult = oJSon.Serialize(oLstError);
            oHttp = oRequest.CreateResponse(HttpStatusCode.NotFound, new HttpError(xResult));
            
            return (oHttp);

        }
    }
}