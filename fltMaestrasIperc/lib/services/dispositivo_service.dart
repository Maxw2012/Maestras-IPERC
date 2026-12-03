import 'package:flutter_prueba/core/network/api_client.dart';
import 'package:flutter_prueba/models/dispositivo_model.dart';

abstract class IDispositivoService {
  Future<List<DispositivoModel>> listar({String? vcMAC});
  Future<bool> registrar(DispositivoModel dispositivo);
  Future<bool> actualizar(DispositivoModel dispositivo);
}

class DispositivoService implements IDispositivoService {
  final ApiClient apiClient;

  DispositivoService({required this.apiClient});

  @override
  Future<List<DispositivoModel>> listar({String? vcMAC}) async {
    try {
      final response = await apiClient.dio.post(
        "/WADispositivo/Listar",
        data: {"vcMAC": vcMAC ?? ""},
      );

      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> data = response.data is List
            ? response.data
            : (response.data['data'] ?? []);
        return data.map((e) => DispositivoModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      print("Error en listar dispositivos: $e");
      return [];
    }
  }

  @override
  Future<bool> registrar(DispositivoModel dispositivo) async {
    try {
      final response = await apiClient.dio.post(
        "/WADispositivo/RegistrarDispositivo",
        data: dispositivo.toJson(),
      );
      
      if (response.statusCode == 200 && response.data != null) {
        final success = response.data['success'] ?? false;
        if (!success) {
          throw Exception(response.data['message'] ?? 'Error al registrar dispositivo');
        }
        return true;
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print("Error en registrar dispositivo: $e");
      rethrow;
    }
  }

  @override
  Future<bool> actualizar(DispositivoModel dispositivo) async {
    try {
      final response = await apiClient.dio.post(
        "/WADispositivo/ActualizarDispositivo",
        data: dispositivo.toJson(),
      );
      
      if (response.statusCode == 200 && response.data != null) {
        final success = response.data['success'] ?? false;
        if (!success) {
          throw Exception(response.data['message'] ?? 'Error al actualizar dispositivo');
        }
        return true;
      }
      throw Exception('Error en la respuesta del servidor');
    } catch (e) {
      print("Error en actualizar dispositivo: $e");
      rethrow;
    }
  }
}
