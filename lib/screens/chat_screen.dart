import 'dart:async';

import 'package:flutter/material.dart';

import '../contents/dummy_data.dart';
import '../models/chat.dart';
import '../theme/app_theme.dart';
import '../widgets/avatar.dart';
import '../widgets/message_bubble.dart';
import 'call_screen.dart';
import 'contact_info_screen.dart';

/// One-to-one / group conversation screen with local sending,
/// tick progression, typing indicator and an auto-reply simulation.
class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key, required this.chat});

  final Chat chat;

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Timer> _timers = <Timer>[];
  bool _showEmojiPanel = false;
  bool _isTyping = false;
  bool _hasText = false;

  Chat get chat => widget.chat;

  @override
  void initState() {
    super.initState();
    chat.unreadCount = 0;
    _controller.addListener(() {
      final bool has = _controller.text.trim().isNotEmpty;
      if (has != _hasText && mounted) setState(() => _hasText = has);
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
  }

  @override
  void dispose() {
    for (final Timer t in _timers) {
      t.cancel();
    }
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _later(Duration delay, VoidCallback action) {
    _timers.add(Timer(delay, () {
      if (mounted) action();
    }));
  }

  void _scrollToBottom() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
  }

  void _sendText() {
    final String text = _controller.text.trim();
    if (text.isEmpty) return;
    _controller.clear();
    _appendMine(Message(
      text: text,
      isMe: true,
      time: DummyData.nowTime(),
      status: MessageStatus.sent,
    ));
  }

  void _appendMine(Message message) {
    setState(() {
      chat.messages.add(message);
      chat.lastMessage = _previewFor(message);
      chat.lastTime = message.time;
      chat.lastMessageStatus = message.status;
      chat.isTyping = false;
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());

    // Tick progression: sent -> delivered -> read.
    _later(const Duration(milliseconds: 700), () {
      setState(() {
        message.status = MessageStatus.delivered;
        chat.lastMessageStatus = MessageStatus.delivered;
      });
    });
    _later(const Duration(milliseconds: 1400), () {
      setState(() {
        message.status = MessageStatus.read;
        chat.lastMessageStatus = MessageStatus.read;
      });
    });

    // Simulated reply: typing indicator, then a canned answer.
    _later(const Duration(milliseconds: 1600), () {
      setState(() => _isTyping = true);
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
    });
    _later(const Duration(milliseconds: 3000), () {
      final String reply =
          DummyData.autoReplies[chat.replyIndex % DummyData.autoReplies.length];
      chat.replyIndex++;
      setState(() {
        _isTyping = false;
        chat.messages.add(Message(
          text: reply,
          isMe: false,
          time: DummyData.nowTime(),
        ));
        chat.lastMessage = chat.isGroup ? '${chat.name}: $reply' : reply;
        chat.lastTime = DummyData.nowTime();
        chat.lastMessageStatus = null;
      });
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
    });
  }

  String _previewFor(Message message) {
    switch (message.type) {
      case MessageType.voice:
        return 'Voice message (${message.meta ?? ''})';
      case MessageType.image:
        return 'Photo';
      case MessageType.document:
        return message.text;
      case MessageType.location:
        return 'Location';
      case MessageType.text:
        return message.text;
    }
  }

  void _sendVoiceNote() {
    _appendMine(Message(
      text: '',
      isMe: true,
      time: DummyData.nowTime(),
      status: MessageStatus.sent,
      type: MessageType.voice,
      meta: '0:07',
    ));
  }

  void _showAttachSheet() {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: WaColors.scaffold(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext sheetContext) {
        final List<(IconData, String, Color, VoidCallback)> options =
            <(IconData, String, Color, VoidCallback)>[
          (
            Icons.insert_drive_file,
            'Document',
            const Color(0xFF7F66FF),
            () => _appendMine(Message(
                  text: 'Project report.pdf',
                  isMe: true,
                  time: DummyData.nowTime(),
                  status: MessageStatus.sent,
                  type: MessageType.document,
                  meta: 'PDF · 1.2 MB',
                )),
          ),
          (
            Icons.photo_camera,
            'Camera',
            const Color(0xFFD3396D),
            () => _appendMine(Message(
                  text: 'Photo',
                  isMe: true,
                  time: DummyData.nowTime(),
                  status: MessageStatus.sent,
                  type: MessageType.image,
                  meta: 'Photo',
                )),
          ),
          (
            Icons.photo,
            'Gallery',
            const Color(0xFFBF59CF),
            () => _appendMine(Message(
                  text: 'Gallery se photo',
                  isMe: true,
                  time: DummyData.nowTime(),
                  status: MessageStatus.sent,
                  type: MessageType.image,
                  meta: 'Photo',
                )),
          ),
          (
            Icons.headphones,
            'Audio',
            const Color(0xFFF06900),
            _sendVoiceNote,
          ),
          (
            Icons.location_on,
            'Location',
            const Color(0xFF1DAA61),
            () => _appendMine(Message(
                  text: 'Rahim Yar Khan, Punjab',
                  isMe: true,
                  time: DummyData.nowTime(),
                  status: MessageStatus.sent,
                  type: MessageType.location,
                  meta: 'Current location',
                )),
          ),
          (
            Icons.person,
            'Contact',
            const Color(0xFF0EABF4),
            () => _appendMine(Message(
                  text: 'Contact card: Ahmed Raza',
                  isMe: true,
                  time: DummyData.nowTime(),
                  status: MessageStatus.sent,
                )),
          ),
        ];
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 28),
          child: GridView.count(
            crossAxisCount: 3,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: options
                .map(
                  ((IconData, String, Color, VoidCallback) o) => InkWell(
                    onTap: () {
                      Navigator.of(sheetContext).pop();
                      o.$4();
                    },
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        CircleAvatar(
                          radius: 26,
                          backgroundColor: o.$3,
                          child: Icon(o.$1, color: Colors.white, size: 26),
                        ),
                        const SizedBox(height: 8),
                        Text(o.$2, style: const TextStyle(fontSize: 13)),
                      ],
                    ),
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }

  void _showReactions(Message message) {
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (BuildContext sheetContext) {
        const List<String> reactions = <String>[
          '👍', '❤️', '😂', '😮', '😢', '🙏',
        ];
        return Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: WaColors.scaffold(context),
            borderRadius: BorderRadius.circular(28),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: reactions
                .map(
                  (String emoji) => InkWell(
                    onTap: () {
                      Navigator.of(sheetContext).pop();
                      setState(() {
                        message.reaction =
                            message.reaction == emoji ? null : emoji;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(6),
                      child: Text(emoji, style: const TextStyle(fontSize: 26)),
                    ),
                  ),
                )
                .toList(),
          ),
        );
      },
    );
  }

  void _openCall(bool video) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => CallScreen(
          name: chat.name,
          colorValue: chat.colorValue,
          initials: chat.initials,
          isVideo: video,
        ),
      ),
    );
  }

  void _onMenu(String value) {
    switch (value) {
      case 'info':
        Navigator.of(context).push(
          MaterialPageRoute<void>(
            builder: (BuildContext context) =>
                ContactInfoScreen(chat: chat),
          ),
        );
        break;
      case 'mute':
        setState(() => chat.isMuted = !chat.isMuted);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(chat.isMuted
                ? 'Notifications muted'
                : 'Notifications unmuted'),
          ),
        );
        break;
      case 'clear':
        setState(() {
          chat.messages.clear();
          chat.lastMessage = '';
          chat.lastMessageStatus = null;
        });
        break;
      case 'search':
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Search in chat (demo)')),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    final String subtitle = _isTyping
        ? 'typing...'
        : (chat.isGroup
            ? chat.presenceLabel
            : (chat.isOnline ? 'online' : chat.presenceLabel));

    return Scaffold(
      backgroundColor: WaColors.chatBackground(context),
      appBar: AppBar(
        titleSpacing: 0,
        title: InkWell(
          onTap: () => _onMenu('info'),
          child: Row(
            children: <Widget>[
              InitialsAvatar(
                initials: chat.initials,
                colorValue: chat.colorValue,
                radius: 19,
                isGroup: chat.isGroup,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      chat.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: _isTyping
                            ? WaColors.green
                            : WaColors.secondaryText(context),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.videocam_outlined),
            tooltip: 'Video call',
            onPressed: () => _openCall(true),
          ),
          IconButton(
            icon: const Icon(Icons.call_outlined),
            tooltip: 'Voice call',
            onPressed: () => _openCall(false),
          ),
          PopupMenuButton<String>(
            onSelected: _onMenu,
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              PopupMenuItem<String>(
                value: 'info',
                child: Text(chat.isGroup ? 'Group info' : 'View contact'),
              ),
              const PopupMenuItem<String>(
                value: 'search',
                child: Text('Search'),
              ),
              PopupMenuItem<String>(
                value: 'mute',
                child: Text(
                    chat.isMuted ? 'Unmute notifications' : 'Mute notifications'),
              ),
              const PopupMenuItem<String>(
                value: 'clear',
                child: Text('Clear chat'),
              ),
            ],
          ),
        ],
      ),
      body: Column(
        children: <Widget>[
          Expanded(
            child: Stack(
              children: <Widget>[
                Positioned.fill(
                  child: CustomPaint(
                    painter: _DoodlePainter(
                      color: WaColors.isDark(context)
                          ? Colors.white.withOpacity(0.03)
                          : Colors.black.withOpacity(0.035),
                    ),
                  ),
                ),
                ListView(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  children: <Widget>[
                    _DateDivider(label: 'Today'),
                    const _EncryptionNotice(),
                    ...chat.messages.map(
                      (Message message) => MessageBubble(
                        message: message,
                        onLongPress: () => _showReactions(message),
                      ),
                    ),
                    if (_isTyping) const _TypingBubble(),
                    const SizedBox(height: 8),
                  ],
                ),
              ],
            ),
          ),
          _buildComposer(context),
          if (_showEmojiPanel) _buildEmojiPanel(context),
        ],
      ),
    );
  }

  Widget _buildComposer(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(6, 4, 6, 8),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: <Widget>[
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: WaColors.receivedBubble(context),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: <Widget>[
                    IconButton(
                      icon: Icon(
                        _showEmojiPanel
                            ? Icons.keyboard
                            : Icons.emoji_emotions_outlined,
                        color: WaColors.secondaryText(context),
                      ),
                      tooltip: 'Emoji',
                      onPressed: () => setState(
                          () => _showEmojiPanel = !_showEmojiPanel),
                    ),
                    Expanded(
                      child: TextField(
                        controller: _controller,
                        minLines: 1,
                        maxLines: 5,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _sendText(),
                        decoration: InputDecoration(
                          hintText: 'Message',
                          hintStyle: TextStyle(
                            color: WaColors.secondaryText(context),
                          ),
                          border: InputBorder.none,
                          contentPadding:
                              const EdgeInsets.symmetric(vertical: 12),
                        ),
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        Icons.attach_file,
                        color: WaColors.secondaryText(context),
                      ),
                      tooltip: 'Attach',
                      onPressed: _showAttachSheet,
                    ),
                    if (!_hasText)
                      IconButton(
                        icon: Icon(
                          Icons.camera_alt_outlined,
                          color: WaColors.secondaryText(context),
                        ),
                        tooltip: 'Camera',
                        onPressed: () => _appendMine(Message(
                          text: 'Photo',
                          isMe: true,
                          time: DummyData.nowTime(),
                          status: MessageStatus.sent,
                          type: MessageType.image,
                          meta: 'Photo',
                        )),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 6),
            Material(
              color: WaColors.green,
              shape: const CircleBorder(),
              child: IconButton(
                icon: Icon(
                  _hasText ? Icons.send : Icons.mic,
                  color: Colors.white,
                ),
                tooltip: _hasText ? 'Send' : 'Voice message',
                onPressed: _hasText ? _sendText : _sendVoiceNote,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmojiPanel(BuildContext context) {
    return Container(
      height: 230,
      color: WaColors.scaffold(context),
      child: GridView.count(
        crossAxisCount: 8,
        padding: const EdgeInsets.all(8),
        children: DummyData.emojis
            .map(
              (String emoji) => InkWell(
                onTap: () {
                  _controller.text = '${_controller.text}$emoji';
                  _controller.selection = TextSelection.fromPosition(
                    TextPosition(offset: _controller.text.length),
                  );
                },
                child: Center(
                  child: Text(emoji, style: const TextStyle(fontSize: 26)),
                ),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _DateDivider extends StatelessWidget {
  const _DateDivider({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: WaColors.dateChip(context),
          borderRadius: BorderRadius.circular(8),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 1,
              offset: const Offset(0, 1),
            ),
          ],
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12.5,
            color: WaColors.secondaryText(context),
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

class _EncryptionNotice extends StatelessWidget {
  const _EncryptionNotice();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        margin: const EdgeInsets.fromLTRB(40, 2, 40, 10),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: WaColors.encryptionChip(context),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Icon(
              Icons.lock,
              size: 13,
              color: WaColors.secondaryText(context),
            ),
            const SizedBox(width: 5),
            Flexible(
              child: Text(
                'Messages are end-to-end encrypted in the real app. '
                'This is a UI clone — nothing leaves your device.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 11.5,
                  color: WaColors.secondaryText(context),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TypingBubble extends StatelessWidget {
  const _TypingBubble();

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(left: 8, top: 2, bottom: 2),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: WaColors.receivedBubble(context),
          borderRadius: const BorderRadius.only(
            topRight: Radius.circular(8),
            bottomLeft: Radius.circular(8),
            bottomRight: Radius.circular(8),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            _dot(context, 0.35),
            const SizedBox(width: 4),
            _dot(context, 0.6),
            const SizedBox(width: 4),
            _dot(context, 1.0),
          ],
        ),
      ),
    );
  }

  Widget _dot(BuildContext context, double opacity) {
    return Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(
        color: WaColors.secondaryText(context).withOpacity(opacity),
        shape: BoxShape.circle,
      ),
    );
  }
}

/// Faint doodle-style dot pattern behind the conversation.
class _DoodlePainter extends CustomPainter {
  _DoodlePainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()..color = color;
    const double gap = 34;
    for (double y = gap / 2; y < size.height; y += gap) {
      for (double x = gap / 2; x < size.width; x += gap) {
        canvas.drawCircle(Offset(x, y), 2.2, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant _DoodlePainter oldDelegate) =>
      oldDelegate.color != color;
}
