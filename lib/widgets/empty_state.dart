import 'package:flutter/material.dart';
import 'package:whatsapp/contents/colors.dart';

class EmptyState extends StatelessWidget {
  final String message;

  const EmptyState({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.only(top: 40),
        child: Text(
          message,
          style: const TextStyle(
            color: secondaryTxtDark,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}
