import '../models/chat.dart';

/// All dummy data for the clone. Pakistani names, Roman Urdu / English
/// messages. No real people, no real phone numbers, no network.
class DummyData {
  DummyData._();

  static const String myName = 'Ahmad';
  static const String myPhone = '+92 300 1234567';
  static const String myAbout = 'Hey there! I am using WhatsApp Clone.';
  static const int myColor = 0xFF008069;

  static Message _m(
    String text,
    bool isMe,
    String time, [
    MessageStatus status = MessageStatus.read,
  ]) =>
      Message(text: text, isMe: isMe, time: time, status: status);

  static final List<Chat> chats = <Chat>[
    Chat(
      id: 'ammi',
      name: 'Ammi',
      phone: '+92 321 5550101',
      about: 'Family first',
      colorValue: 0xFFAD1457,
      lastMessage: 'Beta khana kha liya?',
      lastTime: '9:41 AM',
      unreadCount: 2,
      isOnline: true,
      isPinned: true,
      isFavourite: true,
      messages: <Message>[
        _m('Assalam o alaikum Ammi', true, '9:30 AM'),
        _m('Wa alaikum assalam beta, kaisa hai?', false, '9:32 AM'),
        _m('Alhamdulillah theek hun. Aaj university se jaldi aa jaunga', true,
            '9:35 AM'),
        _m('Theek hai, main biryani bana rahi hun', false, '9:38 AM'),
        _m('Wah! Phir to main time par pohanch jaunga 😋', true, '9:39 AM'),
        _m('Beta khana kha liya?', false, '9:41 AM'),
      ],
    ),
    Chat(
      id: 'ahmed-raza',
      name: 'Ahmed Raza',
      phone: '+92 333 5550102',
      about: 'Busy',
      colorValue: 0xFF1565C0,
      lastMessage: 'Kal match dekhne chalein?',
      lastTime: '9:12 AM',
      unreadCount: 3,
      isOnline: true,
      isPinned: true,
      isFavourite: true,
      messages: <Message>[
        _m('Bhai assignment submit kar di?', false, '8:50 AM'),
        _m('Haan, kal raat hi kar di thi', true, '8:55 AM'),
        _m('Meri wali abhi tak pending hai 😅', false, '8:57 AM'),
        _m('Jaldi kar lo, sir strict hain', true, '9:02 AM'),
        _m('Kar raha hun. Wese kal match dekhne chalein?', false, '9:10 AM'),
        _m('Kal match dekhne chalein?', false, '9:12 AM'),
      ],
    ),
    Chat(
      id: 'fatima-noor',
      name: 'Fatima Noor',
      phone: '+92 345 5550103',
      about: 'Available',
      colorValue: 0xFF6A1B9A,
      lastMessage: 'Notes bhej diye hain, check kar lo',
      lastTime: '8:47 AM',
      unreadCount: 1,
      isTyping: true,
      messages: <Message>[
        _m('Fatima, kal wali class ke notes hain tumhare paas?', true,
            '8:30 AM'),
        _m('Haan hain, abhi bhejti hun', false, '8:35 AM'),
        Message(
          text: 'Lecture notes - Week 6',
          isMe: false,
          time: '8:44 AM',
          type: MessageType.document,
          meta: 'PDF · 2.4 MB',
        ),
        _m('Notes bhej diye hain, check kar lo', false, '8:47 AM'),
      ],
    ),
    Chat(
      id: 'family-group',
      name: 'Family Group',
      phone: '',
      about: 'Family announcements',
      colorValue: 0xFF2E7D32,
      lastMessage: 'Abu: Sunday ko sab ghar par hon',
      lastTime: '8:15 AM',
      unreadCount: 5,
      isGroup: true,
      isFavourite: true,
      members: <String>['Ammi', 'Abu', 'Fatima', 'Ali', 'You'],
      messages: <Message>[
        _m('Assalam o alaikum sab ko', false, '7:58 AM'),
        _m('Wa alaikum assalam', true, '8:01 AM'),
        _m('Sunday ko dawat hai ghar par, sab aa jana', false, '8:10 AM'),
        _m('Abu: Sunday ko sab ghar par hon', false, '8:15 AM'),
      ],
    ),
    Chat(
      id: 'bilal-hussain',
      name: 'Bilal Hussain',
      phone: '+92 300 5550104',
      about: 'At work',
      colorValue: 0xFFEF6C00,
      lastMessage: 'Theek hai bhai, milte hain shaam ko',
      lastTime: 'Yesterday',
      lastMessageStatus: MessageStatus.read,
      messages: <Message>[
        _m('Bilal, laptop ka charger mil gaya?', true, '6:20 PM'),
        _m('Haan bhai, shop se le liya hai', false, '6:34 PM'),
        _m('Shaam ko chai pe milte hain phir', true, '6:40 PM'),
        _m('Theek hai bhai, milte hain shaam ko', false, '6:41 PM'),
      ],
    ),
    Chat(
      id: 'ayesha-khan',
      name: 'Ayesha Khan',
      phone: '+92 312 5550105',
      about: 'Designing my life',
      colorValue: 0xFF00838F,
      lastMessage: 'Design ready hai, dekh lo',
      lastTime: 'Yesterday',
      unreadCount: 1,
      messages: <Message>[
        _m('Ayesha, banner ka design kahan tak pohancha?', true, '4:10 PM'),
        Message(
          text: 'Banner design v2',
          isMe: false,
          time: '4:45 PM',
          type: MessageType.image,
          meta: 'Photo',
        ),
        _m('Design ready hai, dekh lo', false, '4:46 PM'),
      ],
    ),
    Chat(
      id: 'usman-tariq',
      name: 'Usman Tariq',
      phone: '+92 334 5550106',
      about: 'Gym | Code | Repeat',
      colorValue: 0xFF4527A0,
      lastMessage: 'Gym aa raha hai aaj?',
      lastTime: 'Yesterday',
      messages: <Message>[
        _m('Kal leg day tha, ab chala nahi ja raha 😂', true, '7:02 PM'),
        _m('Haha same bro', false, '7:15 PM'),
        _m('Gym aa raha hai aaj?', false, '7:16 PM'),
      ],
    ),
    Chat(
      id: 'cricket-buddies',
      name: 'Cricket Buddies',
      phone: '',
      about: 'Sunday cricket plans',
      colorValue: 0xFF00695C,
      lastMessage: 'Hassan: Ground book ho gaya hai',
      lastTime: 'Yesterday',
      unreadCount: 12,
      isGroup: true,
      isMuted: true,
      members: <String>['Hassan', 'Usman', 'Bilal', 'Shahzaib', 'You'],
      messages: <Message>[
        _m('Sunday match confirm hai?', false, '5:30 PM'),
        _m('Haan, 7 baje subah', true, '5:44 PM'),
        _m('Hassan: Ground book ho gaya hai', false, '6:02 PM'),
      ],
    ),
    Chat(
      id: 'maryam-siddiqui',
      name: 'Maryam Siddiqui',
      phone: '+92 301 5550107',
      about: 'Alhamdulillah',
      colorValue: 0xFFC62828,
      lastMessage: 'JazakAllah khair!',
      lastTime: 'Monday',
      lastMessageStatus: MessageStatus.delivered,
      messages: <Message>[
        _m('Maryam, presentation ki slides bhej dun?', true, '11:20 AM',
            MessageStatus.delivered),
        _m('JazakAllah khair!', false, '11:35 AM'),
      ],
    ),
    Chat(
      id: 'hassan-ali',
      name: 'Hassan Ali',
      phone: '+92 322 5550108',
      about: 'Available',
      colorValue: 0xFF283593,
      lastMessage: 'Voice message',
      lastTime: 'Monday',
      messages: <Message>[
        _m('Hassan, report ka kya bana?', true, '10:05 AM'),
        Message(
          text: '',
          isMe: false,
          time: '10:12 AM',
          type: MessageType.voice,
          meta: '0:42',
        ),
      ],
    ),
    Chat(
      id: 'zainab-tariq',
      name: 'Zainab Tariq',
      phone: '+92 346 5550109',
      about: 'Book lover',
      colorValue: 0xFF795548,
      lastMessage: 'Book khatam kar li, boht achi thi',
      lastTime: 'Sunday',
      messages: <Message>[
        _m('Wo novel parha jo maine diya tha?', true, '9:00 PM'),
        _m('Book khatam kar li, boht achi thi', false, '9:22 PM'),
      ],
    ),
    Chat(
      id: 'office-team',
      name: 'Office Team',
      phone: '',
      about: 'Work updates',
      colorValue: 0xFF37474F,
      lastMessage: 'Meeting kal 10 baje hai',
      lastTime: 'Sunday',
      isGroup: true,
      isMuted: true,
      members: <String>['Sir Imran', 'Ayesha', 'Bilal', 'You'],
      messages: <Message>[
        _m('Kal ki meeting ka time confirm kar dein', true, '3:15 PM'),
        _m('Meeting kal 10 baje hai', false, '3:30 PM'),
      ],
    ),
    Chat(
      id: 'ali-hamza',
      name: 'Ali Hamza',
      phone: '+92 335 5550110',
      about: 'Hey there!',
      colorValue: 0xFF558B2F,
      lastMessage: 'Location bhej raha hun',
      lastTime: 'Saturday',
      messages: <Message>[
        _m('Ali, kahan ho? Main pohanch gaya hun', true, '8:40 PM'),
        Message(
          text: 'Main Bazaar, Rahim Yar Khan',
          isMe: false,
          time: '8:44 PM',
          type: MessageType.location,
          meta: 'Live location · 15 min',
        ),
        _m('Location bhej raha hun', false, '8:45 PM'),
      ],
    ),
    Chat(
      id: 'iqra-aslam',
      name: 'Iqra Aslam',
      phone: '+92 313 5550111',
      about: 'Smile :)',
      colorValue: 0xFFD81B60,
      lastMessage: 'Eid mubarak advance mein 😄',
      lastTime: '12/12/2026',
      messages: <Message>[
        _m('Eid mubarak advance mein 😄', false, '12:00 PM'),
        _m('Khair mubarak! Tumhe bhi', true, '12:20 PM'),
      ],
    ),
    Chat(
      id: 'shahzaib-ahmad',
      name: 'Shahzaib Ahmad',
      phone: '+92 324 5550112',
      about: 'Busy',
      colorValue: 0xFF006064,
      lastMessage: 'Paise bhej diye hain',
      lastTime: '11/12/2026',
      isArchived: true,
      messages: <Message>[
        _m('Paise bhej diye hain', false, '2:10 PM'),
        _m('Mil gaye, shukriya bhai', true, '2:25 PM'),
      ],
    ),
    Chat(
      id: 'hamza-sheikh',
      name: 'Hamza Sheikh',
      phone: '+92 336 5550113',
      about: 'Available',
      colorValue: 0xFF4E342E,
      lastMessage: 'Purani chat, archive mein hai',
      lastTime: '10/12/2026',
      isArchived: true,
      messages: <Message>[
        _m('Purani chat, archive mein hai', false, '1:00 PM'),
      ],
    ),
  ];

