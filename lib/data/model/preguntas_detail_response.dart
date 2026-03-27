class PreguntasDetailResponse {
  final int id;
  final int nivel;
  final int capitulo;
  final String pregunta;
  final String explicacion;

  PreguntasDetailResponse({
    required this.id,
    required this.nivel,
    required this.capitulo,
    required this.pregunta,
    required this.explicacion,
  });

  factory PreguntasDetailResponse.fromJson(Map<String, dynamic> json) {
    return PreguntasDetailResponse(
      id: json["id"],
      nivel: json["nivel"],
      capitulo: json["capitulo"],
      pregunta: json["pregunta"],
      explicacion: json["explicacion"],
    );
  }
}
