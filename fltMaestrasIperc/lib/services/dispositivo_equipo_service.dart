import 'package:flutter_prueba/core/network/api_client.dart';
import 'package:flutter_prueba/models/dispositivo_equipo_model.dart';

abstract class IDispositivoEquipoService {
  Future<List<DispositivoEquipoModel>> listar({String? vcBuscar});
  Future<DispositivoEquipoModel?> obtener(int inDispositivoEquipo);
  Future<bool> registrar(DispositivoEquipoModel dispositivoEquipo, {String? vcUsuario});
  Future<bool> actualizar(DispositivoEquipoModel dispositivoEquipo, {String? vcUsuario});
  Future<bool> eliminar(int inDispositivoEquipo, {String? vcUsuario});
}

class DispositivoEquipoService implements IDispositivoEquipoService {
  final ApiClient apiClient;

  DispositivoEquipoService({required this.apiClient});

  @override
  Future<List<DispositivoEquipoModel>> listar({String? vcBuscar}) async {
    try {
      final response = await apiClient.dio.get(
        '/dispositivoequipo/consultar',
        queryParameters: {
          'vcBuscar': vcBuscar,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        final List<dynamic> data = body is List ? body : (body['data'] ?? []);
        return data.map((e) => DispositivoEquipoModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      print('Error en listar dispositivo-equipo: $e');
      return [];
    }
  }

  @override
  Future<DispositivoEquipoModel?> obtener(int inDispositivoEquipo) async {
    try {
      final response = await apiClient.dio.get('/dispositivoequipo/obtener/$inDispositivoEquipo');

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        final data = body is Map<String, dynamic> ? body['data'] : null;
        if (data is Map<String, dynamic>) {
          return DispositivoEquipoModel.fromJson(data);
        }
      }
      return null;
    } catch (e) {
      print('Error en obtener dispositivo-equipo: $e');
      return null;
    }
  }

  @override
  Future<bool> registrar(DispositivoEquipoModel dispositivoEquipo, {String? vcUsuario}) async {
    try {
      final response = await apiClient.dio.post(
        '/dispositivoequipo/insertar',
        queryParameters: {
          if (vcUsuario != null && vcUsuario.isNotEmpty) 'vcUsuario': vcUsuario,
        },
        data: dispositivoEquipo.toJson(),
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        if (body is Map<String, dynamic>) {
          final success = body['isSuccessful'] ?? body['success'] ?? false;
          if (success != true) {
            throw Exception(body['message'] ?? 'Error al registrar asignación');
          }
          return true;
        }
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print('Error en registrar dispositivo-equipo: $e');
      rethrow;
    }
  }

  @override
  Future<bool> actualizar(DispositivoEquipoModel dispositivoEquipo, {String? vcUsuario}) async {
    try {
      final response = await apiClient.dio.put(
        '/dispositivoequipo/actualizar',
        queryParameters: {
          if (vcUsuario != null && vcUsuario.isNotEmpty) 'vcUsuario': vcUsuario,
        },
        data: dispositivoEquipo.toJson(),
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        if (body is Map<String, dynamic>) {
          final success = body['isSuccessful'] ?? body['success'] ?? false;
          if (success != true) {
            throw Exception(body['message'] ?? 'Error al actualizar asignación');
          }
          return true;
        }
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print('Error en actualizar dispositivo-equipo: $e');
      rethrow;
    }
  }

  @override
  Future<bool> eliminar(int inDispositivoEquipo, {String? vcUsuario}) async {
    try {
      final response = await apiClient.dio.delete(
        '/dispositivoequipo/eliminar/$inDispositivoEquipo',
        queryParameters: {
          if (vcUsuario != null && vcUsuario.isNotEmpty) 'vcUsuario': vcUsuario,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        if (body is Map<String, dynamic>) {
          final success = body['isSuccessful'] ?? body['success'] ?? false;
          if (success != true) {
            throw Exception(body['message'] ?? 'Error al eliminar asignación');
          }
          return true;
        }
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print('Error en eliminar dispositivo-equipo: $e');
      rethrow;
    }
  }
}