  static final List<StatusUpdate> statuses = <StatusUpdate>[
    StatusUpdate(
      name: 'Ahmed Raza',
      colorValue: 0xFF1565C0,
      timeAgo: '12 minutes ago',
      captions: <String>[
        'Match day! 🏏',
        'Stadium ka mahol hi alag hai',
        'Pakistan zindabad 🇵🇰',
      ],
    ),
    StatusUpdate(
      name: 'Fatima Noor',
      colorValue: 0xFF6A1B9A,
      timeAgo: '38 minutes ago',
      captions: <String>['Chai aur kitaab ☕📚', 'Sukoon'],
    ),
    StatusUpdate(
      name: 'Ayesha Khan',
      colorValue: 0xFF00838F,
      timeAgo: '1 hour ago',
      captions: <String>['New design drop 🎨'],
    ),
    StatusUpdate(
      name: 'Bilal Hussain',
      colorValue: 0xFFEF6C00,
      timeAgo: '2 hours ago',
      viewed: true,
      captions: <String>['Road trip shuru 🚗', 'Paharon ki taraf'],
    ),
    StatusUpdate(
      name: 'Maryam Siddiqui',
      colorValue: 0xFFC62828,
      timeAgo: '3 hours ago',
      viewed: true,
      captions: <String>['Alhamdulillah for everything 🤲'],
    ),
    StatusUpdate(
      name: 'Usman Tariq',
      colorValue: 0xFF4527A0,
      timeAgo: '5 hours ago',
      viewed: true,
      captions: <String>['No pain, no gain 💪'],
    ),
  ];

