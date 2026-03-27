class NivelActualDetailResponse {
  final int nivel;
  final int capitulo;
  final int idUsuario;

  NivelActualDetailResponse({
    required this.nivel,
    required this.capitulo,
    required this.idUsuario,
  });

  factory NivelActualDetailResponse.fromJson(dynamic json) {
    return NivelActualDetailResponse(
      nivel: json["nivel"],
      capitulo: json["capitulo"],
      idUsuario: json["id_usuario"],
    );
  }
}
