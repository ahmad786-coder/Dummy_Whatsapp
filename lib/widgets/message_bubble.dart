import 'package:flutter/material.dart';

import '../models/chat.dart';
import '../theme/app_theme.dart';
import 'avatar.dart';

/// One chat bubble: text, voice note, photo, document or location,
/// with time + ticks and an optional emoji reaction.
class MessageBubble extends StatelessWidget {
  const MessageBubble({
    super.key,
    required this.message,
    this.onLongPress,
  });

  final Message message;
  final VoidCallback? onLongPress;

  @override
  Widget build(BuildContext context) {
    final bool isMe = message.isMe;
    final Color bubbleColor = isMe
        ? WaColors.sentBubble(context)
        : WaColors.receivedBubble(context);
    final Color textColor = WaColors.primaryText(context);

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,
      child: GestureDetector(
        onLongPress: onLongPress,
        child: Container(
          constraints: BoxConstraints(
            maxWidth: MediaQuery.of(context).size.width * 0.78,
          ),
          margin: EdgeInsets.only(
            left: isMe ? 48 : 8,
            right: isMe ? 8 : 48,
            top: 2,
            bottom: message.reaction != null ? 14 : 2,
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: <Widget>[
              Container(
                padding: const EdgeInsets.fromLTRB(9, 6, 9, 6),
                decoration: BoxDecoration(
                  color: bubbleColor,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(isMe ? 8 : 0),
                    topRight: Radius.circular(isMe ? 0 : 8),
                    bottomLeft: const Radius.circular(8),
                    bottomRight: const Radius.circular(8),
                  ),
                  boxShadow: <BoxShadow>[
                    BoxShadow(
                      color: Colors.black.withOpacity(0.08),
                      blurRadius: 1,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    _buildContent(context, textColor),
                    const SizedBox(height: 2),
                    Row(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: <Widget>[
                        const Spacer(),
                        Text(
                          message.time,
                          style: TextStyle(
                            fontSize: 11,
                            color: WaColors.secondaryText(context),
                          ),
                        ),
                        if (isMe) ...<Widget>[
                          const SizedBox(width: 3),
                          MessageTicks(
                            status: message.status,
                            size: 15,
                            onBubble: true,
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              ),
              if (message.reaction != null)
                Positioned(
                  bottom: -12,
                  left: isMe ? null : 6,
                  right: isMe ? 6 : null,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                    decoration: BoxDecoration(
                      color: WaColors.receivedBubble(context),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: <BoxShadow>[
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 2,
                        ),
                      ],
                    ),
                    child: Text(
                      message.reaction!,
                      style: const TextStyle(fontSize: 13),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContent(BuildContext context, Color textColor) {
    switch (message.type) {
      case MessageType.voice:
        return _VoiceContent(message: message, textColor: textColor);
      case MessageType.image:
        return _ImageContent(message: message, textColor: textColor);
      case MessageType.document:
        return _DocumentContent(message: message, textColor: textColor);
      case MessageType.location:
        return _LocationContent(message: message, textColor: textColor);
      case MessageType.text:
        return Text(
          message.text,
          style: TextStyle(fontSize: 15.5, color: textColor, height: 1.3),
        );
    }
  }
}

class _VoiceContent extends StatefulWidget {
  const _VoiceContent({required this.message, required this.textColor});

  final Message message;
  final Color textColor;

  @override
  State<_VoiceContent> createState() => _VoiceContentState();
}

class _VoiceContentState extends State<_VoiceContent> {
  bool _playing = false;

  @override
  Widget build(BuildContext context) {
    final List<double> bars = <double>[
      6, 10, 14, 9, 16, 12, 18, 11, 8, 15, 13, 7, 10, 16, 9, 12, 6, 11,
    ];
    return SizedBox(
      width: 210,
      child: Row(
        children: <Widget>[
          IconButton(
            visualDensity: VisualDensity.compact,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            icon: Icon(
              _playing ? Icons.pause_circle_filled : Icons.play_circle_filled,
              size: 36,
              color: WaColors.secondaryText(context),
            ),
            onPressed: () => setState(() => _playing = !_playing),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: bars
                      .map(
                        (double h) => Container(
                          width: 2.5,
                          height: h,
                          margin: const EdgeInsets.only(right: 2),
                          decoration: BoxDecoration(
                            color: _playing
                                ? WaColors.teal
                                : WaColors.secondaryText(context),
                            borderRadius: BorderRadius.circular(2),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 3),
                Text(
                  widget.message.meta ?? '0:00',
                  style: TextStyle(
                    fontSize: 11,
                    color: WaColors.secondaryText(context),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ImageContent extends StatelessWidget {
  const _ImageContent({required this.message, required this.textColor});

  final Message message;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: 240,
          height: 160,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            gradient: const LinearGradient(
              colors: <Color>[Color(0xFF008069), Color(0xFF25D366)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Center(
            child: Icon(Icons.image, color: Colors.white70, size: 48),
          ),
        ),
        if (message.text.isNotEmpty) ...<Widget>[
          const SizedBox(height: 5),
          Text(
            message.text,
            style: TextStyle(fontSize: 15, color: textColor),
          ),
        ],
      ],
    );
  }
}

class _DocumentContent extends StatelessWidget {
  const _DocumentContent({required this.message, required this.textColor});

  final Message message;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 240,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.05),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: const Color(0xFFD32F2F),
              borderRadius: BorderRadius.circular(6),
            ),
            child: const Icon(
              Icons.picture_as_pdf,
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  message.text,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(fontSize: 14, color: textColor),
                ),
                if (message.meta != null)
                  Text(
                    message.meta!,
                    style: TextStyle(
                      fontSize: 11.5,
                      color: WaColors.secondaryText(context),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LocationContent extends StatelessWidget {
  const _LocationContent({required this.message, required this.textColor});

  final Message message;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Container(
          width: 240,
          height: 120,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(6),
            gradient: const LinearGradient(
              colors: <Color>[Color(0xFFA5D6A7), Color(0xFFC8E6C9)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: const Center(
            child: Icon(Icons.location_on, color: Color(0xFFD32F2F), size: 40),
          ),
        ),
        const SizedBox(height: 5),
        Text(
          message.text,
          style: TextStyle(fontSize: 15, color: textColor),
        ),
        if (message.meta != null)
          Text(
            message.meta!,
            style: TextStyle(
              fontSize: 11.5,
              color: WaColors.secondaryText(context),
            ),
          ),
      ],
    );
  }
}
