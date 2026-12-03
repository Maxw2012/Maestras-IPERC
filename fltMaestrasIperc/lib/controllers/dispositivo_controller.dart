import 'package:flutter/material.dart';
import 'package:flutter_prueba/models/dispositivo_model.dart';
import 'package:flutter_prueba/services/dispositivo_service.dart';

class DispositivoController extends ChangeNotifier {
  final IDispositivoService service;

  DispositivoController({required this.service});

  List<DispositivoModel> dispositivos = [];
  bool cargando = false;
  String? error;

  Future<void> listar({String? vcMAC}) async {
    try {
      cargando = true;
      error = null;
      notifyListeners();

      dispositivos = await service.listar(vcMAC: vcMAC);
    } catch (e) {
      error = e.toString();
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<bool> registrar(DispositivoModel dispositivo) async {
    try {
      cargando = true;
      notifyListeners();

      final success = await service.registrar(dispositivo);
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

  Future<bool> actualizar(DispositivoModel dispositivo) async {
    try {
      cargando = true;
      notifyListeners();

      final success = await service.actualizar(dispositivo);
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
