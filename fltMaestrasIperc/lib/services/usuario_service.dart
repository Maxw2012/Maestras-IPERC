import 'package:dio/dio.dart';
import 'package:flutter_prueba/core/network/api_client.dart';
import '../models/usuario_model.dart';

abstract class IUsuarioService {
  Future<List<UsuarioModel>> listarUsuarios();
  Future<bool> registrarUsuario(UsuarioModel usuario);
  Future<bool> actualizarUsuario(UsuarioModel usuario);
  Future<UsuarioModel?> obtenerUsuarioPorEstado(String usuario);
}

class UsuarioService implements IUsuarioService {
  final ApiClient apiClient;

  UsuarioService({required this.apiClient});

  @override
  Future<List<UsuarioModel>> listarUsuarios() async {
    final response = await apiClient.dio.get("/usuario/ListarUsuario");

    final List<dynamic> data = response.data;
    return data.map((e) => UsuarioModel.fromJson(e)).toList();
  }

  @override
  Future<bool> registrarUsuario(UsuarioModel usuario) async {
    final response = await apiClient.dio.post(
      "/usuario/RegistrarUsuario",
      data: usuario.toJson(),
    );

    return response.statusCode == 200;
  }

  @override
  Future<bool> actualizarUsuario(UsuarioModel usuario) async {
    final response = await apiClient.dio.post(
      "/usuario/ActualizarUsuario",
      data: usuario.toJson(),
    );

    return response.statusCode == 200;
  }

  @override
  Future<UsuarioModel?> obtenerUsuarioPorEstado(String usuario) async {
    try {
      final response = await apiClient.dio.get(
        "/usuario/ObtenerUsuarioPorEstado",
        queryParameters: {"vcUsuario": usuario},
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = response.data;
        if (data is Map<String, dynamic>) {
          return UsuarioModel.fromJson(data);
        } else if (data is List && data.isNotEmpty) {
          // Por si el SP devuelve lista
          return UsuarioModel.fromJson(data.first);
        }
      }
      return null;
    } catch (e) {
      print("Error en obtenerUsuarioPorEstado: $e");
      return null;
    }
  }
}
