class AppNotificationModel {
  final String id;
  final String title;
  final String body;
  final DateTime time;
  final String section;
  final String type;
  final bool isNew;

  AppNotificationModel({
    required this.id,
    required this.title,
    required this.body,
    required this.time,
    required this.section,
    required this.type,
    this.isNew = false,
  });
}
