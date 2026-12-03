import 'package:flutter/material.dart';
import 'package:package_chinalco_flutter/package_chinalco_flutter.dart';
import '../models/usuario_model.dart';
import '../services/usuario_service.dart';

class UsuarioController extends ChangeNotifier {
  final IUsuarioService service;
  McpEntidadSesion? _sesion;

  UsuarioController({required this.service});

  final ValueNotifier<List<UsuarioModel>> usuarios = ValueNotifier([]);
  bool cargando = false;
  String? error;

  McpEntidadSesion? get sesion => _sesion;
  bool get isLoggedIn => _sesion != null;

  void setSesion(McpEntidadSesion? sesion) {
    _sesion = sesion;
    notifyListeners();
  }

  void clearSesion() {
    _sesion = null;
    notifyListeners();
  }

  Future<bool> loginUsuario(String usuario) async {
    try {
      cargando = true;
      notifyListeners();

      final usuarioData = await service.obtenerUsuarioPorEstado(usuario);

      if (usuarioData != null && usuarioData.bActivo) {
        final sesion = McpEntidadSesion(
            inSesion: DateTime.now().millisecondsSinceEpoch.toString(),
            inPersona: usuarioData.intIdUsuario.toString(),
            vcApellidoPaterno: usuarioData.vcNombreCompleto.split(" ").first,
            vcApellidoMaterno: "",
            vcPrimerNombre: usuarioData.vcUsuario,
            vcSegundoNombre: "",
            vcUsuario: usuarioData.vcUsuario,
            vcToken: "manual_${DateTime.now().millisecondsSinceEpoch}");

        setSesion(sesion);
        return true;
      }
      return false;
    } catch (e) {
      error = e.toString();
      return false;
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<void> listarUsuarios() async {
    try {
      cargando = true;
      error = null;
      notifyListeners();
      usuarios.value = await service.listarUsuarios();
    } catch (e) {
      error = e.toString();
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<void> registrarUsuario(UsuarioModel nuevoUsuario) async {
    final success = await service.registrarUsuario(nuevoUsuario);
    if (success) {
      await listarUsuarios();
    }
  }

  Future<void> actualizarUsuario(UsuarioModel nuevoUsuario) async {
    final success = await service.actualizarUsuario(nuevoUsuario);
    if (success) {
      await listarUsuarios();
    }
  }
}
