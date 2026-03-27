import 'package:astro_wiki/data/model/fondo_capitulo_detail_response.dart';

class FondoCapituloResponse {
  final String response;
  final List<CapituloDetailResponse> result;

  FondoCapituloResponse({
    required this.response,
    required this.result,
  });

  factory FondoCapituloResponse.fromJson(List<dynamic> json) {
    List<CapituloDetailResponse> fondoCapituloList =
        json.map((fondoCapitulo) =>
            CapituloDetailResponse.fromJson(fondoCapitulo)).toList();

    return FondoCapituloResponse(
      response: 'fondo_capitulo',
      result: fondoCapituloList,
    );
  }
}
