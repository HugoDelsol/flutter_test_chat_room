import 'package:flutter/material.dart';
import 'package:test_flutter_android/data/models/server_model.dart';

class ServerProvider extends ChangeNotifier {
  
  ServerModel? selectedServerModel;

  void selectServer(ServerModel server) {
    selectedServerModel = server;
    notifyListeners();
  }
}
