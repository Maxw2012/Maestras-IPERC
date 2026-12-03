import 'package:flutter_prueba/core/network/api_client.dart';
import 'package:flutter_prueba/main.dart';
import 'package:get_it/get_it.dart';
import '../services/usuario_service.dart';
import '../controllers/usuario_controller.dart';
import '../services/dispositivo_service.dart';
import '../controllers/dispositivo_controller.dart';
import '../services/dispositivo_ubicacion_service.dart';
import '../controllers/dispositivo_ubicacion_controller.dart';
import '../services/acceso_service.dart';
import '../controllers/acceso_controller.dart';
import '../services/familia_service.dart';
import '../controllers/familia_controller.dart';
import '../services/equipo_service.dart';
import '../controllers/equipo_controller.dart';
import '../services/auxiliares_service.dart';
import '../controllers/auxiliares_controller.dart';
import '../services/formulario_service.dart';
import '../controllers/formulario_controller.dart';

final GetIt injector = GetIt.instance;

void setupInjector() {
  final baseUrlInterno = appConfig.baseUrlInterno.replaceAll(RegExp(r'/$'), '');
  final apiKey = appConfig.apiKey;
  final baseUrlTerceros = appConfig.baseUrlTerceros.replaceAll(RegExp(r'/$'), '');
  final apiKeyTerceros = appConfig.apiKeyTerceros;

  // Registrar ApiClient interno
  injector.registerLazySingleton<ApiClient>(
    () => ApiClient(baseUrl: baseUrlInterno, apiKey: apiKey),
    instanceName: 'interno',
  );

  // Registrar ApiClient de terceros
  injector.registerLazySingleton<ApiClient>(
    () => ApiClient(baseUrl: baseUrlTerceros, apiKey: apiKeyTerceros),
    instanceName: 'terceros',
  );

  // Servicio de usuario
  injector.registerLazySingleton<IUsuarioService>(
    () => UsuarioService(apiClient: injector<ApiClient>(instanceName: 'interno')),
  );
  injector.registerLazySingleton<IDispositivoService>(
    () => DispositivoService(apiClient: injector<ApiClient>(instanceName: 'interno')),
  );
  injector.registerLazySingleton<IDispositivoUbicacionService>(
    () => DispositivoUbicacionService(apiClient: injector<ApiClient>(instanceName: 'interno')),
  );
  injector.registerLazySingleton<IAccesoService>(
    () => AccesoService(apiClient: injector<ApiClient>(instanceName: 'interno')),
  );
  injector.registerLazySingleton<IFamiliaService>(
    () => FamiliaService(apiClient: injector<ApiClient>(instanceName: 'interno')),
  );
  injector.registerLazySingleton<IEquipoService>(
    () => EquipoService(apiClient: injector<ApiClient>(instanceName: 'interno')),
  );
  injector.registerLazySingleton<IAuxiliaresService>(
    () => AuxiliaresService(apiClient: injector<ApiClient>(instanceName: 'interno')),
  );
  injector.registerLazySingleton<IFormularioService>(
    () => FormularioService(apiClient: injector<ApiClient>(instanceName: 'interno')),
  );
  // Controllers
  injector.registerFactory(
    () => UsuarioController(service: injector<IUsuarioService>()),
  );
  injector.registerFactory(
    () => DispositivoController(service: injector<IDispositivoService>()),
  );
  injector.registerFactory(
    () => AccesoController(service: injector<IAccesoService>()),
  );
  injector.registerFactory(
    () => DispositivoUbicacionController(
        service: injector<IDispositivoUbicacionService>()),
  );
  injector.registerFactory(
    () => FamiliaController(service: injector<IFamiliaService>()),
  );
  injector.registerFactory(
    () => EquipoController(service: injector<IEquipoService>()),
  );
  injector.registerFactory(
    () => AuxiliaresController(service: injector<IAuxiliaresService>()),
  );
  injector.registerFactory(
    () => FormularioController(service: injector<IFormularioService>()),
  );
}
