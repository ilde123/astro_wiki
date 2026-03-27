class NivelDetailResponse {
  final int nivel;
  final int capitulo;
  final String titulo;
  final String descripcionNivel;

  NivelDetailResponse({
    required this.nivel,
    required this.capitulo,
    required this.titulo,
    required this.descripcionNivel,
  });

  factory NivelDetailResponse.fromJson(Map<String, dynamic> json) {
    return NivelDetailResponse(
      nivel: json["nivel"],
      capitulo: json["capitulo"],
      titulo: json["titulo"],
      descripcionNivel: json["descripcion_nivel"],
    );
  }
}
