import 'package:flutter_prueba/core/network/api_client.dart';
import 'package:flutter_prueba/models/dispositivo_model.dart';

abstract class IDispositivoService {
  Future<List<DispositivoModel>> listar({String? vcBuscar});
  Future<DispositivoModel?> obtener(int inDispositivo);
  Future<bool> registrar(DispositivoModel dispositivo, {String? vcUsuario});
  Future<bool> actualizar(DispositivoModel dispositivo, {String? vcUsuario});
  Future<bool> eliminar(int inDispositivo, {String? vcUsuario});
}

class DispositivoService implements IDispositivoService {
  final ApiClient apiClient;

  DispositivoService({required this.apiClient});

  @override
  Future<List<DispositivoModel>> listar({String? vcBuscar}) async {
    try {
      final response = await apiClient.dio.get(
        '/dispositivo/consultar',
        queryParameters: {
          'vcBuscar': vcBuscar,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        final List<dynamic> data = body is List ? body : (body['data'] ?? []);
        return data.map((e) => DispositivoModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      print('Error en listar dispositivos: $e');
      return [];
    }
  }

  @override
  Future<DispositivoModel?> obtener(int inDispositivo) async {
    try {
      final response = await apiClient.dio.get('/dispositivo/obtener/$inDispositivo');

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        final data = body is Map<String, dynamic> ? body['data'] : null;
        if (data is Map<String, dynamic>) {
          return DispositivoModel.fromJson(data);
        }
      }
      return null;
    } catch (e) {
      print('Error en obtener dispositivo: $e');
      return null;
    }
  }

  @override
  Future<bool> registrar(DispositivoModel dispositivo, {String? vcUsuario}) async {
    try {
      final response = await apiClient.dio.post(
        '/dispositivo/insertar',
        queryParameters: {
          if (vcUsuario != null && vcUsuario.isNotEmpty) 'vcUsuario': vcUsuario,
        },
        data: dispositivo.toJson(),
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        if (body is Map<String, dynamic>) {
          final success = body['isSuccessful'] ?? body['success'] ?? false;
          if (success != true) {
            throw Exception(body['message'] ?? 'Error al registrar dispositivo');
          }
          return true;
        }
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print('Error en registrar dispositivo: $e');
      rethrow;
    }
  }

  @override
  Future<bool> actualizar(DispositivoModel dispositivo, {String? vcUsuario}) async {
    try {
      final response = await apiClient.dio.put(
        '/dispositivo/actualizar',
        queryParameters: {
          if (vcUsuario != null && vcUsuario.isNotEmpty) 'vcUsuario': vcUsuario,
        },
        data: dispositivo.toJson(),
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        if (body is Map<String, dynamic>) {
          final success = body['isSuccessful'] ?? body['success'] ?? false;
          if (success != true) {
            throw Exception(body['message'] ?? 'Error al actualizar dispositivo');
          }
          return true;
        }
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print('Error en actualizar dispositivo: $e');
      rethrow;
    }
  }

  @override
  Future<bool> eliminar(int inDispositivo, {String? vcUsuario}) async {
    try {
      final response = await apiClient.dio.delete(
        '/dispositivo/eliminar/$inDispositivo',
        queryParameters: {
          if (vcUsuario != null && vcUsuario.isNotEmpty) 'vcUsuario': vcUsuario,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        if (body is Map<String, dynamic>) {
          final success = body['isSuccessful'] ?? body['success'] ?? false;
          if (success != true) {
            throw Exception(body['message'] ?? 'Error al eliminar dispositivo');
          }
          return true;
        }
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print('Error en eliminar dispositivo: $e');
      rethrow;
    }
  }
}