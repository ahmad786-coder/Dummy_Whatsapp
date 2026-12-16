/// Data models for the WhatsApp UI clone. Everything is local dummy data —
/// nothing is sent to or received from any real service.
library;

enum MessageStatus { sent, delivered, read }

enum MessageType { text, voice, image, document, location }

enum CallDirection { incoming, outgoing, missed }

enum CallKind { voice, video }

class Message {
  Message({
    required this.text,
    required this.isMe,
    required this.time,
    this.status = MessageStatus.read,
    this.type = MessageType.text,
    this.meta,
    this.reaction,
  });

  String text;
  final bool isMe;
  final String time;
  MessageStatus status;
  final MessageType type;

  /// Extra label for non-text messages, e.g. voice duration "0:42",
  /// a file name, or a place name.
  final String? meta;

  /// Emoji reaction added by long-pressing the bubble.
  String? reaction;
}

class Chat {
  Chat({
    required this.id,
    required this.name,
    required this.phone,
    required this.about,
    required this.colorValue,
    required this.lastMessage,
    required this.lastTime,
    required this.messages,
    this.unreadCount = 0,
    this.isOnline = false,
    this.isPinned = false,
    this.isArchived = false,
    this.isGroup = false,
    this.isMuted = false,
    this.isTyping = false,
    this.isFavourite = false,
    this.lastMessageStatus,
    this.members = const <String>[],
  });

  final String id;
  final String name;
  final String phone;
  final String about;
  final int colorValue;
  String lastMessage;
  String lastTime;
  final List<Message> messages;
  int unreadCount;
  bool isOnline;
  bool isPinned;
  bool isArchived;
  final bool isGroup;
  bool isMuted;
  bool isTyping;
  bool isFavourite;

  /// Tick state of the last message when it was sent by me (null otherwise).
  MessageStatus? lastMessageStatus;

  /// Group member names (empty for one-to-one chats).
  final List<String> members;

  /// Rotating auto-reply pointer used by the chat screen.
  int replyIndex = 0;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }

  String get presenceLabel {
    if (isTyping) return 'typing...';
    if (isGroup) {
      return members.isEmpty ? 'group chat' : members.join(', ');
    }
    return isOnline ? 'online' : 'last seen today at $lastTime';
  }
}

class StatusUpdate {
  StatusUpdate({
    required this.name,
    required this.colorValue,
    required this.timeAgo,
    required this.captions,
    this.viewed = false,
  });

  final String name;
  final int colorValue;
  final String timeAgo;
  final List<String> captions;
  bool viewed;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}

class CallEntry {
  const CallEntry({
    required this.name,
    required this.colorValue,
    required this.time,
    required this.direction,
    required this.kind,
    this.duration,
    this.count = 1,
  });

  final String name;
  final int colorValue;
  final String time;
  final CallDirection direction;
  final CallKind kind;
  final String? duration;
  final int count;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}

class Community {
  Community({
    required this.name,
    required this.description,
    required this.members,
    required this.colorValue,
    required this.announcement,
    required this.announcementTime,
  });

  final String name;
  final String description;
  final String members;
  final int colorValue;
  final String announcement;
  final String announcementTime;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}

class ChannelSuggestion {
  ChannelSuggestion({
    required this.name,
    required this.followers,
    required this.colorValue,
    this.following = false,
  });

  final String name;
  final String followers;
  final int colorValue;
  bool following;

  String get initials {
    final parts = name.trim().split(RegExp(r'\s+'));
    if (parts.isEmpty || parts.first.isEmpty) return '?';
    if (parts.length == 1) return parts.first[0].toUpperCase();
    return (parts[0][0] + parts[1][0]).toUpperCase();
  }
}
