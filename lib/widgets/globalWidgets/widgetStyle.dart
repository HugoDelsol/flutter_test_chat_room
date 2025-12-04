import 'package:flutter/material.dart';

class AppStyle {
  static TextStyle baseText({
    Color color = Colors.white,
    double size = 16,
    FontWeight weight = FontWeight.normal,
    FontStyle fontStyle = FontStyle.normal,
  }) {
    return TextStyle(
      color: color,
      fontSize: size,
      fontWeight: weight,
      fontStyle: fontStyle,
    );
  }
}

class LineStyle {
  static Padding basePadding() {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 26),
      child: Container(
        height: 1,
        color: Color.fromARGB(255, 247, 0, 255),
        width: 200,
      ),
    );
  }
}

