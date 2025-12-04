import 'package:flutter/material.dart';

class AddBtn extends StatelessWidget {
  const AddBtn({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => {
        Navigator.pushNamed(context, "/addServer"),
        print("Ajouter un server"),
      },
      child: CircleAvatar(
        radius: 30,
        backgroundColor: Color.fromARGB(138, 247, 0, 255),
        child: Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
