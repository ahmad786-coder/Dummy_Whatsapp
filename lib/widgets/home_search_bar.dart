import 'package:flutter/material.dart';
import 'package:whatsapp/contents/colors.dart';

class HomeSearchBar extends StatelessWidget {
  final VoidCallback onTap;

  const HomeSearchBar({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AbsorbPointer(
        child: TextField(
          readOnly: true,
          cursorColor: hintTxtDark,
          style: const TextStyle(color: primaryTxtDark, fontSize: 17),
          decoration: InputDecoration(
            filled: true,
            fillColor: card,
            prefixIcon: const Icon(
              Icons.search,
              color: secondaryTxtDark,
              size: 24,
            ),
            border: OutlineInputBorder(
              borderSide: BorderSide.none,
              borderRadius: BorderRadius.circular(30),
            ),
            hintText: "Ask Meta AI or Search",
            hintStyle: const TextStyle(
              color: secondaryTxtDark,
              fontSize: 17,
              fontWeight: FontWeight.w400,
            ),
          ),
        ),
      ),
    );
  }
}
