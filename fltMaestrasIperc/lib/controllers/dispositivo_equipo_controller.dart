import 'package:flutter/material.dart';
import 'package:flutter_prueba/models/dispositivo_equipo_model.dart';
import 'package:flutter_prueba/services/dispositivo_equipo_service.dart';

class DispositivoEquipoController extends ChangeNotifier {
  final IDispositivoEquipoService service;

  DispositivoEquipoController({required this.service});

  List<DispositivoEquipoModel> items = [];
  DispositivoEquipoModel? itemSeleccionado;
  bool isLoading = false;
  String? error;
  String? buscar;

  Future<void> listar({String? vcBuscar}) async {
    try {
      isLoading = true;
      error = null;
      buscar = vcBuscar;
      notifyListeners();

      items = await service.listar(vcBuscar: vcBuscar);
    } catch (e) {
      error = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<DispositivoEquipoModel?> obtener(int inDispositivoEquipo) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      itemSeleccionado = await service.obtener(inDispositivoEquipo);
      return itemSeleccionado;
    } catch (e) {
      error = e.toString();
      return null;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> registrar(DispositivoEquipoModel dispositivoEquipo, String vcUsuario) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      final success = await service.registrar(dispositivoEquipo, vcUsuario: vcUsuario);
      if (success) {
        await listar(vcBuscar: buscar);
      }
      return success;
    } catch (e) {
      error = e.toString();
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> actualizar(DispositivoEquipoModel dispositivoEquipo, String vcUsuario) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      final success = await service.actualizar(dispositivoEquipo, vcUsuario: vcUsuario);
      if (success) {
        await listar(vcBuscar: buscar);
      }
      return success;
    } catch (e) {
      error = e.toString();
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<bool> eliminar(int inDispositivoEquipo, String vcUsuario) async {
    try {
      isLoading = true;
      error = null;
      notifyListeners();

      final success = await service.eliminar(inDispositivoEquipo, vcUsuario: vcUsuario);
      if (success) {
        await listar(vcBuscar: buscar);
      }
      return success;
    } catch (e) {
      error = e.toString();
      rethrow;
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}