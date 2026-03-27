class PersonajeDetailResponse {
  final String nombrePersonaje;
  final int capitulo;
  final String urlImg;

  PersonajeDetailResponse({
    required this.nombrePersonaje,
    required this.capitulo,
    required this.urlImg,
  });

  factory PersonajeDetailResponse.fromJson(Map<String, dynamic> json) {
    return PersonajeDetailResponse(
      nombrePersonaje: json["nombre_personaje"],
      capitulo: json["capitulo"],
      urlImg: json["url_img"],
    );
  }
}
