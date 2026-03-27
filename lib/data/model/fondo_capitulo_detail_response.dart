class CapituloDetailResponse {
  final int capitulo;
  final String urlImg;

  CapituloDetailResponse({
    required this.capitulo,
    required this.urlImg,
  });

  factory CapituloDetailResponse.fromJson(Map<String, dynamic> json) {
    return CapituloDetailResponse(
      capitulo: json["capitulo"],
      urlImg: json["url_img"],
    );
  }
}
