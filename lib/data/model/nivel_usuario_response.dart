import 'package:astro_wiki/data/model/nivel_usuario_detail_response.dart';

class NivelUsuarioResponse {
  final String response;
  final List<NivelUsuarioDetailResponse> result;

  NivelUsuarioResponse({
    required this.response,
    required this.result,
  });

  factory NivelUsuarioResponse.fromJson(List<dynamic> json) {
    List<NivelUsuarioDetailResponse> nivelUsuarioList =
      json.map((nivelUsuario) =>
        NivelUsuarioDetailResponse.fromJson(nivelUsuario)).toList();

    return NivelUsuarioResponse(
      response: 'nivelUsuario',
      result: nivelUsuarioList,
    );
  }
}
