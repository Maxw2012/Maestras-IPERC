import 'package:flutter/material.dart';
import 'package:flutter_prueba/models/auxiliares_model.dart';
import 'package:flutter_prueba/services/auxiliares_service.dart';

class AuxiliaresController extends ChangeNotifier {
  final IAuxiliaresService service;

  AuxiliaresController({required this.service});

  List<ClaseModel> clases = [];
  List<SubclaseModel> subclases = [];
  List<MarcaModel> marcas = [];
  List<ModeloModel> modelos = [];
  bool cargando = false;

  Future<void> cargarClasesYSubclases() async {
    if (clases.isNotEmpty && subclases.isNotEmpty) return;
    try {
      cargando = true;
      notifyListeners();
      final results = await Future.wait([
        service.listarClases(),
        service.listarSubclases(),
      ]);
      clases = results[0] as List<ClaseModel>;
      subclases = results[1] as List<SubclaseModel>;
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  Future<void> cargarMarcasYModelos() async {
    if (marcas.isNotEmpty && modelos.isNotEmpty) return;
    try {
      cargando = true;
      notifyListeners();
      final results = await Future.wait([
        service.listarMarcas(),
        service.listarModelos(),
      ]);
      marcas = results[0] as List<MarcaModel>;
      modelos = results[1] as List<ModeloModel>;
    } finally {
      cargando = false;
      notifyListeners();
    }
  }

  List<SubclaseModel> subclasesPorClase(int? inClase) {
    if (inClase == null) return [];
    return subclases.where((s) => s.inClase == inClase).toList();
  }

  List<ModeloModel> modelosPorMarca(int? inMarca) {
    if (inMarca == null) return [];
    return modelos.where((m) => m.inMarca == inMarca).toList();
  }
}
