class DispositivoModel {
  final int? inDispositivo;
  final String vcMarca;
  final String vcMAC;
  final int inEstado;
  final String? vcUsuarioRegistro;
  final String? vcUsuarioModificacion;
  final String? dtFechaRegistro;
  final String? dtFechaModificacion;

  DispositivoModel({
    this.inDispositivo,
    required this.vcMarca,
    required this.vcMAC,
    required this.inEstado,
    this.vcUsuarioRegistro,
    this.vcUsuarioModificacion,
    this.dtFechaRegistro,
    this.dtFechaModificacion,
  });

  factory DispositivoModel.fromJson(Map<String, dynamic> json) {
    return DispositivoModel(
      inDispositivo: json['inDispositivo'],
      vcMarca: json['vcMarca'] ?? '',
      vcMAC: json['vcMAC'] ?? '',
      inEstado: json['inEstado'] ?? 1,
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
      if (inDispositivo != null) 'inDispositivo': inDispositivo,
      'vcMarca': vcMarca,
      'vcMAC': vcMAC,
      'inEstado': inEstado,
      if (vcUsuarioRegistro != null) 'vcUsuarioRegistro': vcUsuarioRegistro,
      if (vcUsuarioModificacion != null)
        'vcUsuarioModificacion': vcUsuarioModificacion,
    };
  }
}
