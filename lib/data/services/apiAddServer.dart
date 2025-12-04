import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiAddServer {
  final String baseUrl;
  ApiAddServer({required this.baseUrl});

  Future<dynamic> addServer({
    required String name,
    required String imageUrl,
    required String userId,
    required String userName
  }) async {
    final url = Uri.parse(baseUrl);
    final response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'name': name,
        'ownerId': userId,
        'imageUrl': imageUrl,
        "memberIds": [userId],
      }),
    );
    print(response);

    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Erreur API: ${response.statusCode}');
    }
  }
}
