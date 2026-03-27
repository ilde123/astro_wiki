import 'package:astro_wiki/data/model/conversacion_detail_response.dart';

class ConversacionResponse {
  final String response;
  final List<ConversacionDetailResponse> result;

  ConversacionResponse({
    required this.response,
    required this.result,
  });

  factory ConversacionResponse.fromJson(List<dynamic> json) {
    List<ConversacionDetailResponse> conversacionList =
        json.map((chapter) =>
            ConversacionDetailResponse.fromJson(chapter)).toList();

    return ConversacionResponse(
      response: 'capitulo',
      result: conversacionList,
    );
  }
}
