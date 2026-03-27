import 'dart:convert';

import 'package:astro_wiki/data/model/capitulo_response.dart';
import 'package:astro_wiki/data/model/conversacion_response.dart';
import 'package:astro_wiki/data/model/fondo_capitulo_response.dart';
import 'package:astro_wiki/data/model/nivel_experience_response.dart';
import 'package:astro_wiki/data/model/nivel_response.dart';
import 'package:astro_wiki/data/model/nivel_usuario_response.dart';
import 'package:astro_wiki/data/model/personaje_response.dart';
import 'package:astro_wiki/data/model/preguntas_response.dart';
import 'package:astro_wiki/data/model/respuestas_response.dart';
import 'package:astro_wiki/data/model/usuario_response.dart';
import 'package:http/http.dart' as http;

class Repository {

  Future<CapituloResponse> fetchCapituloResponseInfo(String capitulo) async {
    final response = await http.get(Uri.parse(
      "https://api-astro-03bv.onrender.com/capitulo/$capitulo"
    ));

    if (response.statusCode == 200) {
      final decodedJson = json.decode(response.body) as List<dynamic>;

      return CapituloResponse.fromJson(decodedJson);
    } else {
      return CapituloResponse(response: 'capitulo', result: []);
    }
  }

  Future<ConversacionResponse> fetchConversacionResponseInfo(String capitulo) async {
    final response = await http.get(Uri.parse(
      "https://api-astro-03bv.onrender.com/conversacion/$capitulo"
    ));

    if (response.statusCode == 200) {
      final decodedJson = json.decode(response.body) as List<dynamic>;

      return ConversacionResponse.fromJson(decodedJson);
    } else {
      return ConversacionResponse(response: 'conversacion', result: []);
    }
  }

  Future<FondoCapituloResponse> fetchFondoCapituloResponseInfo(String fondoCapitulo) async {
    final response = await http.get(Uri.parse(
      "https://api-astro-03bv.onrender.com/fondo_capitulo/$fondoCapitulo"
    ));

    if (response.statusCode == 200) {
      final decodedJson = json.decode(response.body) as List<dynamic>;

      return FondoCapituloResponse.fromJson(decodedJson);
    } else {
      return FondoCapituloResponse(response: 'fondo_capitulo', result: []);
    }
  }

  Future<PersonajeResponse> fetchPersonajeResponseInfo(String personaje) async {
    final response = await http.get(Uri.parse(
      "https://api-astro-03bv.onrender.com/personaje/$personaje"
    ));

    if (response.statusCode == 200) {
      final decodedJson = json.decode(response.body) as List<dynamic>;

      return PersonajeResponse.fromJson(decodedJson);
    } else {
      return PersonajeResponse(response: 'personaje', result: []);
    }
  }

  Future<NivelResponse> fetchNivelResponseInfo(String capitulo) async {
    final response = await http.get(Uri.parse(
      "https://api-astro-03bv.onrender.com/nivel/$capitulo"
    ));

    if (response.statusCode == 200) {
      final decodedJson = json.decode(response.body) as List<dynamic>;

      return NivelResponse.fromJson(decodedJson);
    } else {
      return NivelResponse(response: 'nivel', result: []);
    }
  }

  Future<NivelResponse> fetchNivelSiguienteResponseInfo(String capitulo, String nivel) async {
    final response = await http.get(Uri.parse(
      "https://api-astro-03bv.onrender.com/nivel/$capitulo/$nivel"
    ));

    if (response.statusCode == 200) {
      final decodedJson = json.decode(response.body) as List<dynamic>;

      return NivelResponse.fromJson(decodedJson);
    } else {
      return NivelResponse(response: 'nivel', result: []);
    }
  }

  Future<NivelExperienceResponse> fetchNivelExperienceResponseInfo() async {
    final response = await http.get(Uri.parse(
      "https://api-astro-03bv.onrender.com/nivel_experiencia/"
    ));

    if (response.statusCode == 200) {
      final decodedJson = json.decode(response.body) as List<dynamic>;

      return NivelExperienceResponse.fromJson(decodedJson);
    } else {
      return NivelExperienceResponse(response: 'nivel_experience', result: []);
    }
  }

  Future<UsuarioResponse> fetchUsuariosResponseInfo() async {
    final response = await http.get(Uri.parse(
      "https://api-astro-03bv.onrender.com/usuario/"
    ));

    if (response.statusCode == 200) {
      final decodedJson = json.decode(response.body) as List<dynamic>;

      return UsuarioResponse.fromListJson(decodedJson);
    } else {
      return UsuarioResponse(response: 'usuario', resultList: []);
    }
  }

