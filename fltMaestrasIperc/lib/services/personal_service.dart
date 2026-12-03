import '../core/network/api_client.dart';
import '../models/entidad_personal_model.dart';

abstract class IPersonalService {
  Future<List<EntidadPersonal>> buscar(String filtro);
}

class PersonalService implements IPersonalService {
  final ApiClient apiClient;

  PersonalService({required this.apiClient});

  @override
  Future<List<EntidadPersonal>> buscar(String filtro) async {
    try {
      final response = await apiClient.dio.post(
        "/WAPersonaBusqueda/Buscar",
        data: {
          "texto": filtro,
        },
      );

      if (response.data['success'] == true) {
        final List<dynamic> data = response.data['data'] ?? [];
        return data.map((json) => EntidadPersonal.fromMap(json)).toList();
      } else {
        throw Exception(response.data['message'] ?? 'Error al buscar personal');
      }
    } catch (e) {
      rethrow;
    }
  }
}
