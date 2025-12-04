import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:test_flutter_android/widgets/globalWidgets/glassMorphismeContainer.dart';
import 'package:test_flutter_android/widgets/globalWidgets/widgetStyle.dart';
import 'package:test_flutter_android/widgets/home/headerWidgets/inputSearch.dart';

class HeaderNav extends StatefulWidget {
  const HeaderNav({super.key});

  @override
  State<HeaderNav> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<HeaderNav> {
  @override
  Widget build(BuildContext context) {
    return GlassMorphWidget(
      child: Container(
        height: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "# - Nom du channel",
              style: AppStyle.baseText(),
            ),
            SizedBox(
              width: MediaQuery.of(context).size.width * 0.3,
              child: InputSearch(),
            ),
            InkWell(
              onTap: () => (print("object")),
              child: InkWell(
                onTap: () async => {
                  await FirebaseAuth.instance.signOut(),
                  Navigator.pushNamed(context, "/register"),
                },
                child: Icon(
                  Icons.logout,
                  size: 40,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
