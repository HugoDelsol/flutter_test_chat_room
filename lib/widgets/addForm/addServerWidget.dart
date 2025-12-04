import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:test_flutter_android/data/repositories/server_repository.dart';
import 'package:test_flutter_android/widgets/globalWidgets/formText.dart';
import 'package:test_flutter_android/widgets/globalWidgets/glassMorphismeContainer.dart';

class AddServerWidget extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  const AddServerWidget({super.key, required this.formKey});

  @override
  State<AddServerWidget> createState() => _AddServerWidgetState();
}

class _AddServerWidgetState extends State<AddServerWidget> {
  final User? user = FirebaseAuth.instance.currentUser;

  final repository = ServerRepository();

/*   final ApiAddServer apiAddServer = ApiAddServer(
    baseUrl:
        "https://us-central1-messaging-backend-m2i.cloudfunctions.net/api/servers",
  ); */


  final TextEditingController _serverName = TextEditingController();
  final TextEditingController _imageUrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.5,
        width: MediaQuery.of(context).size.width * 0.5,
        child: GlassMorphWidget(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Center(
                child: SizedBox(
                  width: MediaQuery.of(context).size.width * 0.25,
                  child: Form(
                    key: widget.formKey,
                    child: Column(
                      children: [
                        MyTextFormWidget(
                          controller: _serverName,
                          label: "Nom du serveur",
                        ),
                        SizedBox(height: 10),
                        MyTextFormWidget(
                          controller: _imageUrl,
                          label: "Url de l'image",
                        ),
                        SizedBox(height: 10),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            minimumSize: const Size(500, 50),
                          ),
                          onPressed: () async {
                            if (widget.formKey.currentState!.validate()) {
                              try {
                                await ServerRepository().postServers(
                                  name: _serverName.text,
                                  imageUrl: _imageUrl.text,
                                );
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Serveur créer !'),
                                  ),
                                );
                                Navigator.pushNamed(context, '/');
                              } catch (e) {
                                print("erreur");
                              }
                            }
                          },
                          child: const Text("Création de mon serveur"),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
