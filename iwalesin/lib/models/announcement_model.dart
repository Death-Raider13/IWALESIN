class AnnouncementModel {
  final String id;
  final String title;
  final String content;
  final DateTime date;
  final bool isImportant;

  AnnouncementModel({
    required this.id,
    required this.title,
    required this.content,
    required this.date,
    required this.isImportant,
  });
}
