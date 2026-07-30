import 'package:flutter/material.dart';

class MenuItem {
  final String label;
  final IconData? icon;

  const MenuItem({required this.label, this.icon});
}

final List<MenuItem> menuItems = [
  const MenuItem(label: "New Group", icon: Icons.group_add_outlined),
  const MenuItem(label: "New Community", icon: Icons.people_outline),
  const MenuItem(label: "Broadcast lists", icon: Icons.campaign_outlined),
  const MenuItem(label: "Linked Devices", icon: Icons.devices_outlined),
  const MenuItem(label: "Starred", icon: Icons.star_border_rounded),
  const MenuItem(label: "Read all", icon: Icons.mark_email_read_outlined),
  const MenuItem(label: "Settings", icon: Icons.settings_outlined),
  const MenuItem(label: "Switch accounts", icon: Icons.swap_horiz_outlined),
];
