import 'package:flutter/material.dart';
import 'package:whatsapp/models/chatlistmodel.dart';
import 'package:whatsapp/widgets/circular_avatar.dart';

import 'package:whatsapp/contents/colors.dart';

class ChatScreen extends StatefulWidget {
  final ChatTile chat;
  const ChatScreen({super.key, required this.chat});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  static const _border = OutlineInputBorder(
    borderSide: BorderSide.none,
    borderRadius: BorderRadius.all(Radius.circular(30)),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        elevation: 8,
        backgroundColor: Colors.black,
        shadowColor: bgcolor,
        titleSpacing: 5,
        leadingWidth: 98,
        leading: Row(
          children: [
            IconButton(
              icon: Icon(Icons.arrow_back),
              color: primaryTxtDark,
              onPressed: () => Navigator.pop(context),
            ),
            CircularAvatar(child: widget.chat.dpImage),
          ],
        ),
        title: Text(
          widget.chat.title,
          style: TextStyle(color: primaryTxtDark, fontSize: 20),
        ),
        actions: [
          Row(
            children: [
              Icon(Icons.call_outlined, color: primaryTxtDark),
              Icon(Icons.arrow_drop_down, color: primaryTxtDark),
            ],
          ),
          Icon(Icons.more_vert, color: primaryTxtDark),
        ],
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              "assets/bgwallpaper.png",
              opacity: AlwaysStoppedAnimation(0.3),
              fit: BoxFit.cover,
            ),
          ),
          Column(
            children: [
              Expanded(
                child: Center(
                  child: Text(
                    "Start the Conversation",
                    style: TextStyle(color: unreadBadge),
                  ),
                ),
              ),
              Container(
                color: Colors.transparent,
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        cursorColor: green,
                        style: TextStyle(color: primaryTxtDark),
                        decoration: InputDecoration(
                          focusColor: primaryTxtDark,
                          prefixIcon: Icon(
                            Icons.sticky_note_2_outlined,
                            color: secondaryTxtDark,
                            size: 23,
                          ),
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.attach_file,
                                color: secondaryTxtDark,
                                size: 23,
                              ),
                              SizedBox(width: 20),
                              Padding(
                                padding: const EdgeInsets.only(right: 10.0),
                                child: Icon(
                                  Icons.camera_alt_outlined,
                                  color: secondaryTxtDark,
                                  size: 23,
                                ),
                              ),
                            ],
                          ),
                          hintText: "Message",
                          hintStyle: TextStyle(
                            color: hintTxtDark,
                            fontSize: 18,
                          ),
                          enabledBorder: _border,
                          focusedBorder: _border,
                          errorBorder: _border,
                          focusedErrorBorder: _border,
                          isDense: true,
                          contentPadding: EdgeInsets.symmetric(vertical: 10),
                          fillColor: const Color(0xff242626),
                          filled: true,
                        ),
                      ),
                    ),
                    SizedBox(width: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: green,
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        iconSize: 25,
                        icon: Icon(Icons.mic, color: Color(0xFF2D2D2D)),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
