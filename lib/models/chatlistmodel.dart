import 'package:flutter/material.dart';

class ChatTile {
  final Image dpImage;
  final String title;
  final String subtitle;
  final String timeDate;
  final IconData? icon;
  final int unreadCount;
  final bool isOnline;
  final bool isGroup;

  ChatTile({
    required this.dpImage,
    required this.title,
    required this.subtitle,
    required this.timeDate,
    this.icon,
    required this.unreadCount,
    this.isOnline = false,
    this.isGroup = false,
  });
}

final List<ChatTile> chatList = [
  ChatTile(
    dpImage: Image.asset("assets/dp.jpg", fit: BoxFit.cover),
    title: "Ahmad",
    subtitle: "Assalam-U-Alaikum",
    timeDate: "10:30 AM",
    icon: Icons.notifications_off_sharp,
    unreadCount: 0,
  ),
  ChatTile(
    dpImage: Image.asset("assets/dp1.jpg", fit: BoxFit.cover),
    title: "Family Group",
    subtitle: "Ali: I'll be there soon",
    timeDate: "09:15 AM",
    unreadCount: 5,
    isOnline: false,
    isGroup: true,
  ),
  ChatTile(
    dpImage: Image.asset("assets/dp2.jpg", fit: BoxFit.cover),
    title: "Sarah",
    subtitle: "See you tomorrow!",
    timeDate: "Yesterday",
    unreadCount: 2,
    isOnline: true,
  ),
  ChatTile(
    dpImage: Image.asset("assets/dp3.jpg", fit: BoxFit.cover),
    title: "Work Team",
    subtitle: "Meeting at 3 PM",
    timeDate: "Yesterday",
    icon: Icons.notifications_off_rounded,
    unreadCount: 3,
    isOnline: false,
    isGroup: true,
  ),
  ChatTile(
    dpImage: Image.asset("assets/dp4.jpg", fit: BoxFit.cover),
    title: "Usman",
    subtitle: "Thanks for your help!",
    timeDate: "Yesterday",
    unreadCount: 0,
    isOnline: false,
  ),
];
