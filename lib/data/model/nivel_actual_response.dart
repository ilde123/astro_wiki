import 'package:astro_wiki/data/model/nivel_actual_detail_response.dart';

class NivelActualResponse {
  final String response;
  final NivelActualDetailResponse? result;

  NivelActualResponse({
    required this.response,
    required this.result,
  });

  factory NivelActualResponse.fromJson(dynamic json) {
    NivelActualDetailResponse nivelActual =
      
        NivelActualDetailResponse.fromJson(json);

    return NivelActualResponse(
      response: 'nivel_actual',
      result: nivelActual,
    );
  }
}