class UsuarioDetailResponse {
  final String nombre;
  final String apellidos;
  final String correo;
  final String nombreUsuario;
  final String avatar;
  final String color;
  final String fondo;
  final int experiencia;

  UsuarioDetailResponse({
    required this.nombre,
    required this.apellidos,
    required this.correo,
    required this.nombreUsuario,
    required this.avatar,
    required this.color,
    required this.fondo,
    required this.experiencia,
  });

  factory UsuarioDetailResponse.fromJson(Map<String, dynamic> json) {
    return UsuarioDetailResponse(
      nombre: json["nombre"],
      apellidos: json["apellidos"],
      correo: json["correo"],
      nombreUsuario: json["nombre_usuario"],
      avatar: json["avatar"],
      color: json["color"],
      fondo: json["fondo"],
      experiencia: json["experiencia"],
    );
  }

  factory UsuarioDetailResponse.fromListJson(Map<String, dynamic> json) {
    return UsuarioDetailResponse(
      nombre: json["nombre"],
      apellidos: json["apellidos"],
      correo: json["correo"],
      nombreUsuario: json["nombre_usuario"],
      avatar: json["avatar"],
      color: json["color"],
      fondo: json["fondo"],
      experiencia: json["experiencia"],
    );
  }
}
