import 'package:flutter/material.dart';
import 'package:test_flutter_android/widgets/globalWidgets/widgetStyle.dart';


class InputSearch extends StatelessWidget {
  const InputSearch({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: TextField(
        style: AppStyle.baseText(),
        decoration: InputDecoration(
          prefixIcon: Icon(
            Icons.search,
            color: Colors.white,
          ),
          filled: true,
          fillColor: Colors.black12,
          labelText: "Recherche",
          labelStyle: AppStyle.baseText(color: Colors.white54),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black12),
            borderRadius: BorderRadius.circular(20),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.black12),
            borderRadius: BorderRadius.circular(20),
          ),
        ),
      ),
    );
  }
}