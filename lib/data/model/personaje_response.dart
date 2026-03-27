import 'package:astro_wiki/data/model/personaje_detail_response.dart';

class PersonajeResponse {
  final String response;
  final List<PersonajeDetailResponse> result;

  PersonajeResponse({
    required this.response,
    required this.result,
  });

  factory PersonajeResponse.fromJson(List<dynamic> json) {
    List<PersonajeDetailResponse> personajeList =
      json.map((personaje) =>
        PersonajeDetailResponse.fromJson(personaje)).toList();

    return PersonajeResponse(
      response: 'personaje',
      result: personajeList,
    );
  }
}
