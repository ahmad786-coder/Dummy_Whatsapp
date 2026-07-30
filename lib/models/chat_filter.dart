import 'package:flutter/material.dart';

class ChatFilter {
  final String label;
  final IconData icon;

  const ChatFilter({required this.label, required this.icon});
}

final List<ChatFilter> homeFilters = [
  const ChatFilter(label: "All", icon: Icons.all_inclusive),
  const ChatFilter(label: "Unread", icon: Icons.mark_chat_unread_outlined),
  const ChatFilter(label: "Favorites", icon: Icons.star_border_rounded),
  const ChatFilter(label: "Groups", icon: Icons.groups_outlined),
  const ChatFilter(label: "Important", icon: Icons.priority_high_rounded),
];
