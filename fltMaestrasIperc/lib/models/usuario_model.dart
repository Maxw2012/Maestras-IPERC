class UsuarioModel {
  final int intIdUsuario;
  final String vcUsuario;
  final String vcNombreCompleto;
  final bool bActivo;
  final String vcInsertadoPor;

  UsuarioModel({
    required this.intIdUsuario,
    required this.vcUsuario,
    required this.vcNombreCompleto,
    required this.bActivo,
    required this.vcInsertadoPor,
  });

  factory UsuarioModel.fromJson(Map<String, dynamic> json) {
    return UsuarioModel(
      intIdUsuario: json['intIdUsuario'],
      vcUsuario: json['vcUsuario'],
      vcNombreCompleto: json['vcNombreCompleto'],
      bActivo: json['bActivo'],
      vcInsertadoPor: json['vcInsertadoPor'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "intIdUsuario": intIdUsuario,
      "vcUsuario": vcUsuario,
      "vcNombreCompleto": vcNombreCompleto,
      "bActivo": bActivo,
      "vcInsertadoPor": vcInsertadoPor,
    };
  }
}
