import 'package:flutter_prueba/core/network/api_client.dart';
import 'package:flutter_prueba/models/auxiliares_model.dart';

abstract class IAuxiliaresService {
  Future<List<ClaseModel>> listarClases();
  Future<List<SubclaseModel>> listarSubclases();
  Future<List<MarcaModel>> listarMarcas();
  Future<List<ModeloModel>> listarModelos();
}

class AuxiliaresService implements IAuxiliaresService {
  final ApiClient apiClient;

  AuxiliaresService({required this.apiClient});

  Future<List<T>> _getList<T>(
    String path,
    T Function(Map<String, dynamic>) fromJson,
  ) async {
    try {
      final response = await apiClient.dio.get(path);
      if (response.statusCode == 200 && response.data != null) {
        final body = response.data;
        final List<dynamic> data = body is List ? body : (body['data'] ?? []);
        return data.map((e) => fromJson(e)).toList();
      }
      return [];
    } catch (e) {
      print('Error en $path: $e');
      return [];
    }
  }

  @override
  Future<List<ClaseModel>> listarClases() =>
      _getList('/auxiliares/clases', ClaseModel.fromJson);

  @override
  Future<List<SubclaseModel>> listarSubclases() =>
      _getList('/auxiliares/subclases', SubclaseModel.fromJson);

  @override
  Future<List<MarcaModel>> listarMarcas() =>
      _getList('/auxiliares/marcas', MarcaModel.fromJson);

  @override
  Future<List<ModeloModel>> listarModelos() =>
      _getList('/auxiliares/modelos', ModeloModel.fromJson);
}
