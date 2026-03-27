import 'package:astro_wiki/data/model/preguntas_detail_response.dart';

class PreguntasResponse {
  final String response;
  final List<PreguntasDetailResponse> result;

  PreguntasResponse({
    required this.response,
    required this.result,
  });

  factory PreguntasResponse.fromJson(List<dynamic> json) {
    List<PreguntasDetailResponse> preguntasList =
      json.map((preguntas) =>
        PreguntasDetailResponse.fromJson(preguntas)).toList();

    return PreguntasResponse(
      response: 'preguntas',
      result: preguntasList,
    );
  }
}
