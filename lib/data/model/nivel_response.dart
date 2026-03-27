import 'package:astro_wiki/data/model/nivel_detail_response.dart';

class NivelResponse {
  final String response;
  final List<NivelDetailResponse> result;

  NivelResponse({
    required this.response,
    required this.result,
  });

  factory NivelResponse.fromJson(List<dynamic> json) {
    List<NivelDetailResponse> nivelList =
      json.map((nivel) =>
        NivelDetailResponse.fromJson(nivel)).toList();

    return NivelResponse(
      response: 'nivel',
      result: nivelList,
    );
  }
}