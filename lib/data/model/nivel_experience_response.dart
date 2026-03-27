import 'package:astro_wiki/data/model/nivel_experience_detail_response.dart';

class NivelExperienceResponse {
  final String response;
  final List<NivelExperienceDetailResponse> result;

  NivelExperienceResponse({
    required this.response,
    required this.result,
  });

  factory NivelExperienceResponse.fromJson(List<dynamic> json) {
    List<NivelExperienceDetailResponse> nivelExperienceList =
      json.map((nivelExperience) =>
        NivelExperienceDetailResponse.fromJson(nivelExperience)).toList();

    return NivelExperienceResponse(
      response: 'nivel_experience',
      result: nivelExperienceList,
    );
  }
}