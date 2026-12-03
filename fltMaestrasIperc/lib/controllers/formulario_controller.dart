import 'package:flutter/material.dart';
import 'package:flutter_prueba/models/formulario_model.dart';
import 'package:flutter_prueba/services/formulario_service.dart';

class FormularioController extends ChangeNotifier {
  final IFormularioService service;

  FormularioController({required this.service});

  List<FormularioModel> formularios = [];
  bool cargando = false;
  String? error;

  Future<void> listar({
    String? vcOperador,
    String? vcSupervisor,
    String? vcEstado,
  }) async {
    try {
      cargando = true;
      error = null;
      notifyListeners();

      formularios = await service.listar(
        vcOperador: vcOperador,
        vcSupervisor: vcSupervisor,
        vcEstado: vcEstado,
      );
    } catch (e) {
      error = e.toString();
    } finally {
      cargando = false;
      notifyListeners();
    }
  }
}
