class Chat {
  final String id;
  final String name;
  final String lastMessage;
  final String avatar;
  final String time;
  final bool isUnread;

  Chat({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.avatar,
    required this.time,
    required this.isUnread,
  });
}
