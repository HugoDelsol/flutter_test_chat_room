import 'package:test_flutter_android/data/global_data.dart';
import 'package:test_flutter_android/data/models/server_model.dart';
import 'package:test_flutter_android/data/services/servers_services.dart';

class ServerRepository {
  final ServersServices _serversServices = ServersServices();

  Future<List<ServerModel>> getServers({
    String userId = GlobalData.user_id,
  }) async {
    return await _serversServices.getServers(userId);
  }

  Future<ServerModel?> postServers({
    String userId = GlobalData.user_id,
    required String name,
    required String imageUrl,
  }) async {
    //print("${userId} ${name} ${imageUrl}");
    return await _serversServices.postServers(userId, name, imageUrl);
  }
}
