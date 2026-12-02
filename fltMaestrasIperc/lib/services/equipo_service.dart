import 'package:flutter_prueba/core/network/api_client.dart';
import 'package:flutter_prueba/models/equipo_model.dart';

abstract class IEquipoService {
  Future<List<EquipoModel>> listar({String? vcBuscar});
  Future<EquipoModel?> obtener(int inActivoFijo);
  Future<bool> registrar(EquipoModel equipo, {String? vcUsuario});
  Future<bool> actualizar(EquipoModel equipo, {String? vcUsuario});
}

class EquipoService implements IEquipoService {
  final ApiClient apiClient;

  EquipoService({required this.apiClient});

  @override
  Future<List<EquipoModel>> listar({String? vcBuscar}) async {
    try {
      final response = await apiClient.dio.get(
        '/equipo/consultar',
        queryParameters: {
          'vcBuscar': vcBuscar,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        final List<dynamic> data = body is List ? body : (body['data'] ?? []);
        return data.map((e) => EquipoModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      print('Error en listar equipos: $e');
      return [];
    }
  }

  @override
  Future<EquipoModel?> obtener(int inActivoFijo) async {
    try {
      final response = await apiClient.dio.get('/equipo/obtener/$inActivoFijo');

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        final data = body is Map<String, dynamic> ? body['data'] : null;
        if (data is Map<String, dynamic>) {
          return EquipoModel.fromJson(data);
        }
      }
      return null;
    } catch (e) {
      print('Error en obtener equipo: $e');
      return null;
    }
  }

  @override
  Future<bool> registrar(EquipoModel equipo, {String? vcUsuario}) async {
    try {
      final response = await apiClient.dio.post(
        '/equipo/insertar',
        queryParameters: {
          if (vcUsuario != null && vcUsuario.isNotEmpty) 'vcUsuario': vcUsuario,
        },
        data: equipo.toJson(),
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        if (body is Map<String, dynamic>) {
          final success = body['isSuccessful'] ?? body['success'] ?? false;
          if (success != true) {
            throw Exception(body['message'] ?? 'Error al registrar equipo');
          }
          return true;
        }
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print('Error en registrar equipo: $e');
      rethrow;
    }
  }

  @override
  Future<bool> actualizar(EquipoModel equipo, {String? vcUsuario}) async {
    try {
      final response = await apiClient.dio.put(
        '/equipo/actualizar',
        queryParameters: {
          if (vcUsuario != null && vcUsuario.isNotEmpty) 'vcUsuario': vcUsuario,
        },
        data: equipo.toJson(),
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        if (body is Map<String, dynamic>) {
          final success = body['isSuccessful'] ?? body['success'] ?? false;
          if (success != true) {
            throw Exception(body['message'] ?? 'Error al actualizar equipo');
          }
          return true;
        }
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print('Error en actualizar equipo: $e');
      rethrow;
    }
  }
}
