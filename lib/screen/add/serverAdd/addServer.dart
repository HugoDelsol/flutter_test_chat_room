import 'package:flutter/material.dart';
import 'package:test_flutter_android/widgets/addForm/addServerWidget.dart';

class AddServer extends StatefulWidget {
  const AddServer({super.key});

  @override
  State<AddServer> createState() => _AddServerState();
}

class _AddServerState extends State<AddServer> {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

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
        child: AddServerWidget(
          formKey: formKey,
        ),
      ),
    );
  }
}
