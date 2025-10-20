import 'dart:convert';

import 'package:api_rest_cifo/classes/ejercicio_reqres/persona.dart';
import 'package:http/http.dart' as http;

void getReqRespService() async {
  String urlString = "https://reqres.in/api/users";

  Uri url = Uri.parse(urlString);

  Map<String, String> headers = {
    //Si la api requiere de autenticación
    'x-api-key': 'reqres-free-v1',
  };

  await http.get(url, headers: headers).then((http.Response res) {
    // print(res);
    final bodyString = res.body;
    // print(bodyString);

    final body = jsonDecode(bodyString);

    // print("${body['data']}");

    final List<dynamic> data = body['data'];

    print(data);

    List<Persona> personas = data.map((element) {
      return Persona.fromJson(element);
    }).toList();

    // List<Persona> personas = data.map((e) => Persona.fromJson(e)).toList();

    for (var persona in personas) {
      print(persona.id);
    }
  });

  print(url);
}

void getSingleUser(int id) async {
  String urlString = "https://reqres.in/api/users/$id";

  Uri url = Uri.parse(urlString);

  Map<String, String> headers = {
    //Si la api requiere de autenticación
    'x-api-key': 'reqres-free-v1',
  };

  await http.get(url, headers: headers).then((http.Response res) {
    print(url);
    // print(res);
    final bodyString = res.body;
    // print(bodyString);

    final body = jsonDecode(bodyString);

    print("${body['data']}");

    Persona persona = Persona.fromJson(body['data']);

    print(persona);
  });
}

Future<Persona?> getSingleUserObjetct(int id) async {
  return null;
}

Future<List<Persona>> getListPersonasObject() async {
  return [];
}
