using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

using System.Net;
using System.Net.Http;
using System.Threading;
using System.Threading.Tasks;
using System.Security.Claims;
using System.IO;

namespace MCPMaestrasIpercAPI.Models
{
    /// <summary>
    /// DelegatingHandler que valida la cabecera HTTP "API_KEY" contra la clave estática
    /// del proyecto MCPMaestrasIpercAPI (esquema SMCP: token estático / API Key, ver Q-BACK-003/008).
    /// Si la clave es válida, setea un ClaimsPrincipal con nombre "SMCP" en el hilo actual y en
    /// HttpContext.Current.User, que luego es validado por [Authorize(Users = "SMCP")] en los
    /// controllers de dominio. No implementa autenticación de usuario/sesión real: es, por diseño,
    /// el mecanismo de token estático acordado con el usuario (Q-BACK-003/008 RESUELTO).
    /// Renombrado 2026-09-04 (Q-BACK-015): namespace y nombre de constante alineados al dominio real
    /// de este proyecto (antes "Chinalco.Dispositivo.Web" / "xOutSystemApiKey", vestigio de otro
    /// proyecto/dominio ajeno a MCPMaestrasIpercAPI). El VALOR literal de la clave se mantiene EXACTO,
    /// sin mover a Web.config/AppSettings, por decisión explícita del usuario (Q-BACK-015 RESUELTO).
    /// </summary>
    public class APIKeyHandler : DelegatingHandler
    {
        // Clave estática (API Key) del esquema de autenticación SMCP de MCPMaestrasIpercAPI.
        // Valor hardcodeado a propósito, sin cambios respecto al original (Q-BACK-015 RESUELTO).
        private const string SmcpApiKeyEstatica = "FapjSDBh7Td18tdX0S5bwCawShxOh88eBzzPjrrbDQoIrIJIlWpdU6LuOeK45vqx6b0a3a0HE3H7tsHAcZDhfz9WQITJPJBbOIC1b7UqpJDPrtjXMPkRTmXLhp0LTLTZ";

        /// <summary>
        /// Intercepta cada request HTTP entrante: valida la cabecera "API_KEY" contra
        /// <see cref="SmcpApiKeyEstatica"/>. Si es válida, setea el ClaimsPrincipal "SMCP" y
        /// permite continuar el pipeline; si no, corta la cadena y responde 403 Forbidden
        /// sin invocar al controller de destino. Lógica sin cambios respecto al original.
        /// </summary>
        protected override async Task<HttpResponseMessage> SendAsync(HttpRequestMessage request, CancellationToken cancellationToken)
        {
            // FIX CORS-Preflight (2026-09-06): el preflight OPTIONS que emite el navegador antes
            // de una request cross-origin con headers custom (p. ej. "API_KEY") NUNCA incluye esos
            // headers custom (es una restricción del propio navegador para el preflight). Si se deja
            // que OPTIONS pase por la validación de abajo, esta capa responde 403 "Bad API Key" para
            // TODO preflight de TODOS los dominios, y el navegador interpreta que el preflight no
            // paso el control de acceso, bloqueando la request real subsecuente (GET/POST/PUT/DELETE)
            // con el error "Response to preflight request doesn't pass access control check". Por eso
            // se excluye OPTIONS del pipeline de validación de API Key y se responde 200 OK de
            // inmediato, sin invocar a base.SendAsync (no hace falta llegar al controller de destino).
            // Los headers CORS (Access-Control-Allow-Origin/-Methods/-Headers) ya se agregan de forma
            // global en Web.config (system.webServer/httpProtocol/customHeaders), por lo que no hace
            // falta duplicarlos aquí.
            if (request.Method == HttpMethod.Options)
            {
                return request.CreateResponse(HttpStatusCode.OK);
            }

            bool isValidAPIKey = false;
            IEnumerable<string> lsHeaders;

            //Validate that the api key exists
            var checkApiKeyExists = request.Headers.TryGetValues("API_KEY", out lsHeaders);

            if (checkApiKeyExists)
            {

                if (lsHeaders.FirstOrDefault().Equals(SmcpApiKeyEstatica))
                {
                    isValidAPIKey = true;
                    var usernameClaim = new Claim(ClaimTypes.Name, "SMCP");
                    var identity = new ClaimsIdentity(new[] { usernameClaim }, "ApiKey");
                    var principal = new ClaimsPrincipal(identity);

                    Thread.CurrentPrincipal = principal;
                    if (HttpContext.Current != null)
                    {
                        HttpContext.Current.User = principal;
                    }
                }
            }

            //If the key is not valid, return an http status code. 
            if (!isValidAPIKey) return request.CreateResponse(HttpStatusCode.Forbidden, "Bad API Key");

            //Allow the request to process further down the pipeline 
            var response = await base.SendAsync(request, cancellationToken);

            //Return the response back up the chain 
            return response;
        }
    }
}