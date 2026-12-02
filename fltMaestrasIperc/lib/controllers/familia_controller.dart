import 'package:flutter/material.dart';
import 'package:flutter_prueba/models/familia_model.dart';
import 'package:flutter_prueba/services/familia_service.dart';

class FamiliaController extends ChangeNotifier {
  final IFamiliaService service;

  FamiliaController({required this.service});

  List<FamiliaModel> familias = [];
  bool cargando = false;
  String? error;

  Future<void> listar({String? vcBuscar}) async {
    try {
      cargando = true;
      error = null;
      notifyListeners();

      familias = await service.listar(vcBuscar: vcBuscar);
    } catch (e) {
      error = e.toString();
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<bool> registrar(FamiliaModel familia, {String? vcUsuario}) async {
    try {
      cargando = true;
      notifyListeners();

      final success = await service.registrar(familia, vcUsuario: vcUsuario);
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

  Future<bool> actualizar(FamiliaModel familia, {String? vcUsuario}) async {
    try {
      cargando = true;
      notifyListeners();

      final success = await service.actualizar(familia, vcUsuario: vcUsuario);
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
