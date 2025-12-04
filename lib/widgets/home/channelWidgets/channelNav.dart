import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:test_flutter_android/providers/server_provider.dart';
import 'package:test_flutter_android/widgets/globalWidgets/glassMorphismeContainer.dart';
import 'package:test_flutter_android/widgets/home/channelWidgets/listChannelChat.dart';
import 'package:test_flutter_android/widgets/globalWidgets/widgetStyle.dart';

class ChatNav extends StatelessWidget {
  ChatNav({super.key});

  final User? user = FirebaseAuth.instance.currentUser;

  final List channels = [
    {'name': 'general-chat'},
    {'name': 'loot-chat'},
    {'name': 'trade-chat'},
    {'name': 'event-chat'},
    {'name': 'story-chat'},
    {'name': 'guide-chat'},
    {'name': 'discussion-chat'},
    {'name': 'team-chat'},
    {'name': 'secret-chat'},
  ];

  @override
  Widget build(BuildContext context) {
    final selectedServer = Provider.of<ServerProvider>(context);
    final server = selectedServer.selectedServerModel;

    return GlassMorphWidget(
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 22, horizontal: 14),
        child: Column(
          children: [
            Row(
              children: [
                InkWell(
                  onTap: () => print("Server Actuelle"),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(40),
                    child: SizedBox(
                      height: 80,
                      width: 80,
                      child: Image.network(
                        "${server?.imageUrl}",
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Flexible(
                  child: Text(
                    "${server?.name}",
                    style: AppStyle.baseText(),
                  ),
                ),
              ],
            ),
            LineStyle.basePadding(),
            Row(
              //mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Flexible(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Serveur créer par : ${server?.ownerId}",
                        style: AppStyle.baseText(color: Colors.white60),
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Le ${server}",
                        style: AppStyle.baseText(color: Colors.white60),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            LineStyle.basePadding(),
            Row(
              children: [
                Icon(Icons.keyboard_arrow_down, color: Colors.white),
                SizedBox(width: 10),
                Text(
                  "Channel",
                  style: AppStyle.baseText(),
                ),
                Spacer(),
                InkWell(
                  onTap: () => print("Ajouter un server"),
                  child: CircleAvatar(
                    radius: 15,
                    backgroundColor: Color.fromARGB(133, 247, 0, 255),
                    child: Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 15,
                    ),
                  ),
                ),
              ],
            ),
            ListChatChannel(channels: channels),
            LineStyle.basePadding(),
            Spacer(),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundImage: AssetImage(
                    "pngtree-casual-man-flat-design-avatar-profile-picture-vector-png-image_15526568.png",
                  ),
                ),
                SizedBox(width: 10),
                Text(
                  "${user?.displayName}",
                  style: AppStyle.baseText(),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
