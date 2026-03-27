class CapituloDetailResponse {
  final int capitulo;
  final String titulo;
  final String? descripcionCapitulo;

  CapituloDetailResponse({
    required this.capitulo,
    required this.titulo,
    required this.descripcionCapitulo,
  });

  factory CapituloDetailResponse.fromJson(Map<String, dynamic> json) {
    return CapituloDetailResponse(
      capitulo: json["capitulo"],
      titulo: json["titulo"],
      descripcionCapitulo: json["descripcion_capitulo"],
    );
  }
}
