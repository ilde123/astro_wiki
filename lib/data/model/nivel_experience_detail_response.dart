class NivelExperienceDetailResponse {
  final int id;
  final String name;
  final int experienceMin;
  final int? experienceMax;
  final String description;

  NivelExperienceDetailResponse({
    required this.id,
    required this.name,
    required this.experienceMin,
    required this.experienceMax,
    required this.description,
  });

  factory NivelExperienceDetailResponse.fromJson(Map<String, dynamic> json) {
    return NivelExperienceDetailResponse(
      id: (json["id"] ?? 0) as int,
      name: json["nombre"] ?? '',
      experienceMin: (json["experiencia_min"] ?? 0) as int,
      experienceMax: json["experiencia_max"] != null
          ? json["experiencia_max"] as int
          : null,
      description: json["descripcion"] ?? '',
    );
  }
}
