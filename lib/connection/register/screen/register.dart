import 'package:flutter/material.dart';
import 'package:test_flutter_android/connection/register/widget/customFormRegister.dart';
import 'package:test_flutter_android/widgets/globalWidgets/glassMorphismeContainer.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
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
              child: CustomForm(
                formKey: formKey,
                onSubmit: (name, email, password) {
                 // print(password);
                 // print(email);
                 // print(name);
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
