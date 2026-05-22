class BusRoute {
  final String id;
  final String name;
  final String startPoint;
  final String endPoint;

  BusRoute({
    required this.id,
    required this.name,
    required this.startPoint,
    required this.endPoint,
  });

  factory BusRoute.fromJson(Map<String, dynamic> json) {
    return BusRoute(
      id: json['id'] as String? ?? '',
      name: json['name'] as String? ?? '',
      startPoint: json['startPoint'] as String? ?? '',
      endPoint: json['endPoint'] as String? ?? '',
    );
  }
}
