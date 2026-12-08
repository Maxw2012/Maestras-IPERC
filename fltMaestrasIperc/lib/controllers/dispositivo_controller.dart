import 'package:flutter/material.dart';
import 'package:flutter_prueba/models/dispositivo_model.dart';
import 'package:flutter_prueba/services/dispositivo_service.dart';

class DispositivoController extends ChangeNotifier {
  final IDispositivoService service;

  DispositivoController({required this.service});

  List<DispositivoModel> dispositivos = [];
  DispositivoModel? dispositivoSeleccionado;
  bool cargando = false;
  String? error;
  String? buscar;

  Future<void> listar({String? vcBuscar}) async {
    try {
      cargando = true;
      error = null;
      buscar = vcBuscar;
      notifyListeners();

      dispositivos = await service.listar(vcBuscar: vcBuscar);
    } catch (e) {
      error = e.toString();
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<DispositivoModel?> obtener(int inDispositivo) async {
    try {
      cargando = true;
      error = null;
      notifyListeners();

      dispositivoSeleccionado = await service.obtener(inDispositivo);
      return dispositivoSeleccionado;
    } catch (e) {
      error = e.toString();
      return null;
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<bool> registrar(DispositivoModel dispositivo, String vcUsuario) async {
    try {
      cargando = true;
      error = null;
      notifyListeners();

      final success = await service.registrar(dispositivo, vcUsuario: vcUsuario);
      if (success) {
        await listar(vcBuscar: buscar);
      }
      return success;
    } catch (e) {
      error = e.toString();
      rethrow;
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<bool> actualizar(DispositivoModel dispositivo, String vcUsuario) async {
    try {
      cargando = true;
      error = null;
      notifyListeners();

      final success = await service.actualizar(dispositivo, vcUsuario: vcUsuario);
      if (success) {
        await listar(vcBuscar: buscar);
      }
      return success;
    } catch (e) {
      error = e.toString();
      rethrow;
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<bool> eliminar(int inDispositivo, String vcUsuario) async {
    try {
      cargando = true;
      error = null;
      notifyListeners();

      final success = await service.eliminar(inDispositivo, vcUsuario: vcUsuario);
      if (success) {
        await listar(vcBuscar: buscar);
      }
      return success;
    } catch (e) {
      error = e.toString();
      rethrow;
    } finally {
      cargando = false;
      notifyListeners();
    }
  }
}