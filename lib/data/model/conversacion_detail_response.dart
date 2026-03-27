class ConversacionDetailResponse {
  final int idConversacion;
  final int capitulo;
  final String nombrePersonaje;
  final String urlImg;
  final String texto;

  ConversacionDetailResponse({
    required this.idConversacion,
    required this.capitulo,
    required this.nombrePersonaje,
    required this.urlImg,
    required this.texto,
  });

  factory ConversacionDetailResponse.fromJson(Map<String, dynamic> json) {
    return ConversacionDetailResponse(
      idConversacion: json["id_conversacion"],
      capitulo: json["capitulo"],
      nombrePersonaje: json["nombre_personaje"],
      urlImg: json["url_img"],
      texto: json["texto"]
    );
  }
}
