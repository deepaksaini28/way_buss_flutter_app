class BusPass {
  final String id;
  final String studentId;
  final String studentName;
  final String route;
  final DateTime issueDate;
  final DateTime expiryDate;
  final String status; // 'Active', 'Expired', 'Suspended'
  final double fare;
  final int tripsRemaining;

  BusPass({
    required this.id,
    required this.studentId,
    required this.studentName,
    required this.route,
    required this.issueDate,
    required this.expiryDate,
    required this.status,
    required this.fare,
    required this.tripsRemaining,
  });

  factory BusPass.fromJson(Map<String, dynamic> json) {
    return BusPass(
      id: json['id'] as String? ?? '',
      studentId: json['studentId'] as String? ?? '',
      studentName: json['studentName'] as String? ?? '',
      route: json['route'] as String? ?? '',
      issueDate: DateTime.parse(json['issueDate'] as String? ?? DateTime.now().toString()),
      expiryDate: DateTime.parse(json['expiryDate'] as String? ?? DateTime.now().toString()),
      status: json['status'] as String? ?? 'Active',
      fare: (json['fare'] as num?)?.toDouble() ?? 0.0,
      tripsRemaining: json['tripsRemaining'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'studentId': studentId,
      'studentName': studentName,
      'route': route,
      'issueDate': issueDate.toIso8601String(),
      'expiryDate': expiryDate.toIso8601String(),
      'status': status,
      'fare': fare,
      'tripsRemaining': tripsRemaining,
    };
  }

  bool get isExpired => DateTime.now().isAfter(expiryDate);
  bool get isActive => status == 'Active' && !isExpired;
}