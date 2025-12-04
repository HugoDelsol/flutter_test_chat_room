import 'package:flutter/material.dart';
import 'package:test_flutter_android/connection/login/screen/login.dart';
import 'package:test_flutter_android/connection/register/screen/register.dart';

class SwitchWidget extends StatefulWidget {
  const SwitchWidget({super.key});

  @override
  State<SwitchWidget> createState() => _SwitchWidgetState();
}

class _SwitchWidgetState extends State<SwitchWidget> {
  bool isLogin = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              "assets/5177978.jpg",
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            isLogin ? const LoginPage() : const RegisterPage(),
            FloatingActionButton(
              onPressed: () {
                setState(() {
                  isLogin = !isLogin;
                });
              },
             child: Icon(Icons.swap_horiz, size: 30),
            ),
          ],
        ),        
      ),
    );
  }
}
