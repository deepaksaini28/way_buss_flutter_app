class Trip {
  final String id;
  final String busId;
  final String routeName;
  final DateTime startedAt;
  final DateTime? endedAt;
  final String status;

  Trip({
    required this.id,
    required this.busId,
    required this.routeName,
    required this.startedAt,
    this.endedAt,
    required this.status,
  });

  factory Trip.fromJson(Map<String, dynamic> json) {
    return Trip(
      id: json['id'] as String? ?? '',
      busId: json['busId'] as String? ?? '',
      routeName: json['routeName'] as String? ?? '',
      startedAt: DateTime.tryParse(json['startedAt'] as String? ?? '') ?? DateTime.now(),
      endedAt: json['endedAt'] != null ? DateTime.tryParse(json['endedAt'] as String) : null,
      status: json['status'] as String? ?? 'pending',
    );
  }
}
