import 'package:flutter/material.dart';
import 'package:flutter_prueba/models/equipo_model.dart';
import 'package:flutter_prueba/services/equipo_service.dart';

class EquipoController extends ChangeNotifier {
  final IEquipoService service;

  EquipoController({required this.service});

  List<EquipoModel> equipos = [];
  bool cargando = false;
  String? error;

  Future<void> listar({String? vcBuscar}) async {
    try {
      cargando = true;
      error = null;
      notifyListeners();

      equipos = await service.listar(vcBuscar: vcBuscar);
    } catch (e) {
      error = e.toString();
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<bool> registrar(EquipoModel equipo, {String? vcUsuario}) async {
    try {
      cargando = true;
      notifyListeners();

      final success = await service.registrar(equipo, vcUsuario: vcUsuario);
      if (success) {
        await listar();
      }
      return success;
    } catch (e) {
      error = e.toString();
      return false;
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<bool> actualizar(EquipoModel equipo, {String? vcUsuario}) async {
    try {
      cargando = true;
      notifyListeners();

      final success = await service.actualizar(equipo, vcUsuario: vcUsuario);
      if (success) {
        await listar();
      }
      return success;
    } catch (e) {
      error = e.toString();
      return false;
    } finally {
      cargando = false;
      notifyListeners();
    }
  }
}
