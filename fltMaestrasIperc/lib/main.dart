import 'package:flutter/material.dart';
import 'package:flutter_prueba/app_config.dart';
import 'package:flutter_prueba/controllers/usuario_controller.dart';
import 'package:flutter_prueba/controllers/dispositivo_controller.dart';
import 'package:flutter_prueba/controllers/dispositivo_ubicacion_controller.dart';
import 'package:flutter_prueba/controllers/acceso_controller.dart';
import 'package:flutter_prueba/controllers/familia_controller.dart';
import 'package:flutter_prueba/controllers/equipo_controller.dart';
import 'package:flutter_prueba/controllers/auxiliares_controller.dart';
import 'package:flutter_prueba/controllers/formulario_controller.dart';
import 'package:flutter_prueba/core/routes/app_routes.dart';
import 'package:flutter_prueba/di/injector.dart';
import 'package:flutter_prueba/views/init_page.dart';
import 'package:provider/provider.dart';

// Variable global para guardar configuración
late AppConfig appConfig;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  appConfig = await loadConfig(isDev: MODO_DESARROLLO_SIN_TOKEN);

  setupInjector();

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => injector<UsuarioController>()),
        ChangeNotifierProvider(create: (_) => injector<DispositivoController>()),
        ChangeNotifierProvider(create: (_) => injector<DispositivoUbicacionController>()),
        ChangeNotifierProvider(create: (_) => injector<AccesoController>()),
        ChangeNotifierProvider(create: (_) => injector<FamiliaController>()),
        ChangeNotifierProvider(create: (_) => injector<EquipoController>()),
        ChangeNotifierProvider(create: (_) => injector<AuxiliaresController>()),
        ChangeNotifierProvider(create: (_) => injector<FormularioController>()),
      ],
      child: MaterialApp(
        title: 'MCP Control de Ingreso',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        home: const InitPage(),
        onGenerateRoute: AppRoutes.generateRoute,
      ),
    );
  }
}
