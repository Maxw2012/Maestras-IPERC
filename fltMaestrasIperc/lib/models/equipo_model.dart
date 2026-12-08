class EquipoModel {
  final int? inActivoFijo;
  final int inFamilia;
  final String? vcFamilia;
  final String vcActivoFijo;
  final String vcIdentificacion;
  final String? vcCodigoActivoFijo;
  final int? inMarca;
  final String? vcMarca;
  final int? inModelo;
  final String? vcModelo;
  final String? vcSerie;
  final String? vcObservacion;
  final int? inProveedor;
  final int? inResponsable;
  final String? dtCreacion;
  final String? vcCrea;
  final String? dtModificacion;
  final String? vcModifica;
  final int? inActivoPadre;
  final int? inOperativo;
  final int? inPropietario;
  final int? inContrato;
  final int? inAnnoFabricacion;
  final int? inEstado;
  final String? dtInicioOperacion;
  final String? dtBaja;
  final int? inBaja;
  final int? inPlanAnual;
  final int? inSAPPM;

  EquipoModel({
    this.inActivoFijo,
    required this.inFamilia,
    this.vcFamilia,
    required this.vcActivoFijo,
    required this.vcIdentificacion,
    required this.vcCodigoActivoFijo,
    this.inMarca,
    this.vcMarca,
    this.inModelo,
    this.vcModelo,
    this.vcSerie,
    this.vcObservacion,
    this.inProveedor,
    this.inResponsable,
    this.dtCreacion,
    this.vcCrea,
    this.dtModificacion,
    this.vcModifica,
    this.inActivoPadre,
    this.inOperativo,
    this.inPropietario,
    this.inContrato,
    this.inAnnoFabricacion,
    this.inEstado,
    this.dtInicioOperacion,
    this.dtBaja,
    this.inBaja,
    this.inPlanAnual,
    this.inSAPPM,
  });

  factory EquipoModel.fromJson(Map<String, dynamic> json) {
    String? strOrNull(String camel, String pascal) {
      final val = json[camel] ?? json[pascal];
      if (val == null || val.toString().isEmpty) return null;
      return val.toString();
    }

    return EquipoModel(
      inActivoFijo: json['inActivoFijo'] ?? json['InActivoFijo'],
      inFamilia: json['inFamilia'] ?? json['InFamilia'] ?? 0,
      vcFamilia: strOrNull('vcFamilia', 'VcFamilia'),
      vcActivoFijo: json['vcActivoFijo'] ?? json['VcActivoFijo'] ?? '',
      vcIdentificacion:
          json['vcIdentificacion'] ?? json['VcIdentificacion'] ?? '',
      vcCodigoActivoFijo:
          json['vcCodigoActivoFijo'] ?? json['VcCodigoActivoFijo'] ?? '',
      inMarca: json['inMarca'] ?? json['InMarca'],
      vcMarca: strOrNull('vcMarca', 'VcMarca'),
      inModelo: json['inModelo'] ?? json['InModelo'],
      vcModelo: strOrNull('vcModelo', 'VcModelo'),
      vcSerie: strOrNull('vcSerie', 'VcSerie'),
      vcObservacion: strOrNull('vcObservacion', 'VcObservacion'),
      inProveedor: json['inProveedor'] ?? json['InProveedor'],
      inResponsable: json['inResponsable'] ?? json['InResponsable'],
      dtCreacion: strOrNull('dtCreacion', 'DtCreacion'),
      vcCrea: strOrNull('vcCrea', 'VcCrea'),
      dtModificacion: strOrNull('dtModificacion', 'DtModificacion'),
      vcModifica: strOrNull('vcModifica', 'VcModifica'),
      inActivoPadre: json['inActivoPadre'] ?? json['InActivoPadre'],
      inOperativo: json['inOperativo'] ?? json['InOperativo'],
      inPropietario: json['inPropietario'] ?? json['InPropietario'],
      inContrato: json['inContrato'] ?? json['InContrato'],
      inAnnoFabricacion: json['inAnnoFabricacion'] ?? json['InAnnoFabricacion'],
      inEstado: json['inEstado'] ?? json['InEstado'],
      dtInicioOperacion: strOrNull('dtInicioOperacion', 'DtInicioOperacion'),
      dtBaja: strOrNull('dtBaja', 'DtBaja'),
      inBaja: json['inBaja'] ?? json['InBaja'],
      inPlanAnual: json['inPlanAnual'] ?? json['InPlanAnual'],
      inSAPPM: json['inSAPPM'] ?? json['InSAPPM'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (inActivoFijo != null) 'InActivoFijo': inActivoFijo,
      'InFamilia': inFamilia,
      'VcActivoFijo': vcActivoFijo,
      'VcIdentificacion': vcIdentificacion,
      'VcCodigoActivoFijo': vcCodigoActivoFijo,
      if (inMarca != null) 'InMarca': inMarca,
      if (inModelo != null) 'InModelo': inModelo,
      if (vcSerie != null) 'VcSerie': vcSerie,
      if (vcObservacion != null) 'VcObservacion': vcObservacion,
      if (inProveedor != null) 'InProveedor': inProveedor,
      if (inResponsable != null) 'InResponsable': inResponsable,
      if (vcCrea != null) 'VcCrea': vcCrea,
      if (vcModifica != null) 'VcModifica': vcModifica,
      if (inActivoPadre != null) 'InActivoPadre': inActivoPadre,
      if (inOperativo != null) 'InOperativo': inOperativo,
      if (inPropietario != null) 'InPropietario': inPropietario,
      if (inContrato != null) 'InContrato': inContrato,
      if (inAnnoFabricacion != null) 'InAnnoFabricacion': inAnnoFabricacion,
      if (inEstado != null) 'InEstado': inEstado,
      if (dtInicioOperacion != null) 'DtInicioOperacion': dtInicioOperacion,
      if (dtBaja != null) 'DtBaja': dtBaja,
      if (inBaja != null) 'InBaja': inBaja,
      if (inPlanAnual != null) 'InPlanAnual': inPlanAnual,
      if (inSAPPM != null) 'InSAPPM': inSAPPM,
    };
  }
}
