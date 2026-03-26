class MessageModel {
  final String id;
  final String senderName;
  final String senderAvatar;
  final String subject;
  final String preview;
  final String time;
  final bool isOnline;
  final int unreadCount;

  MessageModel({
    required this.id,
    required this.senderName,
    required this.senderAvatar,
    required this.subject,
    required this.preview,
    required this.time,
    this.isOnline = false,
    this.unreadCount = 0,
  });
}
