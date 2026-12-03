class ClaseModel {
  final int inClase;
  final String vcClase;
  final String? vcCodigoClase;

  ClaseModel({
    required this.inClase,
    required this.vcClase,
    this.vcCodigoClase,
  });

  factory ClaseModel.fromJson(Map<String, dynamic> json) {
    return ClaseModel(
      inClase: json['inClase'] ?? json['InClase'] ?? 0,
      vcClase: json['vcClase'] ?? json['VcClase'] ?? '',
      vcCodigoClase: json['vcCodigoClase'] ?? json['VcCodigoClase'],
    );
  }
}

class SubclaseModel {
  final int inSubclase;
  final int inClase;
  final String vcSubclase;
  final String? vcCodigoSubClase;

  SubclaseModel({
    required this.inSubclase,
    required this.inClase,
    required this.vcSubclase,
    this.vcCodigoSubClase,
  });

  factory SubclaseModel.fromJson(Map<String, dynamic> json) {
    return SubclaseModel(
      inSubclase: json['inSubclase'] ?? json['InSubclase'] ?? 0,
      inClase: json['inClase'] ?? json['InClase'] ?? 0,
      vcSubclase: json['vcSubclase'] ?? json['VcSubclase'] ?? '',
      vcCodigoSubClase: json['vcCodigoSubClase'] ?? json['VcCodigoSubClase'],
    );
  }
}

class MarcaModel {
  final int inMarca;
  final String vcMarca;

  MarcaModel({
    required this.inMarca,
    required this.vcMarca,
  });

  factory MarcaModel.fromJson(Map<String, dynamic> json) {
    return MarcaModel(
      inMarca: json['inMarca'] ?? json['InMarca'] ?? 0,
      vcMarca: json['vcMarca'] ?? json['VcMarca'] ?? '',
    );
  }
}

class ModeloModel {
  final int inModelo;
  final String vcModelo;
  final int inMarca;
  final String? vcDescripcion;

  ModeloModel({
    required this.inModelo,
    required this.vcModelo,
    required this.inMarca,
    this.vcDescripcion,
  });

  factory ModeloModel.fromJson(Map<String, dynamic> json) {
    return ModeloModel(
      inModelo: json['inModelo'] ?? json['InModelo'] ?? 0,
      vcModelo: json['vcModelo'] ?? json['VcModelo'] ?? '',
      inMarca: json['inMarca'] ?? json['InMarca'] ?? 0,
      vcDescripcion: json['vcDescripcion'] ?? json['VcDescripcion'],
    );
  }
}
