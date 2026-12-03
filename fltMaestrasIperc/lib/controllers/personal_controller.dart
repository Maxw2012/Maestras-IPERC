import 'package:flutter/material.dart';
import '../models/entidad_personal_model.dart';
import '../services/personal_service.dart';

class PersonalController with ChangeNotifier {
  final IPersonalService _service;

  PersonalController(this._service);

  List<EntidadPersonal> _resultados = [];
  bool _isLoading = false;
  String? _error;

  List<EntidadPersonal> get resultados => _resultados;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> buscar(String filtro) async {
    if (filtro.trim().isEmpty) {
      _resultados = [];
      _error = null;
      notifyListeners();
      return;
    }

    print('🔍 Buscando personal con filtro: $filtro');
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _resultados = await _service.buscar(filtro);
      _error = null;
      print('✅ Resultados obtenidos: ${_resultados.length}');
      if (_resultados.isNotEmpty) {
        print('Primera persona: ${_resultados.first.vcNombreCompleto}');
      }
    } catch (e) {
      print('❌ Error en búsqueda: $e');
      _error = e.toString();
      _resultados = [];
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  void limpiar() {
    _resultados = [];
    _error = null;
    notifyListeners();
  }
}
