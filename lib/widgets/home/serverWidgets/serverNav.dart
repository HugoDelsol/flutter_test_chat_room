import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_flutter_android/data/models/server_model.dart';
import 'package:test_flutter_android/data/repositories/server_repository.dart';
import 'package:test_flutter_android/providers/server_provider.dart';
import 'package:test_flutter_android/widgets/home/serverWidgets/addBtn.dart';
import 'package:test_flutter_android/widgets/globalWidgets/glassMorphismeContainer.dart';

class ServerNav extends StatefulWidget {
  const ServerNav({super.key});

  @override
  State<ServerNav> createState() => _ServerNavState();
}

class _ServerNavState extends State<ServerNav> {
  String? index;
  final repository = ServerRepository();

  @override
  Widget build(BuildContext context) {
    return GlassMorphWidget(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Align(
          alignment: Alignment.center,
          // Consumer pour accéder au provider avec un contexte valide
          child: Consumer<ServerProvider>(
            builder: (context, selectServer, child) {
              return FutureBuilder<List<ServerModel>>(
                future: repository.getServers(),
                builder: (context, snapshot) {
                  final servers = snapshot.data ?? [];
                  return Column(
                    children: [
                      for (var s in servers)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: SizedBox(
                            height: 60,
                            child: InkWell(
                              onTap: () {
                                setState(() {
                                  index = s.id; // pour l'effet visuel
                                });
                                selectServer.selectServer(
                                  s,
                                );
                                print(s);// met à jour le provider
                              },
                              child: s.id == index
                                  ? ClipRRect(
                                      borderRadius: BorderRadius.circular(5),
                                      child: SizedBox(
                                        width: 60,
                                        height: 60,
                                        child: Image.network(
                                          s.imageUrl,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    )
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(30),
                                      child: SizedBox(
                                        width: 60,
                                        height: 60,
                                        child: Image.network(
                                          s.imageUrl,
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                            ),
                          ),
                        ),
                      const Spacer(),
                      const AddBtn(),
                    ],
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}
