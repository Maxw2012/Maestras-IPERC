import 'package:flutter_prueba/core/network/api_client.dart';
import 'package:flutter_prueba/models/dispositivo_ubicacion_model.dart';

abstract class IDispositivoUbicacionService {
  Future<List<DispositivoUbicacionModel>> listar({int? inEstado});
  Future<bool> registrar(DispositivoUbicacionModel dispositivoUbicacion);
  Future<bool> actualizar(DispositivoUbicacionModel dispositivoUbicacion);
}

class DispositivoUbicacionService implements IDispositivoUbicacionService {
  final ApiClient apiClient;

  DispositivoUbicacionService({required this.apiClient});

  @override
  Future<List<DispositivoUbicacionModel>> listar({int? inEstado}) async {
    try {
      final response = await apiClient.dio.post(
        "/WADispositivoUbicacion/Listar",
        data: {"inEstado": inEstado},
      );

      if (response.statusCode == 200 && response.data != null) {
        final List<dynamic> data = response.data is List
            ? response.data
            : (response.data['data'] ?? []);
        return data.map((e) => DispositivoUbicacionModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      print("Error en listar dispositivo-ubicaciones: $e");
      return [];
    }
  }

  @override
  Future<bool> registrar(DispositivoUbicacionModel dispositivoUbicacion) async {
    try {
      final response = await apiClient.dio.post(
        "/WADispositivoUbicacion/RegistrarDispositivoUbicacion",
        data: dispositivoUbicacion.toJson(),
      );
      return response.statusCode == 200;
    } catch (e) {
      print("Error en registrar dispositivo-ubicacion: $e");
      return false;
    }
  }

  @override
  Future<bool> actualizar(
      DispositivoUbicacionModel dispositivoUbicacion) async {
    try {
      final response = await apiClient.dio.post(
        "/WADispositivoUbicacion/ActualizarDispositivoUbicacion",
        data: dispositivoUbicacion.toJson(),
      );
      return response.statusCode == 200;
    } catch (e) {
      print("Error en actualizar dispositivo-ubicacion: $e");
      return false;
    }
  }
}
