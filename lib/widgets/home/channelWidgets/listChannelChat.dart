import 'package:flutter/material.dart';
import 'package:test_flutter_android/widgets/globalWidgets/widgetStyle.dart';

class ListChatChannel extends StatelessWidget {
  const ListChatChannel({
    super.key,
    required this.channels,
  });

  final List<dynamic> channels;

  @override
  Widget build(BuildContext context) {
    return Container(              
      height: 200,
      margin: EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: const Color.fromARGB(124, 100, 84, 101),
        borderRadius: BorderRadius.circular(10),                
      ),
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: channels.map((channel) {
              return Container(
                margin: EdgeInsets.symmetric(vertical: 4),
                padding: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.black12),
                  borderRadius: BorderRadius.circular(8),                        
                ),                        
                child: InkWell(
                  onTap: () => print('Chat -> ${channel['name']}'),
                  child: Text(
                    "# -  ${channel['name']}",
                    style:  AppStyle.baseText(
                      fontStyle: FontStyle.italic
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}
