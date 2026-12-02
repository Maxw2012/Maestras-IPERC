import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/usuario_controller.dart';
import '../controllers/acceso_controller.dart';
import '../core/routes/app_routes.dart';
import 'package:package_chinalco_flutter/package_chinalco_flutter.dart';

// Modo desarrollo: salta validación de token y va directo a la app
const bool MODO_DESARROLLO_SIN_TOKEN = true;

String? getTokenFromUrl() {
  final uri = Uri.base;
  final queryToken = uri.queryParameters['token']?.trim();
  if (queryToken != null && queryToken.isNotEmpty) return queryToken;

  // "/#/?token=SkNBU1RJTExP~NTY2MjQ=~1760446787"
  final fragment = uri.fragment;

  if (fragment.isEmpty) return null;

  final fragmentUri = Uri.tryParse(fragment);
  final fragmentToken = fragmentUri?.queryParameters['token']?.trim();
  if (fragmentToken != null && fragmentToken.isNotEmpty) return fragmentToken;

  final tokenKey = "token=";
  final startIndex = fragment.indexOf(tokenKey);
  if (startIndex == -1) return null;

  var tokenPart = fragment.substring(startIndex + tokenKey.length);

  final ampIndex = tokenPart.indexOf('&');
  if (ampIndex != -1) {
    tokenPart = tokenPart.substring(0, ampIndex);
  }

  return tokenPart.trim();
}

class InitPage extends StatefulWidget {
  const InitPage({super.key});

  @override
  State<InitPage> createState() => _InitPageState();
}

class _InitPageState extends State<InitPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _initSesion();
    });
  }

  Future<void> _initSesion() async {
    try {
      // ⚠️ MODO DESARROLLO: Saltar validación de token
      if (MODO_DESARROLLO_SIN_TOKEN) {
        debugPrint("🔧 MODO DESARROLLO: Saltando validación de token");
        final usuarioCtrl = context.read<UsuarioController>();
        // Crear sesión de prueba
        final sesionDesarrollo = McpEntidadSesion(
          inSesion: DateTime.now().millisecondsSinceEpoch.toString(),
          inPersona: "56624",
          vcApellidoPaterno: "Castillo",
          vcApellidoMaterno: "Moron",
          vcPrimerNombre: "Julio",
          vcSegundoNombre: "cesar",
          vcUsuario: "jcastillo",
          vcToken: "dev_token_${DateTime.now().millisecondsSinceEpoch}",
        );
        usuarioCtrl.setSesion(sesionDesarrollo);
        _navigateTo(AppRoutes.controlIngreso);
        return;
      }

      // ✅ MODO PRODUCCIÓN: Validar token normalmente
      final usuarioCtrl = context.read<UsuarioController>();
      final token = getTokenFromUrl();
      debugPrint('🔑 Token extraído de URL: $token');

      // Sin token, acceso denegado
      if (token == null || token.isEmpty) {
        debugPrint('❌ No hay token, redirigiendo a no-access');
        _navigateTo(AppRoutes.noAccess);
        return;
      }

      // Validar token con API
      debugPrint('📡 Llamando a McpApiAuth.getSesion con token...');
      final sesion = await McpApiAuth.getSesion(
        pstrToken: token,
        isDev: MODO_DESARROLLO_SIN_TOKEN,
      );

      if (!mounted) return;

      debugPrint(
          '📦 Respuesta de getSesion: ${sesion != null ? "Sesión obtenida" : "NULL"}');

      if (sesion != null) {
        const encoder = JsonEncoder.withIndent('  ');
        debugPrint('✅ SESSION: ${encoder.convert(sesion.toJson())}');

        usuarioCtrl.setSesion(sesion);
        debugPrint('✅ Sesión guardada');

        // Validar que el usuario tenga acceso tipo Administrador (8)
        final inPersona = int.tryParse(sesion.inPersona);
        if (inPersona == null) {
          debugPrint('❌ inPersona inválido en sesión');
          _navigateTo(AppRoutes.noAccess);
          return;
        }

        debugPrint('🔍 Validando acceso para inPersona: $inPersona');
        final accesoCtrl = context.read<AccesoController>();
        await accesoCtrl.listar();

        // Filtrar accesos válidos (inPersonal != 0, inTipoAcceso == 8, inEstado == 1)
        final accesosValidos = accesoCtrl.items
            .where(
              (acceso) =>
                  acceso.inPersonal != 0 &&
                  acceso.inTipoAcceso == 8 &&
                  acceso.inEstado == 1,
            )
            .toList();

        debugPrint(
            '📋 Total accesos administrador válidos (activos): ${accesosValidos.length}');

        // Buscar si existe un acceso para el usuario actual en la lista de válidos
        final accesoEncontrado = accesosValidos.firstWhere(
          (acceso) => acceso.inPersonal == inPersona,
          orElse: () =>
              accesoCtrl.items.first, // dummy que no cumple condiciones
        );

        // Verificar si encontramos el acceso en la lista de válidos
        final tieneAcceso = accesosValidos.any(
          (acceso) => acceso.inPersonal == inPersona,
        );

        if (tieneAcceso) {
          debugPrint(
              '✅ Usuario tiene acceso Administrador activo (inPersonal: ${accesoEncontrado.inPersonal}, inTipoAcceso: ${accesoEncontrado.inTipoAcceso}, inEstado: ${accesoEncontrado.inEstado})');
          _navigateTo(AppRoutes.controlIngreso);
        } else {
          debugPrint(
              '❌ Usuario no tiene acceso Administrador activo o no existe registro');
          _navigateTo(AppRoutes.noAccess);
        }
      } else {
        // Token inválido, acceso denegado
        debugPrint('❌ Sesión NULL, token inválido, redirigiendo a no-access');
        _navigateTo(AppRoutes.noAccess);
      }
    } catch (e) {
      debugPrint("Error al validar token: $e");
      // Error en validación, acceso denegado
      _navigateTo(AppRoutes.noAccess);
    }
  }

  void _navigateTo(String routeName) {
    if (!mounted) return;
    Navigator.of(context).pushReplacementNamed(routeName);
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: CircularProgressIndicator(),
      ),
    );
  }
}
