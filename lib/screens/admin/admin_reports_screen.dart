import 'package:flutter/material.dart';

class AdminReportsScreen extends StatefulWidget {
  const AdminReportsScreen({super.key});

  @override
  State<AdminReportsScreen> createState() => _AdminReportsScreenState();
}

class _AdminReportsScreenState extends State<AdminReportsScreen> {
  // Editable report data
  final Map<String, dynamic> _attendanceData = {
    'todayAttendance': 85,
    'totalStudents': 402,
    'lateStudents': 12,
    'absentStudents': 48,
  };

  final Map<String, dynamic> _tripsData = {
    'totalTrips': 24,
    'onTimePerformance': 89,
    'averageDelay': 3.2,
  };

  final Map<String, dynamic> _performanceData = {
    'fleetUtilization': 94,
    'driverRating': 4.7,
    'maintenanceIssues': 2,
  };

  final List<Map<String, dynamic>> _routeAttendanceData = [
    {'route': 'Route A', 'attendance': 92, 'total': 150},
    {'route': 'Route B', 'attendance': 78, 'total': 120},
    {'route': 'Route C', 'attendance': 85, 'total': 132},
  ];

  final List<Map<String, dynamic>> _recentTripsData = [
    {'busNumber': 'Bus 101', 'route': 'Route A', 'startTime': '08:00', 'endTime': '08:25', 'status': 'On Time', 'passengers': 45},
    {'busNumber': 'Bus 203', 'route': 'Route B', 'startTime': '08:15', 'endTime': '08:38', 'status': 'Delayed', 'passengers': 38},
    {'busNumber': 'Bus 305', 'route': 'Route C', 'startTime': '08:30', 'endTime': '08:45', 'status': 'On Time', 'passengers': 42},
  ];

  final List<Map<String, dynamic>> _driverPerformanceData = [
    {'name': 'Mike Wilson', 'rating': 4.8, 'trips': 12, 'onTime': 11},
    {'name': 'Sarah Davis', 'rating': 4.9, 'trips': 10, 'onTime': 10},
    {'name': 'Tom Brown', 'rating': 4.5, 'trips': 8, 'onTime': 7},
  ];

