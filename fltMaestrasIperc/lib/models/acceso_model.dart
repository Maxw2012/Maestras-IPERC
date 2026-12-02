class AccesoModel {
  final int? inAcceso;
  final int inPersonal;
  final int inTipoAcceso;
  final int inEstado;
  final String? vcUsuarioRegistro;
  final String? vcUsuarioModificacion;
  final String? dtFechaRegistro;
  final String? dtFechaModificacion;
  // Campos adicionales del listado
  final String? vcNombres;
  final String? vcApellidoPaterno;
  final String? vcApellidoMaterno;
  final String? vcTipoAcceso;
  final String? nombreCompleto;

  AccesoModel({
    this.inAcceso,
    required this.inPersonal,
    required this.inTipoAcceso,
    required this.inEstado,
    this.vcUsuarioRegistro,
    this.vcUsuarioModificacion,
    this.dtFechaRegistro,
    this.dtFechaModificacion,
    this.vcNombres,
    this.vcApellidoPaterno,
    this.vcApellidoMaterno,
    this.vcTipoAcceso,
    this.nombreCompleto,
  });

  factory AccesoModel.fromJson(Map<String, dynamic> json) {
    return AccesoModel(
      inAcceso: json['inAcceso'],
      inPersonal: json['inPersonal'] ?? 0,
      inTipoAcceso: json['inTipoAcceso'] ?? 0,
      inEstado: json['inEstado'] ?? 1,
      vcUsuarioRegistro: json['vcUsuarioRegistro']?.toString().isEmpty == true
          ? null
          : json['vcUsuarioRegistro'],
      vcUsuarioModificacion:
          json['vcUsuarioModificacion']?.toString().isEmpty == true
              ? null
              : json['vcUsuarioModificacion'],
      dtFechaRegistro: json['dtFechaRegistro']?.toString().isEmpty == true
          ? null
          : json['dtFechaRegistro'],
      dtFechaModificacion:
          json['dtFechaModificacion']?.toString().isEmpty == true
              ? null
              : json['dtFechaModificacion'],
      vcNombres: json['vcNombres'],
      vcApellidoPaterno: json['vcApellidoPaterno'],
      vcApellidoMaterno: json['vcApellidoMaterno'],
      vcTipoAcceso: json['vcTipoAcceso'] ?? json['TipoAcceso'],
      nombreCompleto: json['NombreCompleto'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (inAcceso != null) 'inAcceso': inAcceso,
      'inPersonal': inPersonal,
      'inTipoAcceso': inTipoAcceso,
      'inEstado': inEstado,
      if (vcUsuarioRegistro != null) 'vcUsuarioRegistro': vcUsuarioRegistro,
      if (vcUsuarioModificacion != null)
        'vcUsuarioModificacion': vcUsuarioModificacion,
    };
  }

  String get nombreCompletoDisplay {
    if (nombreCompleto != null && nombreCompleto!.isNotEmpty) {
      return nombreCompleto!;
    }
    final nombre = vcNombres ?? '';
    final paterno = vcApellidoPaterno ?? '';
    final materno = vcApellidoMaterno ?? '';
    return '$nombre $paterno $materno'.trim();
  }
}
