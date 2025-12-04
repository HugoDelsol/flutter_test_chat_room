import 'package:flutter/material.dart';
import 'package:test_flutter_android/connection/user_auth.dart';
import 'package:test_flutter_android/widgets/globalWidgets/widgetStyle.dart';

class CustomFormLogin extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  //final Future<List<Map<String, dynamic>>> Function() getServerByUid;
  final void Function(String email, String password) onSubmit;

  const CustomFormLogin({
    super.key,
    required this.formKey,
    required this.onSubmit,
    //required this.getServerByUid,
  });

  @override
  State<CustomFormLogin> createState() => _CustomFormLoginState();
}

class _CustomFormLoginState extends State<CustomFormLogin> {
  final AuthService _auth = AuthService();

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Form(
        key: widget.formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Email
            TextFormField(
              controller: _emailController,
              style: AppStyle.baseText(),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Email",
                labelStyle: AppStyle.baseText(color: Colors.white54),
              ),
              keyboardType: TextInputType.emailAddress,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Remplir ce champ";
                }
                if (!RegExp(
                  r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                ).hasMatch(value)) {
                  return "Email invalide";
                }
                return null;
              },
            ),
            const SizedBox(height: 15),

            // Mot de passe
            TextFormField(
              controller: _passwordController,
              style: AppStyle.baseText(),
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Mot de passe",
                labelStyle: AppStyle.baseText(color: Colors.white54),
              ),
              obscureText: true,
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Remplir ce champ";
                }
                if (value.length < 6) {
                  return "Minimum 6 caractères";
                }
                return null;
              },
            ),
            const SizedBox(height: 20),

            // Bouton de validation
            ElevatedButton(
              style: ElevatedButton.styleFrom(minimumSize: const Size(500, 50)),

              onPressed: () async {
                if (widget.formKey.currentState!.validate()) {
                  final user = await _auth.signIn(
                    _emailController.text,
                    _passwordController.text,
                    context,
                  );

                  if (user != null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Formulaire validé !')),
                    );

                    Navigator.pushNamed(context, "/");
                  }

                  widget.onSubmit(
                    _emailController.text,
                    _passwordController.text,
                  );

                  //print("Email = ${_emailController.text}");
                  //print("Password = ${_passwordController.text}");
                } else {
                  print("Le formulaire n'est pas valide");
                }
              },
              child: const Text("Connexion"),
            ),
          ],
        ),
      ),
    );
  }
}
