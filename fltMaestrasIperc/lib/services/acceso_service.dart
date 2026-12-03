import 'package:flutter_prueba/core/network/api_client.dart';
import 'package:flutter_prueba/models/acceso_model.dart';

abstract class IAccesoService {
  Future<List<AccesoModel>> listar(
      {String? vcNombre, int? inTipoAcceso, int? inEstado});
  Future<void> registrar(AccesoModel acceso);
  Future<void> actualizar(AccesoModel acceso);
}

class AccesoService implements IAccesoService {
  final ApiClient apiClient;

  AccesoService({required this.apiClient});

  @override
  Future<List<AccesoModel>> listar(
      {String? vcNombre, int? inTipoAcceso, int? inEstado}) async {
    try {
      final response = await apiClient.dio.post(
        '/WAAcceso/Listar',
        data: {
          if (vcNombre != null && vcNombre.isNotEmpty) 'vcNombre': vcNombre,
          if (inTipoAcceso != null) 'inTipoAcceso': inTipoAcceso,
          if (inEstado != null) 'inEstado': inEstado,
        },
      );

      if (response.data['success'] == true) {
        final List<dynamic> data = response.data['data'] ?? [];
        return data.map((json) => AccesoModel.fromJson(json)).toList();
      } else {
        throw Exception(response.data['message'] ?? 'Error al listar accesos');
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> registrar(AccesoModel acceso) async {
    try {
      final response = await apiClient.dio.post(
        '/WAAcceso/RegistrarAcceso',
        data: acceso.toJson(),
      );

      if (response.data['success'] != true) {
        throw Exception(
            response.data['message'] ?? 'Error al registrar acceso');
      }
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<void> actualizar(AccesoModel acceso) async {
    try {
      final response = await apiClient.dio.post(
        '/WAAcceso/ActualizarAcceso',
        data: acceso.toJson(),
      );

      if (response.data['success'] != true) {
        throw Exception(
            response.data['message'] ?? 'Error al actualizar acceso');
      }
    } catch (e) {
      rethrow;
    }
  }
}
