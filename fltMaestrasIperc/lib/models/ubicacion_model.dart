class UbicacionModel {
  final int? inUbicacion;
  final int inServicio;
  final String vcUbicacion;
  final int inEstado;
  final bool? inMostrarOpciones;
  final String? vcUsuarioRegistro;
  final String? vcUsuarioModificacion;
  final String? dtFechaRegistro;
  final String? dtFechaModificacion;
  final String? vcServicio; // Para mostrar en el listado

  UbicacionModel({
    this.inUbicacion,
    required this.inServicio,
    required this.vcUbicacion,
    required this.inEstado,
    this.inMostrarOpciones,
    this.vcUsuarioRegistro,
    this.vcUsuarioModificacion,
    this.dtFechaRegistro,
    this.dtFechaModificacion,
    this.vcServicio,
  });

  factory UbicacionModel.fromJson(Map<String, dynamic> json) {
    return UbicacionModel(
      inUbicacion: json['inUbicacion'],
      inServicio: json['inServicio'] ?? 0,
      vcUbicacion: json['vcUbicacion'] ?? '',
      inEstado: json['inEstado'] ?? 1,
      inMostrarOpciones: json['inMostrarOpciones'],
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
      vcServicio: json['vcServicio'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (inUbicacion != null) 'inUbicacion': inUbicacion,
      'inServicio': inServicio,
      'vcUbicacion': vcUbicacion,
      'inEstado': inEstado,
      'inMostrarOpciones': inMostrarOpciones ?? true,
      if (vcUsuarioRegistro != null) 'vcUsuarioRegistro': vcUsuarioRegistro,
      if (vcUsuarioModificacion != null)
        'vcUsuarioModificacion': vcUsuarioModificacion,
    };
  }
}
