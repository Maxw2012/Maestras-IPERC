import 'package:flutter/material.dart';
import 'package:flutter_prueba/models/acceso_model.dart';
import 'package:flutter_prueba/services/acceso_service.dart';

class AccesoController extends ChangeNotifier {
  final IAccesoService service;

  AccesoController({required this.service});

  List<AccesoModel> items = [];
  bool isLoading = false;
  String? error;

  Future<void> listar(
      {String? vcNombre, int? inTipoAcceso, int? inEstado}) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      items = await service.listar(
        vcNombre: vcNombre,
        inTipoAcceso: inTipoAcceso,
        inEstado: inEstado,
      );
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> registrar(AccesoModel acceso) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      await service.registrar(acceso);
      await listar();
    } catch (e) {
      error = e.toString();
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> actualizar(AccesoModel acceso) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      await service.actualizar(acceso);
      await listar();
    } catch (e) {
      error = e.toString();
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
