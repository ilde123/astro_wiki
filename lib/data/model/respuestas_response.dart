import 'package:astro_wiki/data/model/respuestas_detail_response.dart';

class RespuestasResponse {
  final String response;
  final List<RespuestasDetailResponse> result;

  RespuestasResponse({
    required this.response,
    required this.result,
  });

  factory RespuestasResponse.fromJson(List<dynamic> json) {
    List<RespuestasDetailResponse> preguntasList =
      json.map((preguntas) =>
        RespuestasDetailResponse.fromJson(preguntas)).toList();

    return RespuestasResponse(
      response: 'preguntas',
      result: preguntasList,
    );
  }
}
