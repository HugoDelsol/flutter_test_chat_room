import 'dart:convert';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;

class ApiGetServer {
  Future<List<Map<String, dynamic>>> getServerByUid({String? uid}) async {
    User? user = FirebaseAuth.instance.currentUser;
    //print(user);

    if (user == null) return [];

    final url = Uri.https(
      "us-central1-messaging-backend-m2i.cloudfunctions.net",
      "/api/servers",
      {
        'userId': user.uid,
        if (uid != null) 'uid': uid,
      },
    );
    // Uri.parse(
    //   "https://us-central1-messaging-backend-m2i.cloudfunctions.net/api/servers",
    // ).replace(
    //   queryParameters: {
    //     'userId': user.uid,
    //     if (uid != null) 'uid': uid,
    //   },
    // );

    final response = await http.get(
      url,
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      //print("data $data");
      return List<Map<String, dynamic>>.from(data['servers']);
    } else {
      throw Exception('Erreur API: ${response.statusCode}');
    }
  }
}
