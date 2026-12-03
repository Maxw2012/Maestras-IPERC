using System.Web.Http;
using MCPMaestrasIpercAPI.Models;

namespace MCPMaestrasIpercAPI
{
    public static class WebApiConfig
    {
        public static void Register(HttpConfiguration config)
        {
            config.MessageHandlers.Add(new APIKeyHandler());

            // Rutas por atributos
            config.MapHttpAttributeRoutes();

            // Ruta convencional
            config.Routes.MapHttpRoute(
                name: "DefaultApi",
                routeTemplate: "api/{controller}/{id}",
                defaults: new { id = RouteParameter.Optional }
            );
        }
    }
}