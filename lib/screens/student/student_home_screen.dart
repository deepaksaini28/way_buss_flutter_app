import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/trip_provider.dart';
import '../../providers/bus_pass_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/user_management_provider.dart';

class StudentHomeScreen extends StatelessWidget {
  const StudentHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tripProvider = context.watch<TripProvider>();
    final busPassProvider = context.watch<BusPassProvider>();
    final authProvider = context.watch<AuthProvider>();
    final userMgmt = context.watch<UserManagementProvider>();
    
    final busPass = busPassProvider.currentStudentBusPass;
    final studentId = authProvider.user?.id ?? '';
    final assignedDriver = userMgmt.getAssignedDriverUser(studentId);
    final assignedRoute = userMgmt.getAssignedRoute(assignedDriver?.id ?? '');

    final Widget recentTripsSection = tripProvider.isLoading
        ? const Center(child: CircularProgressIndicator())
        : tripProvider.tripHistory.isEmpty
            ? const Center(child: Text('No trips available yet.'))
            : ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: tripProvider.tripHistory.length,
                itemBuilder: (context, index) {
                  final trip = tripProvider.tripHistory[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: const Icon(Icons.directions_bus),
                      title: Text(trip.routeName),
                      subtitle: Text('Status: ${trip.status}'),
                      trailing: Text(
                        trip.startedAt.toLocal().toString().split(' ')[0],
                        style: const TextStyle(fontSize: 12),
                      ),
                    ),
                  );
                },
              );

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Student Dashboard', style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 16),

              // Assigned Driver Card
              if (assignedDriver != null) ...[
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.purple[100]!, Colors.purple[50]!],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              radius: 30,
                              backgroundColor: Colors.purple[200],
                              child: Icon(Icons.person_pin, color: Colors.purple[700], size: 28),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Your Driver',
                                    style: TextStyle(fontSize: 12, color: Colors.grey),
                                  ),
                                  Text(
                                    assignedDriver.name,
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.purple[800],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: Colors.green[100],
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                'Connected',
                                style: TextStyle(
                                  color: Colors.green[700],
                                  fontWeight: FontWeight.bold,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Icon(Icons.directions_bus, color: Colors.purple[700]),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Route',
                                    style: TextStyle(fontSize: 11, color: Colors.grey),
                                  ),
                                  Text(
                                    assignedRoute ?? 'Not Assigned',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.purple[800],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ] else ...[
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [Colors.orange[100]!, Colors.orange[50]!],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(Icons.warning, color: Colors.orange[700], size: 28),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'No Driver Assigned',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Text(
                                'Contact admin to assign you to a route',
                                style: TextStyle(fontSize: 12, color: Colors.orange[700]),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],

              // Bus Pass Status Card
            if (busPass != null) ...[
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: busPass.isActive
                          ? [Colors.green[100]!, Colors.green[50]!]
                          : busPass.status == 'Suspended'
                              ? [Colors.orange[100]!, Colors.orange[50]!]
                              : [Colors.red[100]!, Colors.red[50]!],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Icon(
                              Icons.confirmation_number,
                              color: busPass.isActive
                                  ? Colors.green[800]
                                  : busPass.status == 'Suspended'
                                      ? Colors.orange[800]
                                      : Colors.red[800],
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'Bus Pass Status',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: busPass.isActive
                                    ? Colors.green[800]
                                    : busPass.status == 'Suspended'
                                        ? Colors.orange[800]
                                        : Colors.red[800],
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: busPass.isActive
                                    ? Colors.green[200]
                                    : busPass.status == 'Suspended'
                                        ? Colors.orange[200]
                                        : Colors.red[200],
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                busPass.status,
                                style: TextStyle(
                                  color: busPass.isActive
                                      ? Colors.green[900]
                                      : busPass.status == 'Suspended'
                                          ? Colors.orange[900]
                                          : Colors.red[900],
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: [
                            Expanded(
                              child: _BusInfoItem(
                                icon: Icons.route,
                                label: 'Route',
                                value: busPass.route,
                                color: busPass.isActive
                                    ? Colors.green[800]
                                    : busPass.status == 'Suspended'
                                        ? Colors.orange[800]
                                        : Colors.red[800],
                              ),
                            ),
                            Expanded(
                              child: _BusInfoItem(
                                icon: Icons.confirmation_number,
                                label: 'Trips Left',
                                value: busPass.tripsRemaining.toString(),
                                color: busPass.isActive
                                    ? Colors.green[800]
                                    : busPass.status == 'Suspended'
                                        ? Colors.orange[800]
                                        : Colors.red[800],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        _BusInfoItem(
                          icon: Icons.calendar_today,
                          label: 'Valid Until',
                          value: '${busPass.expiryDate.day}/${busPass.expiryDate.month}/${busPass.expiryDate.year}',
                          color: busPass.isActive
                              ? Colors.green[800]
                              : busPass.status == 'Suspended'
                                  ? Colors.orange[800]
                                  : Colors.red[800],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ] else ...[
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Container(
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Colors.red, Colors.redAccent],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Padding(
                    padding: EdgeInsets.all(16),
                    child: Row(
                      children: [
                        Icon(Icons.warning, color: Colors.white),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            'No active bus pass found. Please contact administration to get your bus pass.',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
            ],
            Card(
              elevation: 3,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Attendance', style: TextStyle(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.check_circle_outline),
                            label: const Text('Coming'),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton.icon(
                            onPressed: () {},
                            icon: const Icon(Icons.cancel_outlined),
                            label: const Text('Not Coming'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Recent trips', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 12),
            recentTripsSection,
          ],
        ),
      ),
    ),
  );
  }
}

class _BusInfoItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? color;

  const _BusInfoItem({
    required this.icon,
    required this.label,
    required this.value,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: color ?? Colors.grey[600]),
        const SizedBox(width: 4),
        Text(
          '$label: ',
          style: TextStyle(
            fontSize: 12,
            color: color ?? Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 12,
            color: color ?? Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
