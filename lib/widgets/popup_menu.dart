import 'package:flutter/material.dart';
import 'package:whatsapp/contents/colors.dart';

class PopupMenu extends StatelessWidget {
  final VoidCallback onClose;
  final List<MenuItemTile> items;

  const PopupMenu({
    super.key,
    required this.onClose,
    required this.items,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    return Stack(
      children: [
        GestureDetector(
          onTap: onClose,
          behavior: HitTestBehavior.translucent,
          child: SizedBox(width: double.infinity, height: double.infinity),
        ),
        Positioned(
          right: 0,
          top: MediaQuery.of(context).padding.top + kToolbarHeight,
          width: screenWidth / 1.8,
          child: Material(
            color: bgcolor,
            elevation: 8,
            borderRadius: BorderRadius.circular(12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: items,
            ),
          ),
        ),
      ],
    );
  }
}

class MenuItemTile extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const MenuItemTile({
    super.key,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      dense: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 1),
      title: Text(
        label,
        style: const TextStyle(color: primaryTxtDark, fontSize: 16),
      ),
      onTap: onTap,
    );
  }
}
