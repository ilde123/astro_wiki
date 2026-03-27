import 'package:astro_wiki/data/model/usuario_detail_response.dart';

class UsuarioResponse {
  final String response;
  final UsuarioDetailResponse? result;
  final List<UsuarioDetailResponse>? resultList;

  UsuarioResponse({
    required this.response,
    this.result,
    this.resultList,
  });

  factory UsuarioResponse.fromJson(Map<String, dynamic> json) {
    UsuarioDetailResponse usuarioDetail =
        UsuarioDetailResponse.fromJson(json);

    return UsuarioResponse(
      response: 'usuario',
      result: usuarioDetail,
    );
  }

  factory UsuarioResponse.fromListJson(List<dynamic> json) {
    List<UsuarioDetailResponse> usuarioList = json
        .map((usuarioDetail) =>
            UsuarioDetailResponse.fromJson(usuarioDetail))
        .toList();

    return UsuarioResponse(
      response: 'usuario',
      resultList: usuarioList,
    );
  }
}