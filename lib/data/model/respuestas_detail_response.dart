class RespuestasDetailResponse {
  final int id;
  final int pregunta;
  final String respuesta;
  final bool esCorrecta;

  RespuestasDetailResponse({
    required this.id,
    required this.pregunta,
    required this.respuesta,
    required this.esCorrecta,
  });

  factory RespuestasDetailResponse.fromJson(Map<String, dynamic> json) {
    return RespuestasDetailResponse(
      id: json["id"],
      pregunta: json["pregunta"],
      respuesta: json["respuesta"],
      esCorrecta: json["es_correcta"],
    );
  }
}
