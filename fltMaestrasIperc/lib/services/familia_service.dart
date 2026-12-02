import 'package:flutter_prueba/core/network/api_client.dart';
import 'package:flutter_prueba/models/familia_model.dart';

abstract class IFamiliaService {
  Future<List<FamiliaModel>> listar({String? vcBuscar});
  Future<FamiliaModel?> obtener(int inFamilia);
  Future<bool> registrar(FamiliaModel familia, {String? vcUsuario});
  Future<bool> actualizar(FamiliaModel familia, {String? vcUsuario});
}

class FamiliaService implements IFamiliaService {
  final ApiClient apiClient;

  FamiliaService({required this.apiClient});

  @override
  Future<List<FamiliaModel>> listar({String? vcBuscar}) async {
    try {
      final response = await apiClient.dio.get(
        '/familia/consultar',
        queryParameters: {
          'vcBuscar': vcBuscar,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        final List<dynamic> data = body is List ? body : (body['data'] ?? []);
        return data.map((e) => FamiliaModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      print('Error en listar familias: $e');
      return [];
    }
  }

  @override
  Future<FamiliaModel?> obtener(int inFamilia) async {
    try {
      final response = await apiClient.dio.get('/familia/obtener/$inFamilia');

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        final data = body is Map<String, dynamic> ? body['data'] : null;
        if (data is Map<String, dynamic>) {
          return FamiliaModel.fromJson(data);
        }
      }
      return null;
    } catch (e) {
      print('Error en obtener familia: $e');
      return null;
    }
  }

  @override
  Future<bool> registrar(FamiliaModel familia, {String? vcUsuario}) async {
    try {
      final response = await apiClient.dio.post(
        '/familia/insertar',
        queryParameters: {
          if (vcUsuario != null && vcUsuario.isNotEmpty) 'vcUsuario': vcUsuario,
        },
        data: familia.toJson(),
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        if (body is Map<String, dynamic>) {
          final success = body['isSuccessful'] ?? body['success'] ?? false;
          if (success != true) {
            throw Exception(body['message'] ?? 'Error al registrar familia');
          }
          return true;
        }
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print('Error en registrar familia: $e');
      rethrow;
    }
  }

  @override
  Future<bool> actualizar(FamiliaModel familia, {String? vcUsuario}) async {
    try {
      final response = await apiClient.dio.put(
        '/familia/actualizar',
        queryParameters: {
          if (vcUsuario != null && vcUsuario.isNotEmpty) 'vcUsuario': vcUsuario,
        },
        data: familia.toJson(),
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        if (body is Map<String, dynamic>) {
          final success = body['isSuccessful'] ?? body['success'] ?? false;
          if (success != true) {
            throw Exception(body['message'] ?? 'Error al actualizar familia');
          }
          return true;
        }
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print('Error en actualizar familia: $e');
      rethrow;
    }
  }
}
