class DispositivoModel {
  final int? inDispositivo;
  final String vcDispositivo;
  final String vcMarca;
  final String vcMAC;
  final int? inEstado;
  final String? vcUsuarioRegistro;
  final String? vcUsuarioModificacion;
  final String? dtFechaRegistro;
  final String? dtFechaModificacion;

  DispositivoModel({
    this.inDispositivo,
    required this.vcDispositivo,
    required this.vcMarca,
    required this.vcMAC,
    this.inEstado,
    this.vcUsuarioRegistro,
    this.vcUsuarioModificacion,
    this.dtFechaRegistro,
    this.dtFechaModificacion,
  });

  factory DispositivoModel.fromJson(Map<String, dynamic> json) {
    return DispositivoModel(
      inDispositivo: json['InDispositivo'],
      vcDispositivo: json['VcDispositivo'] ?? '',
      vcMarca: json['VcMarca'] ?? '',
      vcMAC: json['VcMAC'] ?? '',
      inEstado: json['InEstado'],
      vcUsuarioRegistro: json['VcUsuarioRegistro'],
      vcUsuarioModificacion: json['VcUsuarioModificacion'],
      dtFechaRegistro: json['DtFechaRegistro'],
      dtFechaModificacion: json['DtFechaModificacion'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (inDispositivo != null) 'inDispositivo': inDispositivo,
      'vcDispositivo': vcDispositivo,
      'vcMarca': vcMarca,
      'vcMAC': vcMAC,
      'inEstado': inEstado,
      if (vcUsuarioRegistro != null) 'vcUsuarioRegistro': vcUsuarioRegistro,
      if (vcUsuarioModificacion != null)
        'vcUsuarioModificacion': vcUsuarioModificacion,
    };
  }
}