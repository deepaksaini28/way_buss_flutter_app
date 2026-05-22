class AppNotification {
  final String id;
  final String title;
  final String message;
  final DateTime receivedAt;
  final bool read;

  AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.receivedAt,
    this.read = false,
  });

  factory AppNotification.fromJson(Map<String, dynamic> json) {
    return AppNotification(
      id: json['id'] as String? ?? '',
      title: json['title'] as String? ?? '',
      message: json['message'] as String? ?? '',
      receivedAt: DateTime.tryParse(json['receivedAt'] as String? ?? '') ?? DateTime.now(),
      read: json['read'] as bool? ?? false,
    );
  }
}
