// Ce mixin fournit une méthode utilitaire pour effectuer des requêtes HTTP GET vers une API.
// L'objectif est de centraliser et simplifier l'accès aux endpoints de l'API dans l'application.
//
// getJsonApi :
// - endpoint (required) : le chemin spécifique de l'API à appeler (ex: "/servers").
// - queryParameters (optionnel) : un Map de paires clé/valeur pour ajouter des paramètres
//   à l'URL de la requête (ex: {"page": "1", "limit": "10"}). Par défaut, c'est une map vide immuable.
//
// La fonction construit l'URL complète avec GlobalData.base_url, l'endpoint et les query parameters,
// effectue la requête GET de manière asynchrone et retourne un Future<http.Response> contenant
// la réponse de l'API, qui pourra ensuite être décodée ou traitée ailleurs dans l'application.
//
// L'utilisation d'un mixin permet d'ajouter facilement cette méthode à plusieurs classes
// sans avoir besoin de créer une hiérarchie spécifique.

import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:test_flutter_android/data/global_data.dart';

mixin HttpExtensionHelper {
  Future<http.Response> getJsonApi({
    required String endpoint,
    Map<String, String> queryParameters = const {},
  }) async {
    final response = await http.get(
      Uri.https(GlobalData.base_url, endpoint, queryParameters),
    );
    return response;
  }

  Future<http.Response> postJsonApi({
    required String endpoint,
    required Map<String, dynamic> body,
  }) async {    
    final url = Uri.https(GlobalData.base_url, endpoint);
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body)
    );

    return response;
  }
}
