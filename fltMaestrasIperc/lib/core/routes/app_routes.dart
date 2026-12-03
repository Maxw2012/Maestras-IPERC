// core/routes/app_routes.dart
import 'package:flutter/material.dart';
import '../../views/auth/login_view.dart';
import '../../views/auth/no_access_view.dart';
import '../../views/control_ingreso/control_ingreso_view.dart';
import '../../views/mantenimiento/dispositivo_list_view.dart';
import '../../views/mantenimiento/dispositivo_ubicacion_list_view.dart';
import '../../views/mantenimiento/acceso_list_view.dart';
import '../../views/mantenimiento/equipo_list_view.dart';
import '../../views/mantenimiento/familia_list_view.dart';
import '../../views/mantenimiento/formulario_list_view.dart';

class AppRoutes {
  static const String login = '/login';
  static const String noAccess = '/no-access';
  static const String controlIngreso = '/control-ingreso';
  static const String servicio = '/servicio';
  static const String ubicacion = '/ubicacion';
  static const String dispositivo = '/dispositivo';
  static const String dispositivoUbicacion = '/dispositivo-ubicacion';
  static const String acceso = '/acceso';
  static const String maestro = '/maestro';
  static const String maestroDetalle = '/maestro-detalle';
  static const String marcacionReporte = '/marcacion-reporte';
  static const String personalExterno = '/personal-externo';
  static const String equipo = '/equipo';
  static const String familia = '/familia';
  static const String formulario = '/formulario';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginView());
      case AppRoutes.noAccess:
        return MaterialPageRoute(builder: (_) => const NoAccessView());
      case AppRoutes.controlIngreso:
        return MaterialPageRoute(builder: (_) => const ControlIngresoView());
      case AppRoutes.dispositivo:
        return MaterialPageRoute(builder: (_) => const DispositivoListView());
      case AppRoutes.dispositivoUbicacion:
        return MaterialPageRoute(builder: (_) => const DispositivoUbicacionListView());
      case AppRoutes.acceso:
        return MaterialPageRoute(builder: (_) => const AccesoListView());
      case AppRoutes.equipo:
        return MaterialPageRoute(builder: (_) => const EquipoListView());
      case AppRoutes.familia:
        return MaterialPageRoute(builder: (_) => const FamiliaListView());
      case AppRoutes.formulario:
        return MaterialPageRoute(builder: (_) => const FormularioListView());
      default:
        return MaterialPageRoute(builder: (_) => const ControlIngresoView());
    }
  }
}
