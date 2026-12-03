class FormularioModel {
  final int inFormulario;
  final String vcCodigoFormulario;
  final String operador;
  final String supervisor;
  final String vcActivoFijo;
  final String? dtFechaRegistro;
  final String? dtFechaAprobacion;
  final String? dtFechaConfirmacion;
  final String? dtFechaFinalizacion;
  final String vcEstado;
  final String? vcMotivoEliminacion;
  final int? inMotivoEliminacion;
  final String? vcUsuarioRegistro;

  FormularioModel({
    required this.inFormulario,
    required this.vcCodigoFormulario,
    required this.operador,
    required this.supervisor,
    required this.vcActivoFijo,
    this.dtFechaRegistro,
    this.dtFechaAprobacion,
    this.dtFechaConfirmacion,
    this.dtFechaFinalizacion,
    required this.vcEstado,
    this.vcMotivoEliminacion,
    this.inMotivoEliminacion,
    this.vcUsuarioRegistro,
  });

  factory FormularioModel.fromJson(Map<String, dynamic> json) {
    String? strOrNull(String camel, String pascal) {
      final val = json[camel] ?? json[pascal];
      if (val == null || val.toString().isEmpty) return null;
      return val.toString();
    }

    return FormularioModel(
      inFormulario: json['inFormulario'] ?? json['InFormulario'] ?? 0,
      vcCodigoFormulario:
          json['vcCodigoFormulario'] ?? json['VcCodigoFormulario'] ?? '',
      operador: json['operador'] ?? json['Operador'] ?? '',
      supervisor: json['supervisor'] ?? json['Supervisor'] ?? '',
      vcActivoFijo: json['vcActivoFijo'] ?? json['VcActivoFijo'] ?? '',
      dtFechaRegistro: strOrNull('dtFechaRegistro', 'DtFechaRegistro'),
      dtFechaAprobacion: strOrNull('dtFechaAprobacion', 'DtFechaAprobacion'),
      dtFechaConfirmacion:
          strOrNull('dtFechaConfirmacion', 'DtFechaConfirmacion'),
      dtFechaFinalizacion:
          strOrNull('dtFechaFinalizacion', 'DtFechaFinalizacion'),
      vcEstado: json['vcEstado'] ?? json['VcEstado'] ?? '',
      vcMotivoEliminacion:
          strOrNull('vcMotivoEliminacion', 'VcMotivoEliminacion'),
      inMotivoEliminacion:
          json['inMotivoEliminacion'] ?? json['InMotivoEliminacion'],
      vcUsuarioRegistro: strOrNull('vcUsuarioRegistro', 'VcUsuarioRegistro'),
    );
  }
}
