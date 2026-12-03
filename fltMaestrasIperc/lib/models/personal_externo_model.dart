class PersonalExternoModel {
  final int? inTerceroPersonalExterno;
  final int inEmpresa;
  final int? inPersonal;
  final int? inMaePersona;
  final String? vcEmpresa; // Nombre de la empresa
  final String vcNumDocumento;
  final String vcCorreo;
  final String vcTelefono;
  final String vcPrimerNombre;
  final String vcSegundoNombre;
  final String vcApellidoPaterno;
  final String vcApellidoMaterno;
  final bool inActivo;
  final String? vcCrea;
  final String? dtCrea;
  final int? totalRegistros;

  PersonalExternoModel({
    this.inTerceroPersonalExterno,
    required this.inEmpresa,
    this.inPersonal,
    this.inMaePersona,
    this.vcEmpresa,
    required this.vcNumDocumento,
    required this.vcCorreo,
    required this.vcTelefono,
    required this.vcPrimerNombre,
    required this.vcSegundoNombre,
    required this.vcApellidoPaterno,
    required this.vcApellidoMaterno,
    required this.inActivo,
    this.vcCrea,
    this.dtCrea,
    this.totalRegistros,
  });

  factory PersonalExternoModel.fromJson(Map<String, dynamic> json) {
    return PersonalExternoModel(
      inTerceroPersonalExterno: json['inTerceroPersonalExterno'],
      inEmpresa: json['inEmpresa'] ?? 0,
      inPersonal: json['inPersonal'],
      inMaePersona: json['inMaePersona'],
      vcEmpresa: json['vcEmpresa']?.toString().isEmpty == true 
          ? null 
          : json['vcEmpresa'],
      vcNumDocumento: json['vcNumDocumento'] ?? '',
      vcCorreo: json['vcCorreo'] ?? '',
      vcTelefono: json['vcTelefono'] ?? '',
      vcPrimerNombre: json['vcPrimerNombre'] ?? '',
      vcSegundoNombre: json['vcSegundoNombre'] ?? '',
      vcApellidoPaterno: json['vcApellidoPaterno'] ?? '',
      vcApellidoMaterno: json['vcApellidoMaterno'] ?? '',
      inActivo: json['inActivo'] ?? true,
      vcCrea: json['vcCrea']?.toString().isEmpty == true ? null : json['vcCrea'],
      dtCrea: json['dtCrea']?.toString().isEmpty == true 
          ? null 
          : json['dtCrea'],
      totalRegistros: json['TotalRegistros'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (inTerceroPersonalExterno != null) 
        'inTerceroPersonalExterno': inTerceroPersonalExterno,
      'inEmpresa': inEmpresa,
      'vcNumDocumento': vcNumDocumento,
      'vcCorreo': vcCorreo,
      'vcTelefono': vcTelefono,
      'vcPrimerNombre': vcPrimerNombre,
      'vcSegundoNombre': vcSegundoNombre,
      'vcApellidoPaterno': vcApellidoPaterno,
      'vcApellidoMaterno': vcApellidoMaterno,
      'inActivo': inActivo,
      if (vcCrea != null) 'vcCrea': vcCrea,
    };
  }

  String get nombreCompleto {
    final nombres = [
      vcPrimerNombre, 
      vcSegundoNombre, 
      vcApellidoPaterno, 
      vcApellidoMaterno
    ].where((n) => n.isNotEmpty).join(' ');
    return nombres;
  }
}
