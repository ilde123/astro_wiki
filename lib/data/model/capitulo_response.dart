import 'package:astro_wiki/data/model/capitulo_detail_response.dart';

class CapituloResponse {
  final String response;
  final List<CapituloDetailResponse> result;

  CapituloResponse({
    required this.response,
    required this.result,
  });

  factory CapituloResponse.fromJson(List<dynamic> json) {
    List<CapituloDetailResponse> capituloList =
      json.map((chapter) =>
        CapituloDetailResponse.fromJson(chapter)).toList();

    return CapituloResponse(
      response: 'capitulo',
      result: capituloList,
    );
  }
}