  Future<UsuarioResponse?> fetchUsuarioResponseInfo(String usuario) async {
    final response = await http.get(Uri.parse(
      "https://api-astro-03bv.onrender.com/usuario/$usuario"
    ));

    if (response.statusCode == 200) {
      final decodedJson = json.decode(response.body);

      return UsuarioResponse.fromJson(decodedJson);
    } else {
      return UsuarioResponse(response: 'usuario', result: null);
    }
  }

  Future<PreguntasResponse> fetchPreguntasResponseInfo(String capitulo, String nivel) async {
    final response = await http.get(Uri.parse(
      "https://api-astro-03bv.onrender.com/preguntas/$capitulo/$nivel"
    ));

    if (response.statusCode == 200) {
      final decodedJson = json.decode(response.body);

      return PreguntasResponse.fromJson(decodedJson);
    } else {
      return PreguntasResponse(response: 'pregunta', result: []);
    }
  }

  Future<RespuestasResponse> fetchRespuestasResponseInfo(String respuesta) async {
    final response = await http.get(Uri.parse(
      "https://api-astro-03bv.onrender.com/respuestas/$respuesta"
    ));

    if (response.statusCode == 200) {
      final decodedJson = json.decode(response.body);

      return RespuestasResponse.fromJson(decodedJson);
    } else {
      return RespuestasResponse(response: 'respuesta', result: []);
    }
  }

  Future<NivelUsuarioResponse> fetchNivelUsuarioResponseInfo(String capitulo, String usuario) async {
    final response = await http.get(Uri.parse(
      "https://api-astro-03bv.onrender.com/nivel_usuario/$capitulo/$usuario"
    ));

    if (response.statusCode == 200) {
      final decodedJson = json.decode(response.body);

      return NivelUsuarioResponse.fromJson(decodedJson);
    } else {
      return NivelUsuarioResponse(response: 'respuesta', result: []);
    }
  }

  Future<NivelUsuarioResponse> fetchNivelMaximoResponseInfo(String usuario) async {
    final response = await http.get(Uri.parse(
      "https://api-astro-03bv.onrender.com/nivel_usuario/$usuario"
    ));

    if (response.statusCode == 200) {
      final decodedJson = json.decode(response.body);

      return NivelUsuarioResponse.fromJson(decodedJson);
    } else {
      return NivelUsuarioResponse(response: 'respuesta', result: []);
    }
  }

  Future<Map<String, dynamic>> saveUserExperience(String userId, String xp) async {
    final response = await http.put(
      Uri.parse("https://api-astro-03bv.onrender.com/usuario/$userId"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "experiencia": xp
      }),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Error al guardar la experiencia");
    }
  }

  Future<Map<String, dynamic>> saveNivelUsuarioResponseInfo(String capitulo, String nivel, String usuario, String aciertos) async {
    final response = await http.post(Uri.parse(
      "https://api-astro-03bv.onrender.com/nivel_usuario/"
    ), headers: {
      "Content-Type": "application/json",
    }, body: jsonEncode({
      "capitulo": capitulo,
      "nivel": nivel,
      "usuario": usuario,
      "aciertos": aciertos,
    }));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      return throw Exception("Error al guardar el nivel usuario");
    }
  }

  Future<Map<String, dynamic>> saveAvatarResponseInfo(String usuario, String avatar) async {
    final response = await http.put(Uri.parse(
      "https://api-astro-03bv.onrender.com/usuario/$usuario"
    ), headers: {
      "Content-Type": "application/json",
    }, body: jsonEncode({
      "avatar": avatar,
    }));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      return throw Exception("Error al guardar el avatar");
    }
  }

  Future<Map<String, dynamic>> saveColorResponseInfo(String usuario, int color) async {
    final response = await http.put(Uri.parse(
      "https://api-astro-03bv.onrender.com/usuario/$usuario"
    ), headers: {
      "Content-Type": "application/json",
    }, body: jsonEncode({
      "color": color,
    }));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      return throw Exception("Error al guardar el color");
    }
  }

  Future<Map<String, dynamic>> saveBackgroundResponseInfo(String usuario, String background) async {
    final response = await http.put(Uri.parse(
      "https://api-astro-03bv.onrender.com/usuario/$usuario"
    ), headers: {
      "Content-Type": "application/json",
    }, body: jsonEncode({
      "fondo": background,
    }));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      return throw Exception("Error al guardar el fondo");
    }
  }
}