  void _showEditDialog(String title, Map<String, dynamic> data, Function(Map<String, dynamic>) onSave) {
    final controllers = <String, TextEditingController>{};
    for (final entry in data.entries) {
      controllers[entry.key] = TextEditingController(text: entry.value.toString());
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.edit, color: Colors.indigo),
            const SizedBox(width: 10),
            Text('Edit $title', style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: data.keys.map((key) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: TextField(
                  controller: controllers[key],
                  keyboardType: data[key] is int || data[key] is double ? TextInputType.number : TextInputType.text,
                  decoration: InputDecoration(
                    labelText: key.replaceAllMapped(RegExp(r'([A-Z])'), (match) => ' ${match.group(1)}').trim(),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    filled: true,
                    fillColor: Colors.grey[50],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton.icon(
            onPressed: () {
              final updatedData = <String, dynamic>{};
              for (final entry in controllers.entries) {
                final value = entry.value.text;
                if (data[entry.key] is int) {
                  updatedData[entry.key] = int.tryParse(value) ?? data[entry.key];
                } else if (data[entry.key] is double) {
                  updatedData[entry.key] = double.tryParse(value) ?? data[entry.key];
                } else {
                  updatedData[entry.key] = value;
                }
              }
              onSave(updatedData);
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('$title updated successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            icon: const Icon(Icons.save),
            label: const Text('Save'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Reports & Analytics'),
          actions: [
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: () => _showEditDialog('Overall Statistics', {
                'Today Attendance': _attendanceData['todayAttendance'],
                'Total Students': _attendanceData['totalStudents'],
                'Late Students': _attendanceData['lateStudents'],
                'Absent Students': _attendanceData['absentStudents'],
                'Total Trips': _tripsData['totalTrips'],
                'On-time Performance': _tripsData['onTimePerformance'],
                'Average Delay': _tripsData['averageDelay'],
                'Fleet Utilization': _performanceData['fleetUtilization'],
                'Driver Rating': _performanceData['driverRating'],
                'Maintenance Issues': _performanceData['maintenanceIssues'],
              }, (updatedData) {
                setState(() {
                  _attendanceData['todayAttendance'] = updatedData['Today Attendance'];
                  _attendanceData['totalStudents'] = updatedData['Total Students'];
                  _attendanceData['lateStudents'] = updatedData['Late Students'];
                  _attendanceData['absentStudents'] = updatedData['Absent Students'];
                  _tripsData['totalTrips'] = updatedData['Total Trips'];
                  _tripsData['onTimePerformance'] = updatedData['On-time Performance'];
                  _tripsData['averageDelay'] = updatedData['Average Delay'];
                  _performanceData['fleetUtilization'] = updatedData['Fleet Utilization'];
                  _performanceData['driverRating'] = updatedData['Driver Rating'];
                  _performanceData['maintenanceIssues'] = updatedData['Maintenance Issues'];
                });
              }),
            ),
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Attendance'),
              Tab(text: 'Trips'),
              Tab(text: 'Performance'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _AttendanceReportTab(attendanceData: _attendanceData, routeData: _routeAttendanceData),
            _TripsReportTab(tripsData: _tripsData, recentTripsData: _recentTripsData),
            _PerformanceReportTab(performanceData: _performanceData, driverData: _driverPerformanceData),
          ],
        ),
      ),
    );
  }
}

class _AttendanceReportTab extends StatelessWidget {
  final Map<String, dynamic> attendanceData;
  final List<Map<String, dynamic>> routeData;

  const _AttendanceReportTab({required this.attendanceData, required this.routeData});

  @override
  Widget build(BuildContext context) {
    final presentStudents = (attendanceData['totalStudents'] * attendanceData['todayAttendance'] / 100).round();
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _ReportCard(
          title: 'Today\'s Attendance',
          value: '${attendanceData['todayAttendance']}%',
          subtitle: '$presentStudents out of ${attendanceData['totalStudents']} students',
          color: Colors.green,
          icon: Icons.check_circle,
        ),
        const SizedBox(height: 16),
        _ReportCard(
          title: 'Late Students',
          value: '${attendanceData['lateStudents']}',
          subtitle: 'Students arrived after scheduled time',
          color: Colors.orange,
          icon: Icons.schedule,
        ),
        const SizedBox(height: 16),
        _ReportCard(
          title: 'Absent Students',
          value: '${attendanceData['absentStudents']}',
          subtitle: 'Students not marked present',
          color: Colors.red,
          icon: Icons.cancel,
        ),
        const SizedBox(height: 24),
        const Text('Route-wise Attendance', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        ...routeData.map((route) => _RouteAttendanceCard(
          route: route['route'],
          attendance: route['attendance'],
          total: route['total'],
        )),
      ],
    );
  }
}

class _TripsReportTab extends StatelessWidget {
  final Map<String, dynamic> tripsData;
  final List<Map<String, dynamic>> recentTripsData;

  const _TripsReportTab({required this.tripsData, required this.recentTripsData});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _ReportCard(
          title: 'Total Trips Today',
          value: '${tripsData['totalTrips']}',
          subtitle: 'Completed bus trips',
          color: Colors.blue,
          icon: Icons.directions_bus,
        ),
        const SizedBox(height: 16),
        _ReportCard(
          title: 'On-time Performance',
          value: '${tripsData['onTimePerformance']}%',
          subtitle: 'Trips completed on schedule',
          color: Colors.green,
          icon: Icons.timer,
        ),
        const SizedBox(height: 16),
        _ReportCard(
          title: 'Average Delay',
          value: '${tripsData['averageDelay']} min',
          subtitle: 'Across all routes',
          color: Colors.orange,
          icon: Icons.access_time,
        ),
        const SizedBox(height: 24),
        const Text('Recent Trips', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        ...recentTripsData.map((trip) => _TripCard(
          busNumber: trip['busNumber'],
          route: trip['route'],
          startTime: trip['startTime'],
          endTime: trip['endTime'],
          status: trip['status'],
          passengers: trip['passengers'],
        )),
      ],
    );
  }
}

class _PerformanceReportTab extends StatelessWidget {
  final Map<String, dynamic> performanceData;
  final List<Map<String, dynamic>> driverData;

  const _PerformanceReportTab({required this.performanceData, required this.driverData});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _ReportCard(
          title: 'Fleet Utilization',
          value: '${performanceData['fleetUtilization']}%',
          subtitle: 'Buses actively in service',
          color: Colors.blue,
          icon: Icons.directions_bus,
        ),
        const SizedBox(height: 16),
        _ReportCard(
          title: 'Driver Performance',
          value: '${performanceData['driverRating']}',
          subtitle: 'Average rating across all drivers',
          color: Colors.green,
          icon: Icons.star,
        ),
        const SizedBox(height: 16),
        _ReportCard(
          title: 'Maintenance Issues',
          value: '${performanceData['maintenanceIssues']}',
          subtitle: 'Buses requiring attention',
          color: Colors.red,
          icon: Icons.build,
        ),
        const SizedBox(height: 24),
        const Text('Driver Performance', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        ...driverData.map((driver) => _DriverPerformanceCard(
          name: driver['name'],
          rating: driver['rating'],
          trips: driver['trips'],
          onTime: driver['onTime'],
        )),
      ],
    );
  }
}

class _ReportCard extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final Color color;
  final IconData icon;

  const _ReportCard({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.color,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              backgroundColor: color.withValues(alpha: 0.2),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
                  Text(subtitle, style: TextStyle(color: Colors.grey[600])),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _RouteAttendanceCard extends StatelessWidget {
  final String route;
  final int attendance;
  final int total;

  const _RouteAttendanceCard({
    required this.route,
    required this.attendance,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final percentage = (attendance / total * 100).round();
    return Card(
      child: ListTile(
        title: Text(route),
        subtitle: Text('$attendance out of $total students'),
        trailing: Text('$percentage%', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class _TripCard extends StatelessWidget {
  final String busNumber;
  final String route;
  final String startTime;
  final String endTime;
  final String status;
  final int passengers;

  const _TripCard({
    required this.busNumber,
    required this.route,
    required this.startTime,
    required this.endTime,
    required this.status,
    required this.passengers,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.blue,
          child: const Icon(Icons.directions_bus, color: Colors.white),
        ),
        title: Text('$busNumber - $route'),
        subtitle: Text('$startTime - $endTime • $passengers passengers'),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: status == 'On Time' ? Colors.green : Colors.orange,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(status, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ),
      ),
    );
  }
}

class _DriverPerformanceCard extends StatelessWidget {
  final String name;
  final double rating;
  final int trips;
  final int onTime;

  const _DriverPerformanceCard({
    required this.name,
    required this.rating,
    required this.trips,
    required this.onTime,
  });

  @override
  Widget build(BuildContext context) {
    final onTimePercentage = (onTime / trips * 100).round();
    return Card(
      child: ListTile(
        leading: CircleAvatar(
          child: Text(name[0]),
        ),
        title: Text(name),
        subtitle: Text('$trips trips • $onTimePercentage% on time'),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.star, color: Colors.amber),
            Text(rating.toString()),
          ],
        ),
      ),
    );
  }
}