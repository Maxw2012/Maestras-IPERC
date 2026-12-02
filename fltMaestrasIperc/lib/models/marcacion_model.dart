class MarcacionModel {
  final int inMarcacion;
  final int? inTipoMarcacion;
  final int? inMotivoMovimiento;
  final String vcMotivoMovimiento;
  final String? vcObservacion;
  final int? inPersonal;
  final String? nombrePersona;
  final String? documento;
  final String? empresa;
  final int? inUbicacion;
  final String? vcUbicacion;
  final int inServicio;
  final String vcServicio;
  final int? inDispositivo;
  final String? vcDispositivo;
  final String dtFechaHoraMarcacion;
  final String? usuarioRegistroNombre;
  final int? totalRegistros;

  MarcacionModel({
    required this.inMarcacion,
    this.inTipoMarcacion,
    this.inMotivoMovimiento,
    required this.vcMotivoMovimiento,
    this.vcObservacion,
    this.inPersonal,
    this.nombrePersona,
    this.documento,
    this.empresa,
    this.inUbicacion,
    this.vcUbicacion,
    required this.inServicio,
    required this.vcServicio,
    this.inDispositivo,
    this.vcDispositivo,
    required this.dtFechaHoraMarcacion,
    this.usuarioRegistroNombre,
    this.totalRegistros,
  });

  factory MarcacionModel.fromJson(Map<String, dynamic> json) {
    return MarcacionModel(
      inMarcacion: json['inMarcacion'] ?? 0,
      inTipoMarcacion: json['inTipoMarcacion'],
      inMotivoMovimiento: json['inMotivoMovimiento'],
      vcMotivoMovimiento: json['vcMotivoMovimiento'] ?? '',
      vcObservacion: json['vcObservacion'],
      inPersonal: json['inPersonal'],
      nombrePersona: json['NombrePersona'],
      documento: json['Documento'],
      empresa: json['Empresa'],
      inUbicacion: json['inUbicacion'],
      vcUbicacion: json['vcUbicacion'],
      inServicio: json['inServicio'] ?? 0,
      vcServicio: json['vcServicio'] ?? '',
      inDispositivo: json['inDispositivo'],
      vcDispositivo: json['vcDispositivo'],
      dtFechaHoraMarcacion: json['dtFechaHoraMarcacion'] ?? '',
      usuarioRegistroNombre: json['UsuarioRegistroNombre'],
      totalRegistros: json['TotalRegistros'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'inMarcacion': inMarcacion,
      'inTipoMarcacion': inTipoMarcacion,
      'inMotivoMovimiento': inMotivoMovimiento,
      'vcMotivoMovimiento': vcMotivoMovimiento,
      'vcObservacion': vcObservacion,
      'inPersonal': inPersonal,
      'NombrePersona': nombrePersona,
      'Documento': documento,
      'Empresa': empresa,
      'inUbicacion': inUbicacion,
      'vcUbicacion': vcUbicacion,
      'inServicio': inServicio,
      'vcServicio': vcServicio,
      'inDispositivo': inDispositivo,
      'vcDispositivo': vcDispositivo,
      'dtFechaHoraMarcacion': dtFechaHoraMarcacion,
      'UsuarioRegistroNombre': usuarioRegistroNombre,
      'TotalRegistros': totalRegistros,
    };
  }
  
  // Helper method to get tipo marcacion as text
  String get tipoMarcacionTexto {
    switch (inTipoMarcacion) {
      case 1:
        return 'Correcta';
      case 2:
        return 'Incorrecta';
      case 3:
        return 'Restricción';
      default:
        return '-';
    }
  }
}

class MarcacionResponseModel {
  final bool success;
  final List<MarcacionModel> data;
  final int total;
  final int page;

  MarcacionResponseModel({
    required this.success,
    required this.data,
    required this.total,
    required this.page,
  });

  factory MarcacionResponseModel.fromJson(Map<String, dynamic> json) {
    return MarcacionResponseModel(
      success: json['success'] ?? false,
      data: (json['data'] as List<dynamic>?)
              ?.map((item) => MarcacionModel.fromJson(item as Map<String, dynamic>))
              .toList() ??
          [],
      total: json['total'] ?? 0,
      page: json['page'] ?? 1,
    );
  }
}
