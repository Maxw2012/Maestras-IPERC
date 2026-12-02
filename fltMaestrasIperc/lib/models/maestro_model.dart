class MaestroModel {
  final int? inMaestro;
  final String vcNombre;
  final String? vcDescripcion;
  final String chEditable;
  final String chActivo;
  final String? vcUsuarioRegistro;
  final String? dtFechaRegistro;
  final String? vcUsuarioModifica;
  final String? dtFechaModifica;

  MaestroModel({
    this.inMaestro,
    required this.vcNombre,
    this.vcDescripcion,
    required this.chEditable,
    required this.chActivo,
    this.vcUsuarioRegistro,
    this.dtFechaRegistro,
    this.vcUsuarioModifica,
    this.dtFechaModifica,
  });

  factory MaestroModel.fromJson(Map<String, dynamic> json) {
    return MaestroModel(
      inMaestro: json['inMaestro'],
      vcNombre: json['vcNombre'] ?? '',
      vcDescripcion: json['vcDescripcion'],
      chEditable: json['chEditable'] ?? 'S',
      chActivo: json['chActivo'] ?? 'S',
      vcUsuarioRegistro: json['vcUsuarioRegistro']?.toString().isEmpty == true
          ? null
          : json['vcUsuarioRegistro'],
      dtFechaRegistro: json['dtFechaRegistro']?.toString().isEmpty == true
          ? null
          : json['dtFechaRegistro'],
      vcUsuarioModifica: json['vcUsuarioModifica']?.toString().isEmpty == true
          ? null
          : json['vcUsuarioModifica'],
      dtFechaModifica: json['dtFechaModifica']?.toString().isEmpty == true
          ? null
          : json['dtFechaModifica'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (inMaestro != null) 'inMaestro': inMaestro,
      'vcNombre': vcNombre,
      if (vcDescripcion != null) 'vcDescripcion': vcDescripcion,
      'chEditable': chEditable,
      'chActivo': chActivo,
      if (vcUsuarioRegistro != null) 'vcUsuarioRegistro': vcUsuarioRegistro,
      if (vcUsuarioModifica != null) 'vcUsuarioModifica': vcUsuarioModifica,
    };
  }
}
