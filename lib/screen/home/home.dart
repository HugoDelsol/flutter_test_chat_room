import 'package:flutter/material.dart';
import 'package:test_flutter_android/widgets/home/headerWidgets/headerNav.dart';
import 'package:test_flutter_android/widgets/home/messageWidgets/messageSection.dart';
import 'package:test_flutter_android/widgets/home/serverWidgets/serverNav.dart';
import 'package:test_flutter_android/widgets/home/channelWidgets/channelNav.dart';

class Home extends StatelessWidget {
  const Home({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/5177978.jpg',
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Row(
          children: [
            SizedBox(
              width: 500,
              child: Row(
                children: [
                  SizedBox(
                    width: 160,
                    child: ServerNav(),
                  ),
                  Expanded(
                    child: ChatNav(),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Column(
                children: [
                  SizedBox(
                    height: 120,
                    child: HeaderNav(),
                  ),
                  Expanded(
                    child: Row(
                      children: [
                        Expanded(
                          child: MessageSection(),
                        ),
                        
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
