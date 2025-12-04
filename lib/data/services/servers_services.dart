import 'dart:convert';
import 'package:test_flutter_android/data/models/server_model.dart';
import 'package:test_flutter_android/utils/http_extension_helper.dart';

class ServersServices with HttpExtensionHelper {
  Future<List<ServerModel>> getServers(String userId) async {
    final List<ServerModel> servers = [];
    final response = await getJsonApi(
      endpoint: "/api/servers",
      queryParameters: {"userId": userId},
    );
    if (response.statusCode != 200) return [];
    final data = jsonDecode(response.body);

    if (data["servers"] == null) return [];
    for (final s in data['servers']) {
      servers.add(ServerModel.fromJson(s));
    }
    //print(servers);
    return servers;
  }

  Future<ServerModel?> postServers(
    String userId,
    String name,
    String imageUrl,
  ) async {
    final response = await postJsonApi(
      endpoint: "/api/servers",
      body: {
        "name": name,
        "ownerId": userId,
        "imageUrl": imageUrl,
        "memberIds": [userId],
        "createdAt": DateTime.now().toIso8601String()
      },
    );

    print("body : ${response.body}");

    if (response.statusCode != 200) return null;
    final data = jsonDecode(response.body);
    return data;
  }
}
