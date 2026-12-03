class ServicioModel {
  final int? inServicio;
  final String vcServicio;
  final int inEstado;
  final bool inCentroCosto;
  final String? vcUsuarioRegistro;
  final String? vcUsuarioModificacion;
  final String? dtFechaRegistro;
  final String? dtFechaModificacion;

  ServicioModel({
    this.inServicio,
    required this.vcServicio,
    required this.inEstado,
    required this.inCentroCosto,
    this.vcUsuarioRegistro,
    this.vcUsuarioModificacion,
    this.dtFechaRegistro,
    this.dtFechaModificacion,
  });

  factory ServicioModel.fromJson(Map<String, dynamic> json) {
    return ServicioModel(
      inServicio: json['inServicio'],
      vcServicio: json['vcServicio'] ?? '',
      inEstado: json['inEstado'] ?? 1,
      inCentroCosto: json['inCentroCosto'] ?? false,
      vcUsuarioRegistro: json['vcUsuarioRegistro']?.toString().isEmpty == true 
          ? null 
          : json['vcUsuarioRegistro'],
      vcUsuarioModificacion: json['vcUsuarioModificacion']?.toString().isEmpty == true 
          ? null 
          : json['vcUsuarioModificacion'],
      dtFechaRegistro: json['dtFechaRegistro']?.toString().isEmpty == true 
          ? null 
          : json['dtFechaRegistro'],
      dtFechaModificacion: json['dtFechaModificacion']?.toString().isEmpty == true 
          ? null 
          : json['dtFechaModificacion'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (inServicio != null) 'inServicio': inServicio,
      'vcServicio': vcServicio,
      'inEstado': inEstado,
      'inCentroCosto': inCentroCosto,
      if (vcUsuarioRegistro != null) 'vcUsuarioRegistro': vcUsuarioRegistro,
      if (vcUsuarioModificacion != null)
        'vcUsuarioModificacion': vcUsuarioModificacion,
    };
  }
}
