import 'package:flutter/material.dart';
import 'package:test_flutter_android/widgets/globalWidgets/widgetStyle.dart';


class MyTextFormWidget extends StatelessWidget {

  final TextEditingController controller;
  final String label;

  const MyTextFormWidget({
    super.key,
    required this.controller,
    required this.label
  }); 

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: label,
        labelStyle: AppStyle.baseText(),
      ),
    );
  }
}