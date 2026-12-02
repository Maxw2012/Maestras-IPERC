class TerceroModel {
  final int inEmpresa;
  final String vcRazonSocial;
  final String? vcRuc;
  final bool? inActivo;

  TerceroModel({
    required this.inEmpresa,
    required this.vcRazonSocial,
    this.vcRuc,
    this.inActivo,
  });

  factory TerceroModel.fromJson(Map<String, dynamic> json) {
    return TerceroModel(
      inEmpresa: json['inEmpresa'] ?? 0,
      vcRazonSocial: json['vcRazonSocial'] ?? '',
      vcRuc: json['vcRuc']?.toString().isEmpty == true ? null : json['vcRuc'],
      inActivo: json['inActivo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'inEmpresa': inEmpresa,
      'vcRazonSocial': vcRazonSocial,
      if (vcRuc != null) 'vcRuc': vcRuc,
      if (inActivo != null) 'inActivo': inActivo,
    };
  }
}
