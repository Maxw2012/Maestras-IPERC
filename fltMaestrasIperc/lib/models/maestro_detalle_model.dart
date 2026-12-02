class MaestroDetalleModel {
  final int? inMaestroDetalle;
  final int inMaestro;
  final int? inDetalleRelacion;
  final int inValor;
  final String? chValor;
  final String? vcValor;
  final String? vcValor2;
  final String? vcValor3;
  final String? vcDescripcion;
  final String chActivo;
  final String? vcUsuarioRegistro;
  final String? dtFechaRegistro;
  final String? vcUsuarioModifica;
  final String? dtFechaModifica;

  MaestroDetalleModel({
    this.inMaestroDetalle,
    required this.inMaestro,
    this.inDetalleRelacion,
    required this.inValor,
    this.chValor,
    this.vcValor,
    this.vcValor2,
    this.vcValor3,
    this.vcDescripcion,
    required this.chActivo,
    this.vcUsuarioRegistro,
    this.dtFechaRegistro,
    this.vcUsuarioModifica,
    this.dtFechaModifica,
  });

  factory MaestroDetalleModel.fromJson(Map<String, dynamic> json) {
    return MaestroDetalleModel(
      inMaestroDetalle: json['inMaestroDetalle'],
      inMaestro: json['inMaestro'] ?? 0,
      inDetalleRelacion: json['inDetalleRelacion'],
      inValor: json['inValor'] ?? 0,
      chValor: json['chValor'],
      vcValor: json['vcValor'],
      vcValor2: json['vcValor2'],
      vcValor3: json['vcValor3'],
      vcDescripcion: json['vcDescripcion'],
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
      if (inMaestroDetalle != null) 'inMaestroDetalle': inMaestroDetalle,
      'inMaestro': inMaestro,
      if (inDetalleRelacion != null) 'inDetalleRelacion': inDetalleRelacion,
      'inValor': inValor,
      if (chValor != null) 'chValor': chValor,
      if (vcValor != null) 'vcValor': vcValor,
      if (vcValor2 != null) 'vcValor2': vcValor2,
      if (vcValor3 != null) 'vcValor3': vcValor3,
      if (vcDescripcion != null) 'vcDescripcion': vcDescripcion,
      'chActivo': chActivo,
      if (vcUsuarioRegistro != null) 'vcUsuarioRegistro': vcUsuarioRegistro,
      if (vcUsuarioModifica != null) 'vcUsuarioModifica': vcUsuarioModifica,
    };
  }
}
