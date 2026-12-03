class DispositivoEquipoModel {
  final int? inDispositivoEquipo;
  final int inDispositivo;
  final int inEquipo;
  final int inEstado;
  final String? dtFechaInicio;
  final String? dtFechaFinal;
  final String? vcUsuarioRegistro;
  final String? dtFechaRegistro;
  final String? vcUsuarioModificacion;
  final String? dtFechaModificacion;
  // Campos adicionales para el listado (vienen del JOIN)
  final String? vcDispositivo;
  final String? vcMAC;
  final String? vcActivoFijo;
  final String? vcIdentificacion;
  final String? vcCodigoActivoFijo;

  DispositivoEquipoModel({
    this.inDispositivoEquipo,
    required this.inDispositivo,
    required this.inEquipo,
    required this.inEstado,
    required this.dtFechaInicio,
    this.dtFechaFinal,
    this.vcUsuarioRegistro,
    this.dtFechaRegistro,
    this.vcUsuarioModificacion,
    this.dtFechaModificacion,
    this.vcDispositivo,
    this.vcMAC,
    this.vcActivoFijo,
    this.vcIdentificacion,
    this.vcCodigoActivoFijo,
  });

  factory DispositivoEquipoModel.fromJson(Map<String, dynamic> json) {
    dynamic pick(String key) {
      final lower = key[0].toLowerCase() + key.substring(1);
      final upper = key[0].toUpperCase() + key.substring(1);
      return json[key] ?? json[lower] ?? json[upper];
    }

    return DispositivoEquipoModel(
      inDispositivoEquipo: pick('inDispositivoEquipo'),
      inDispositivo: pick('inDispositivo') ?? 0,
      inEquipo: pick('inEquipo') ?? 0,
      inEstado: pick('inEstado') ?? 1,
      dtFechaInicio: pick('dtFechaInicio')?.toString().isEmpty == true
          ? null
          : pick('dtFechaInicio'),
      dtFechaFinal: pick('dtFechaFinal')?.toString().isEmpty == true
          ? null
          : pick('dtFechaFinal'),
      vcUsuarioRegistro: pick('vcUsuarioRegistro')?.toString().isEmpty == true
          ? null
          : pick('vcUsuarioRegistro'),
      dtFechaRegistro: pick('dtFechaRegistro')?.toString().isEmpty == true
          ? null
          : pick('dtFechaRegistro'),
      vcUsuarioModificacion: pick('vcUsuarioModificacion')?.toString().isEmpty == true
          ? null
          : pick('vcUsuarioModificacion'),
      dtFechaModificacion: pick('dtFechaModificacion')?.toString().isEmpty == true
          ? null
          : pick('dtFechaModificacion'),
      vcDispositivo: pick('vcDispositivo'),
      vcMAC: pick('vcMAC'),
      vcActivoFijo: pick('vcActivoFijo'),
      vcIdentificacion: pick('vcIdentificacion'),
      vcCodigoActivoFijo: pick('vcCodigoActivoFijo'),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (inDispositivoEquipo != null) 'inDispositivoEquipo': inDispositivoEquipo,
      'inDispositivo': inDispositivo,
      'inEquipo': inEquipo,
      'inEstado': inEstado,
      if (dtFechaInicio != null) 'dtFechaInicio': dtFechaInicio,
      if (dtFechaFinal != null) 'dtFechaFinal': dtFechaFinal,
      if (vcUsuarioRegistro != null) 'vcUsuarioRegistro': vcUsuarioRegistro,
      if (vcUsuarioModificacion != null)
        'vcUsuarioModificacion': vcUsuarioModificacion,
    };
  }
}