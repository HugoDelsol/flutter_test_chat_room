import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:firebase_auth/firebase_auth.dart';

class UserService {
  final String baseUrl =
      "https://us-central1-messaging-backend-m2i.cloudfunctions.net/api/users";

  Future<void> createUserInBackend(User user) async {
    final url = Uri.parse(baseUrl);
    print(user.uid);

    final body = {
      "userId": user.uid,
      "username": user.email,
    };

    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode(body),
    );

    if (response.statusCode != 200) {
      print("Erreur POST /users : ${response.body}");
    } else {
      print("Utilisateur enregistré dans le backend");
    }
  }

  Future<Map<String, dynamic>> fetchUserInBackend(String userId) async {
    final url = Uri.parse("$baseUrl/$userId");
    final response = await http.get(url);

    if (response.statusCode == 200) {
      final dataUser = jsonDecode(response.body);

      return dataUser as Map<String, dynamic>;
    } else {
      print("Utiliseteur $userId non trouvé");

      throw Exception(
        'Failed to load user. Status code: ${response.statusCode}',
      );
    }
  }
}
