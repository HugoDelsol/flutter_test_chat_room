import 'package:flutter/material.dart';
import 'package:test_flutter_android/widgets/globalWidgets/glassMorphismeContainer.dart';
import 'package:test_flutter_android/widgets/globalWidgets/widgetStyle.dart';

class MessageSection extends StatefulWidget {
  MessageSection({super.key});

  final controller = TextEditingController();

  @override
  State<MessageSection> createState() => _MessageSectionState();
}

class _MessageSectionState extends State<MessageSection> {
  @override
  Widget build(BuildContext context) {
    return GlassMorphWidget(
      child: Padding(
        padding: EdgeInsets.all(30),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  color: Color.fromARGB(28, 255, 114, 255),
                ),
              ),
            ),
            SizedBox(height: 40),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: TextField(                    
                    keyboardType: TextInputType.multiline,
                    minLines: 1,
                    maxLines: 10,
                    style: AppStyle.baseText(),
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.black12,
                      labelText: "Parlons chaaaaats, 'Miaouuu'",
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
                ),
                Padding(
                  padding: const EdgeInsets.all(14),
                  child: InkWell(                  
                    onTap: () => print("object"),
                    child: Icon(
                      Icons.send,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}