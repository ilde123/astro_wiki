class NivelUsuarioDetailResponse {
  final int capitulo;
  final int nivel;
  final int usuario;
  final int? aciertos;

  NivelUsuarioDetailResponse({
    required this.capitulo,
    required this.nivel,
    required this.usuario,
    required this.aciertos,
  });

  factory NivelUsuarioDetailResponse.fromJson(Map<String, dynamic> json) {
    return NivelUsuarioDetailResponse(
      capitulo: json["capitulo"],
      nivel: json["nivel"],
      usuario: json["usuario"],
      aciertos: json["aciertos"],
    );
  }
}
