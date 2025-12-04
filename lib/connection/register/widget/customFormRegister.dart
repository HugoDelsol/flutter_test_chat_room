import 'package:flutter/material.dart';
import 'package:test_flutter_android/connection/user_auth.dart';
import 'package:test_flutter_android/widgets/globalWidgets/widgetStyle.dart';

class CustomForm extends StatefulWidget {
  final GlobalKey<FormState> formKey;

  final void Function(String name, String email, String password) onSubmit;

  const CustomForm({super.key, required this.formKey, required this.onSubmit});

  @override
  State<CustomForm> createState() => _CustomFormState();
}

class _CustomFormState extends State<CustomForm> {
  final AuthService _auth = AuthService();

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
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
            // Nom / Texte
            TextFormField(
              controller: _nameController,
              decoration: InputDecoration(
                border: const OutlineInputBorder(),
                labelText: "Nom",
                labelStyle: AppStyle.baseText(),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Remplir ce champ";
                }
                return null;
              },
            ),
            const SizedBox(height: 15),

            // Email
            TextFormField(
              controller: _emailController,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Email",
                labelStyle: AppStyle.baseText(),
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
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                labelText: "Mot de passe",
                labelStyle: AppStyle.baseText(),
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
                  print("Formulaire validé !");

                  final user = await _auth.signUp(
                    _nameController.text,
                    _emailController.text,
                    _passwordController.text,
                  );
                  
                  print(user);

                  /* Navigator.pushNamed(context, "/"); */
                  widget.onSubmit(
                    _nameController.text,
                    _emailController.text,
                    _passwordController.text,
                  );

                  print("Nom = ${_nameController.text}");
                  print("Email = ${_emailController.text}");
                  print("Password = ${_passwordController.text}");

                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Formulaire validé !')),
                  );
                } else {
                  print("Le formulaire n'est pas valide");
                }
              },
              child: const Text("Inscription"),
            ),
          ],
        ),
      ),
    );
  }
}
