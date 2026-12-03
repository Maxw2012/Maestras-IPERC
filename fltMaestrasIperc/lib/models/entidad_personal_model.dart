class EntidadPersonal {
  final String kInPersonal;
  final int inMaePersona;
  final String vcApellidoPaterno;
  final String vcApellidoMaterno;
  final String vcPrimerNombre;
  final String vcSegundoNombre;
  final String vcNombreCompleto;
  final String dtFechaIngreso;
  final String vcCodigo;
  final String inTipoDocumento;
  final String vcNumeroDocumento;
  final String inTipoPuesto;
  final String vcTipoPuesto;
  final String vcUsuario;
  final String vcComunicacion;
  final String kInSeccion;
  final String vcNombreSeccion;
  final String vcPosicion;
  final String inJefeInmediato;
  final String vcJefeInmediato;
  final String kInVicePresidencia;
  final String vcNombreVicePresidencia;
  final String kInDepartamento;
  final String vcNombreDepartamento;
  final String imagen;
  final String mime;
  final String extension;

  EntidadPersonal({
    required this.kInPersonal,
    required this.inMaePersona,
    required this.vcApellidoPaterno,
    required this.vcApellidoMaterno,
    required this.vcPrimerNombre,
    required this.vcSegundoNombre,
    required this.vcNombreCompleto,
    required this.dtFechaIngreso,
    required this.vcCodigo,
    required this.inTipoDocumento,
    required this.vcNumeroDocumento,
    required this.inTipoPuesto,
    required this.vcTipoPuesto,
    required this.vcUsuario,
    required this.vcComunicacion,
    required this.kInSeccion,
    required this.vcNombreSeccion,
    required this.vcPosicion,
    required this.inJefeInmediato,
    required this.vcJefeInmediato,
    required this.kInVicePresidencia,
    required this.vcNombreVicePresidencia,
    required this.kInDepartamento,
    required this.vcNombreDepartamento,
    required this.imagen,
    required this.mime,
    required this.extension,
  });

  factory EntidadPersonal.fromMap(Map<String, dynamic> map) {
    return EntidadPersonal(
      kInPersonal: map['kInPersonal']?.toString() ?? '',
      inMaePersona: map['inMaePersona'] ?? 0,
      vcApellidoPaterno:
          (map['vcApellidoPaterno'] ?? map['ApellidoPaterno'])?.toString() ??
              '',
      vcApellidoMaterno:
          (map['vcApellidoMaterno'] ?? map['ApellidoMaterno'])?.toString() ??
              '',
      vcPrimerNombre:
          (map['vcPrimerNombre'] ?? map['PrimerNombre'])?.toString() ?? '',
      vcSegundoNombre:
          (map['vcSegundoNombre'] ?? map['SegundoNombre'])?.toString() ?? '',
      vcNombreCompleto:
          (map['vcNombreCompleto'] ?? map['NombreCompleto'])?.toString() ?? '',
      dtFechaIngreso:
          (map['dtFechaIngreso'] ?? map['FechaIngreso'])?.toString() ?? '',
      vcCodigo: (map['vcCodigo'] ?? map['Codigo'])?.toString() ?? '',
      inTipoDocumento:
          (map['inTipoDocumento'] ?? map['TipoDocumento'])?.toString() ?? '',
      vcNumeroDocumento:
          (map['vcNumeroDocumento'] ?? map['NumeroDocumento'])?.toString() ??
              '',
      inTipoPuesto:
          (map['inTipoPuesto'] ?? map['TipoPuesto'])?.toString() ?? '',
      vcTipoPuesto:
          (map['vcTipoPuesto'] ?? map['TipoPuesto'])?.toString() ?? '',
      vcUsuario: (map['vcUsuario'] ?? map['Usuario'])?.toString() ?? '',
      vcComunicacion:
          (map['vcComunicacion'] ?? map['Comunicacion'])?.toString() ?? '',
      kInSeccion: (map['kInSeccion'] ?? map['Seccion'])?.toString() ?? '',
      vcNombreSeccion:
          (map['vcNombreSeccion'] ?? map['NombreSeccion'])?.toString() ?? '',
      vcPosicion: (map['vcPosicion'] ?? map['Posicion'])?.toString() ?? '',
      inJefeInmediato:
          (map['inJefeInmediato'] ?? map['JefeInmediato'])?.toString() ?? '',
      vcJefeInmediato:
          (map['vcJefeInmediato'] ?? map['JefeInmediato'])?.toString() ?? '',
      kInVicePresidencia:
          (map['kInVicePresidencia'] ?? map['VicePresidencia'])?.toString() ??
              '',
      vcNombreVicePresidencia:
          (map['vcNombreVicePresidencia'] ?? map['NombreVicePresidencia'])
                  ?.toString() ??
              '',
      kInDepartamento:
          (map['kInDepartamento'] ?? map['Departamento'])?.toString() ?? '',
      vcNombreDepartamento:
          (map['vcNombreDepartamento'] ?? map['NombreDepartamento'])
                  ?.toString() ??
              '',
      imagen: (map['imagen'] ?? map['Imagen'])?.toString() ?? '',
      mime: (map['mime'] ?? map['Mime'])?.toString() ?? '',
      extension: (map['extension'] ?? map['Extension'])?.toString() ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'kInPersonal': kInPersonal,
      'vcApellidoPaterno': vcApellidoPaterno,
      'vcApellidoMaterno': vcApellidoMaterno,
      'vcPrimerNombre': vcPrimerNombre,
      'vcSegundoNombre': vcSegundoNombre,
      'vcNombreCompleto': vcNombreCompleto,
      'dtFechaIngreso': dtFechaIngreso,
      'vcCodigo': vcCodigo,
      'inTipoDocumento': inTipoDocumento,
      'vcNumeroDocumento': vcNumeroDocumento,
      'inTipoPuesto': inTipoPuesto,
      'vcTipoPuesto': vcTipoPuesto,
      'vcUsuario': vcUsuario,
      'vcComunicacion': vcComunicacion,
      'kInSeccion': kInSeccion,
      'vcNombreSeccion': vcNombreSeccion,
      'vcPosicion': vcPosicion,
      'inJefeInmediato': inJefeInmediato,
      'vcJefeInmediato': vcJefeInmediato,
      'kInVicePresidencia': kInVicePresidencia,
      'vcNombreVicePresidencia': vcNombreVicePresidencia,
      'kInDepartamento': kInDepartamento,
      'vcNombreDepartamento': vcNombreDepartamento,
      'imagen': imagen,
      'mime': mime,
      'extension': extension,
    };
  }

  int? get inPersonal {
    return int.tryParse(kInPersonal);
  }
}
