// core/routes/app_routes.dart
import 'package:flutter/material.dart';
import '../../views/auth/login_view.dart';
import '../../views/auth/no_access_view.dart';
import '../../views/control_ingreso/control_ingreso_view.dart';
import '../../views/mantenimiento/servicio_list_view.dart';
import '../../views/mantenimiento/ubicacion_list_view.dart';
import '../../views/mantenimiento/dispositivo_list_view.dart';
import '../../views/mantenimiento/dispositivo_ubicacion_list_view.dart';
import '../../views/mantenimiento/acceso_list_view.dart';
import '../../views/mantenimiento/maestro_list_view.dart';
import '../../views/mantenimiento/maestro_detalle_list_view.dart';
import '../../views/reportes/marcacion_reporte_view.dart';
import '../../views/personal_externo/personal_externo_list_view.dart';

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

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginView());
      case AppRoutes.noAccess:
        return MaterialPageRoute(builder: (_) => const NoAccessView());
      case AppRoutes.controlIngreso:
        return MaterialPageRoute(builder: (_) => const ControlIngresoView());
      case AppRoutes.servicio:
        return MaterialPageRoute(builder: (_) => const ServicioListView());
      case AppRoutes.ubicacion:
        return MaterialPageRoute(builder: (_) => const UbicacionListView());
      case AppRoutes.dispositivo:
        return MaterialPageRoute(builder: (_) => const DispositivoListView());
      case AppRoutes.dispositivoUbicacion:
        return MaterialPageRoute(builder: (_) => const DispositivoUbicacionListView());
      case AppRoutes.acceso:
        return MaterialPageRoute(builder: (_) => const AccesoListView());
      case AppRoutes.maestro:
        return MaterialPageRoute(builder: (_) => const MaestroListView());
      case AppRoutes.maestroDetalle:
        return MaterialPageRoute(builder: (_) => const MaestroDetalleListView());
      case AppRoutes.marcacionReporte:
        return MaterialPageRoute(builder: (_) => const MarcacionReporteView());
      case AppRoutes.personalExterno:
        return MaterialPageRoute(builder: (_) => const PersonalExternoListView());
      default:
        return MaterialPageRoute(builder: (_) => const ControlIngresoView());
    }
  }
}
