import 'package:flutter_prueba/core/network/api_client.dart';
import 'package:flutter_prueba/models/dispositivo_model.dart';

abstract class IDispositivoService {
  Future<List<DispositivoModel>> listar({String? vcBuscar});
  Future<DispositivoModel?> obtener(int inDispositivo);
  Future<int?> registrar(DispositivoModel dispositivo, String vcUsuario);
  Future<bool> actualizar(DispositivoModel dispositivo, String vcUsuario);
  Future<bool> eliminar(int inDispositivo, String vcUsuario);
}

class DispositivoService implements IDispositivoService {
  final ApiClient apiClient;

  DispositivoService({required this.apiClient});

  // Lee una clave del JSON sin importar si viene en PascalCase o camelCase
  dynamic _get(Map<String, dynamic> json, String key) {
    final lower = key[0].toLowerCase() + key.substring(1);
    return json[key] ?? json[lower];
  }

  @override
  Future<List<DispositivoModel>> listar({String? vcBuscar}) async {
    try {
      final response = await apiClient.dio.get(
        "/dispositivo/consultar",
        queryParameters: {
          if (vcBuscar != null && vcBuscar.isNotEmpty) "vcBuscar": vcBuscar,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = _get(response.data, "Data");
        if (data is List) {
          return data.map((e) => DispositivoModel.fromJson(e)).toList();
        }
      }
      return [];
    } catch (e) {
      print("Error en listar dispositivos: $e");
      return [];
    }
  }

  @override
  Future<DispositivoModel?> obtener(int inDispositivo) async {
    try {
      final response = await apiClient.dio.get(
        "/dispositivo/obtener/$inDispositivo",
      );

      if (response.statusCode == 200 && response.data != null) {
        final data = _get(response.data, "Data");
        if (data != null) {
          return DispositivoModel.fromJson(data);
        }
      }
      return null;
    } catch (e) {
      print("Error en obtener dispositivo: $e");
      return null;
    }
  }

  @override
  Future<int?> registrar(DispositivoModel dispositivo, String vcUsuario) async {
    try {
      final response = await apiClient.dio.post(
        "/dispositivo/insertar",
        queryParameters: {"vcUsuario": vcUsuario},
        data: dispositivo.toJson(),
      );

      if (response.statusCode == 200 && response.data != null) {
        final success = _get(response.data, "IsSuccessful") ?? false;
        if (!success) {
          throw Exception(
              _get(response.data, "Message") ?? 'Error al registrar dispositivo');
        }
        return _get(response.data, "Data") as int?;
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print("Error en registrar dispositivo: $e");
      rethrow;
    }
  }

  @override
  Future<bool> actualizar(DispositivoModel dispositivo, String vcUsuario) async {
    try {
      final response = await apiClient.dio.put(
        "/dispositivo/actualizar",
        queryParameters: {"vcUsuario": vcUsuario},
        data: dispositivo.toJson(),
      );

      if (response.statusCode == 200 && response.data != null) {
        final success = _get(response.data, "IsSuccessful") ?? false;
        if (!success) {
          throw Exception(
              _get(response.data, "Message") ?? 'Error al actualizar dispositivo');
        }
        return _get(response.data, "Data") == true;
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print("Error en actualizar dispositivo: $e");
      rethrow;
    }
  }

  @override
  Future<bool> eliminar(int inDispositivo, String vcUsuario) async {
    try {
      final response = await apiClient.dio.delete(
        "/dispositivo/eliminar/$inDispositivo",
        queryParameters: {"vcUsuario": vcUsuario},
      );

      if (response.statusCode == 200 && response.data != null) {
        final success = _get(response.data, "IsSuccessful") ?? false;
        if (!success) {
          throw Exception(
              _get(response.data, "Message") ?? 'Error al eliminar dispositivo');
        }
        return _get(response.data, "Data") == true;
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print("Error en eliminar dispositivo: $e");
      rethrow;
    }
  }
}