  static final List<ChannelSuggestion> channels = <ChannelSuggestion>[
    ChannelSuggestion(
      name: 'Cricket Pakistan',
      followers: '2.4M followers',
      colorValue: 0xFF2E7D32,
    ),
    ChannelSuggestion(
      name: 'Tech Urdu',
      followers: '850K followers',
      colorValue: 0xFF1565C0,
    ),
    ChannelSuggestion(
      name: 'Daily Quotes',
      followers: '1.1M followers',
      colorValue: 0xFF6A1B9A,
    ),
  ];

  static final List<CallEntry> calls = <CallEntry>[
    const CallEntry(
      name: 'Ammi',
      colorValue: 0xFFAD1457,
      time: 'Today, 9:05 AM',
      direction: CallDirection.incoming,
      kind: CallKind.voice,
      duration: '6 min 12 sec',
    ),
    const CallEntry(
      name: 'Ahmed Raza',
      colorValue: 0xFF1565C0,
      time: 'Today, 8:40 AM',
      direction: CallDirection.missed,
      kind: CallKind.video,
      count: 2,
    ),
    const CallEntry(
      name: 'Bilal Hussain',
      colorValue: 0xFFEF6C00,
      time: 'Yesterday, 9:18 PM',
      direction: CallDirection.outgoing,
      kind: CallKind.voice,
      duration: '12 min 40 sec',
    ),
    const CallEntry(
      name: 'Fatima Noor',
      colorValue: 0xFF6A1B9A,
      time: 'Yesterday, 4:02 PM',
      direction: CallDirection.incoming,
      kind: CallKind.video,
      duration: '3 min 05 sec',
    ),
    const CallEntry(
      name: 'Usman Tariq',
      colorValue: 0xFF4527A0,
      time: 'Monday, 7:45 PM',
      direction: CallDirection.missed,
      kind: CallKind.voice,
    ),
    const CallEntry(
      name: 'Ayesha Khan',
      colorValue: 0xFF00838F,
      time: 'Monday, 1:30 PM',
      direction: CallDirection.outgoing,
      kind: CallKind.video,
      duration: '8 min 51 sec',
    ),
    const CallEntry(
      name: 'Hassan Ali',
      colorValue: 0xFF283593,
      time: 'Sunday, 11:12 AM',
      direction: CallDirection.incoming,
      kind: CallKind.voice,
      duration: '1 min 23 sec',
    ),
    const CallEntry(
      name: 'Ali Hamza',
      colorValue: 0xFF558B2F,
      time: 'Saturday, 8:50 PM',
      direction: CallDirection.outgoing,
      kind: CallKind.voice,
      duration: '4 min 37 sec',
    ),
  ];

