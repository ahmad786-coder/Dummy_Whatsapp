import 'package:flutter/material.dart';

import '../models/chat.dart';
import '../theme/app_theme.dart';

/// Circular avatar showing initials on a coloured background.
/// No images are used anywhere in this clone.
class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar({
    super.key,
    required this.initials,
    required this.colorValue,
    this.radius = 26,
    this.isOnline = false,
    this.isGroup = false,
    this.ringColor,
    this.ringWidth = 2.5,
  });

  final String initials;
  final int colorValue;
  final double radius;
  final bool isOnline;
  final bool isGroup;

  /// When set, draws a status-style ring around the avatar.
  final Color? ringColor;
  final double ringWidth;

  @override
  Widget build(BuildContext context) {
    final Widget avatar = CircleAvatar(
      radius: radius,
      backgroundColor: Color(colorValue),
      child: isGroup
          ? Icon(Icons.group, color: Colors.white, size: radius * 0.95)
          : Text(
              initials,
              style: TextStyle(
                color: Colors.white,
                fontSize: radius * 0.72,
                fontWeight: FontWeight.w600,
              ),
            ),
    );

    Widget result = avatar;
    if (ringColor != null) {
      result = Container(
        padding: const EdgeInsets.all(2.5),
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: ringColor!, width: ringWidth),
        ),
        child: avatar,
      );
    }

    if (!isOnline) return result;

    return Stack(
      clipBehavior: Clip.none,
      children: <Widget>[
        result,
        Positioned(
          right: 0,
          bottom: 0,
          child: Container(
            width: radius * 0.52,
            height: radius * 0.52,
            decoration: BoxDecoration(
              color: WaColors.green,
              shape: BoxShape.circle,
              border: Border.all(
                color: WaColors.scaffold(context),
                width: 2,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

/// Sent / delivered / read tick marks.
class MessageTicks extends StatelessWidget {
  const MessageTicks({
    super.key,
    required this.status,
    this.size = 16,
    this.onBubble = false,
  });

  final MessageStatus status;
  final double size;
  final bool onBubble;

  @override
  Widget build(BuildContext context) {
    if (status == MessageStatus.sent) {
      return Icon(
        Icons.done,
        size: size,
        color: WaColors.secondaryText(context),
      );
    }
    return Icon(
      Icons.done_all,
      size: size,
      color: status == MessageStatus.read
          ? WaColors.readBlue
          : WaColors.secondaryText(context),
    );
  }
}
