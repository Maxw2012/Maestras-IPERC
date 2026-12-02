class DispositivoUbicacionModel {
  final int? inDispositivoUbicacion;
  final int inDispositivo;
  final int inUbicacion;
  final String? dtFechaInicio;
  final String? dtFechaFinal;
  final int inEstado;
  final String? vcUsuarioRegistro;
  final String? vcUsuarioModificacion;
  final String? dtFechaRegistro;
  final String? dtFechaModificacion;
  // Campos adicionales para el listado
  final String? vcMarca;
  final String? vcMAC;
  final String? vcUbicacion;
  final String? vcServicio;

  DispositivoUbicacionModel({
    this.inDispositivoUbicacion,
    required this.inDispositivo,
    required this.inUbicacion,
    required this.dtFechaInicio,
    this.dtFechaFinal,
    required this.inEstado,
    this.vcUsuarioRegistro,
    this.vcUsuarioModificacion,
    this.dtFechaRegistro,
    this.dtFechaModificacion,
    this.vcMarca,
    this.vcMAC,
    this.vcUbicacion,
    this.vcServicio,
  });

  factory DispositivoUbicacionModel.fromJson(Map<String, dynamic> json) {
    return DispositivoUbicacionModel(
      inDispositivoUbicacion: json['inDispositivoUbicacion'],
      inDispositivo: json['inDispositivo'] ?? 0,
      inUbicacion: json['inUbicacion'] ?? 0,
      dtFechaInicio: json['dtFechaInicio']?.toString().isEmpty == true 
          ? null 
          : json['dtFechaInicio'],
      dtFechaFinal: json['dtFechaFinal']?.toString().isEmpty == true 
          ? null 
          : json['dtFechaFinal'],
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
      vcMarca: json['vcMarca'],
      vcMAC: json['vcMAC'],
      vcUbicacion: json['vcUbicacion'],
      vcServicio: json['vcServicio'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (inDispositivoUbicacion != null)
        'inDispositivoUbicacion': inDispositivoUbicacion,
      'inDispositivo': inDispositivo,
      'inUbicacion': inUbicacion,
      if (dtFechaInicio != null) 'dtFechaInicio': dtFechaInicio,
      if (dtFechaFinal != null) 'dtFechaFinal': dtFechaFinal,
      'inEstado': inEstado,
      if (vcUsuarioRegistro != null) 'vcUsuarioRegistro': vcUsuarioRegistro,
      if (vcUsuarioModificacion != null)
        'vcUsuarioModificacion': vcUsuarioModificacion,
    };
  }
}