  static final List<Community> communities = <Community>[
    Community(
      name: 'BSCS Students',
      description: 'Class announcements, notes aur study groups',
      members: '248 members',
      colorValue: 0xFF1565C0,
      announcement: 'Kal ki class 9 baje hogi, sab time par aayein',
      announcementTime: '8:00 AM',
    ),
    Community(
      name: 'Rahim Yar Khan Youth',
      description: 'City events, sports aur community news',
      members: '1,204 members',
      colorValue: 0xFF2E7D32,
      announcement: 'Sunday cricket tournament ki registration shuru',
      announcementTime: 'Yesterday',
    ),
    Community(
      name: 'Flutter Developers PK',
      description: 'Flutter tips, jobs aur open source',
      members: '5,672 members',
      colorValue: 0xFF00838F,
      announcement: 'New Flutter release par live session kal shaam',
      announcementTime: 'Monday',
    ),
  ];

  /// Canned replies used to simulate the other person answering.
  static const List<String> autoReplies = <String>[
    'Acha theek hai 👍',
    'Haha sahi kaha 😂',
    'Kal baat karte hain phir, theek hai?',
    'Main abhi busy hun, thori der mein reply karta hun',
    'Wah, ye to boht achi baat hai!',
    'Samajh gaya, fikar na karo',
  ];

  static const List<String> emojis = <String>[
    '😀', '😂', '😍', '😎', '😢', '😡', '👍', '👎',
    '🙏', '👏', '🔥', '❤️', '🎉', '😴', '🤔', '😅',
    '🥳', '😇', '🤲', '💯', '👀', '🙌', '😋', '🤝',
    '🌹', '☕', '🏏', '🇵🇰', '✨', '💪', '📚', '🚗',
  ];

  static int get totalUnread => chats
      .where((Chat c) => !c.isArchived)
      .fold<int>(0, (int sum, Chat c) => sum + c.unreadCount);

  static int get missedCalls => calls
      .where((CallEntry c) => c.direction == CallDirection.missed)
      .length;

  static int get archivedCount =>
      chats.where((Chat c) => c.isArchived).length;

  static String nowTime() {
    final DateTime now = DateTime.now();
    int hour = now.hour % 12;
    if (hour == 0) hour = 12;
    final String minute = now.minute.toString().padLeft(2, '0');
    final String suffix = now.hour >= 12 ? 'PM' : 'AM';
    return '$hour:$minute $suffix';
  }
}
