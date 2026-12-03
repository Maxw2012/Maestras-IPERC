import 'package:flutter_prueba/core/network/api_client.dart';
import 'package:flutter_prueba/models/formulario_model.dart';

abstract class IFormularioService {
  Future<List<FormularioModel>> listar({
    String? vcOperador,
    String? vcSupervisor,
    String? vcEstado,
  });
}

class FormularioService implements IFormularioService {
  final ApiClient apiClient;

  FormularioService({required this.apiClient});

  @override
  Future<List<FormularioModel>> listar({
    String? vcOperador,
    String? vcSupervisor,
    String? vcEstado,
  }) async {
    try {
      final response = await apiClient.dio.get(
        '/formulario/consultar',
        queryParameters: {
          if (vcOperador != null && vcOperador.isNotEmpty)
            'vcOperador': vcOperador,
          if (vcSupervisor != null && vcSupervisor.isNotEmpty)
            'vcSupervisor': vcSupervisor,
          if (vcEstado != null && vcEstado.isNotEmpty) 'vcEstado': vcEstado,
        },
      );

      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        final List<dynamic> data = body is List ? body : (body['data'] ?? []);
        return data.map((e) => FormularioModel.fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      print('Error en listar formularios: $e');
      return [];
    }
  }
}
