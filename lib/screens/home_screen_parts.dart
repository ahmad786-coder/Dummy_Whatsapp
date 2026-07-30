import 'package:whatsapp/models/chatlistmodel.dart';

List<ChatTile> filterChats(int filterIndex) {
  switch (filterIndex) {
    case 0:
      return chatList;
    case 1:
      return chatList.where((chat) => chat.unreadCount > 0).toList();
    case 2:
      return chatList.where((chat) => chat.title.startsWith('A')).toList();
    case 3:
      return chatList.where((chat) => chat.isGroup).toList();
    case 4:
      return chatList.where((chat) => chat.unreadCount > 3).toList();
    default:
      return chatList;
  }
}
