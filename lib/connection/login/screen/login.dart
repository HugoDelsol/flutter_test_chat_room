import 'package:flutter/material.dart';
import 'package:test_flutter_android/connection/login/widget/customFormLogin.dart';
import 'package:test_flutter_android/widgets/globalWidgets/glassMorphismeContainer.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SizedBox(
        height: MediaQuery.of(context).size.height * 0.5,
        width: MediaQuery.of(context).size.width * 0.5,
        child: GlassMorphWidget(
          child: Center(
            child: SizedBox(
              width: MediaQuery.of(context).size.width * 0.25,
              child: CustomFormLogin(
                formKey: formKey,
                onSubmit: (email, password) {
                  print(email);
                  print(password);
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
