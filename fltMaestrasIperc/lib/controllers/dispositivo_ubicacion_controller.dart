import 'package:flutter/material.dart';
import 'package:flutter_prueba/models/dispositivo_ubicacion_model.dart';
import 'package:flutter_prueba/services/dispositivo_ubicacion_service.dart';

class DispositivoUbicacionController extends ChangeNotifier {
  final IDispositivoUbicacionService service;

  DispositivoUbicacionController({required this.service});

  List<DispositivoUbicacionModel> items = [];
  bool isLoading = false;
  String? error;

  Future<void> listar({int? inEstado}) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      items = await service.listar(inEstado: inEstado);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> registrar(DispositivoUbicacionModel dispositivoUbicacion) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      await service.registrar(dispositivoUbicacion);
      await listar();
    } catch (e) {
      error = e.toString();
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> actualizar(DispositivoUbicacionModel dispositivoUbicacion) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      await service.actualizar(dispositivoUbicacion);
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
