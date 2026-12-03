class FamiliaModel {
  final int? inFamilia;
  final int inSubclase;
  final int inClase;
  final String? vcClase;
  final String? vcSubclase;
  final String vcFamilia;
  final String vcCodigoFamilia;
  final String? vcCrea;
  final String? vcModifica;
  final String? dtCreacion;
  final String? dtFechaModificacion;

  FamiliaModel({
    this.inFamilia,
    required this.inSubclase,
    required this.inClase,
    this.vcClase,
    this.vcSubclase,
    required this.vcFamilia,
    required this.vcCodigoFamilia,
    this.vcCrea,
    this.vcModifica,
    this.dtCreacion,
    this.dtFechaModificacion,
  });

  factory FamiliaModel.fromJson(Map<String, dynamic> json) {
    final dtMod =
        json['dtModificacion'] ?? json['dtFechaModificacion'] ?? json['DtModificacion'];

    return FamiliaModel(
      inFamilia: json['inFamilia'] ?? json['InFamilia'],
      inSubclase: json['inSubclase'] ?? json['InSubclase'] ?? 0,
      inClase: json['inClase'] ?? json['InClase'] ?? 0,
      vcClase: json['vcClase']?.toString().isEmpty == true
          ? null
          : (json['vcClase'] ?? json['VcClase']),
      vcSubclase: json['vcSubclase']?.toString().isEmpty == true
          ? null
          : (json['vcSubclase'] ?? json['VcSubclase']),
      vcFamilia: json['vcFamilia'] ?? json['VcFamilia'] ?? '',
      vcCodigoFamilia:
          json['vcCodigoFamilia'] ?? json['VcCodigoFamilia'] ?? '',
      vcCrea: json['vcCrea']?.toString().isEmpty == true
          ? null
          : (json['vcCrea'] ?? json['VcCrea']),
      vcModifica: json['vcModifica']?.toString().isEmpty == true
          ? null
          : (json['vcModifica'] ?? json['VcModifica']),
      dtCreacion: json['dtCreacion']?.toString().isEmpty == true
          ? null
          : (json['dtCreacion'] ?? json['DtCreacion'])?.toString(),
          dtFechaModificacion:
            dtMod?.toString().isEmpty == true ? null : dtMod?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (inFamilia != null) 'InFamilia': inFamilia,
      'InSubclase': inSubclase,
      'InClase': inClase,
      'VcFamilia': vcFamilia,
      'VcCodigoFamilia': vcCodigoFamilia,
      if (vcCrea != null) 'VcCrea': vcCrea,
      if (vcModifica != null) 'VcModifica': vcModifica,
    };
  }
}
