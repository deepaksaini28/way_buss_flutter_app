import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/bus_pass_provider.dart';
import 'student_completion_screen.dart';

class StudentProfileScreen extends StatefulWidget {
  const StudentProfileScreen({super.key});

  @override
  State<StudentProfileScreen> createState() => _StudentProfileScreenState();
}

class _StudentProfileScreenState extends State<StudentProfileScreen> {
  @override
  void initState() {
    super.initState();
    // Load bus pass for the current student
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final auth = context.read<AuthProvider>();
      final busPassProvider = context.read<BusPassProvider>();
      if (auth.user?.id != null) {
        busPassProvider.loadBusPassForStudent(auth.user!.id);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    final busPassProvider = context.watch<BusPassProvider>();
    final user = auth.user;
    final busPass = busPassProvider.currentStudentBusPass;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Profile', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 18),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.indigo,
                      child: Text(
                        ((user?.name ?? '').isNotEmpty ? (user?.name ?? '')[0].toUpperCase() : 'S'),
                        style: const TextStyle(
                          fontSize: 32,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      user?.name ?? 'Student',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            ListTile(
              leading: const Icon(Icons.directions_bus),
              title: const Text('Assigned route'),
              subtitle: Text(user?.role.name.toUpperCase() ?? 'STUDENT'),
            ),
            const SizedBox(height: 12),

            // Bus Pass Information
            if (busPass != null) ...[
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(Icons.confirmation_number, color: Colors.indigo),
                          const SizedBox(width: 8),
                          const Text(
                            'Bus Pass',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const Spacer(),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: busPass.isActive
                                  ? Colors.green[100]
                                  : busPass.status == 'Suspended'
                                      ? Colors.orange[100]
                                      : Colors.red[100],
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              busPass.status,
                              style: TextStyle(
                                color: busPass.isActive
                                    ? Colors.green[800]
                                    : busPass.status == 'Suspended'
                                        ? Colors.orange[800]
                                        : Colors.red[800],
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      _BusPassDetailRow(
                        icon: Icons.route,
                        label: 'Route',
                        value: busPass.route,
                      ),
                      const SizedBox(height: 8),
                      _BusPassDetailRow(
                        icon: Icons.attach_money,
                        label: 'Fare',
                        value: '\$${busPass.fare.toStringAsFixed(2)}',
                      ),
                      const SizedBox(height: 8),
                      _BusPassDetailRow(
                        icon: Icons.confirmation_number,
                        label: 'Trips Remaining',
                        value: busPass.tripsRemaining.toString(),
                      ),
                      const SizedBox(height: 8),
                      _BusPassDetailRow(
                        icon: Icons.calendar_today,
                        label: 'Valid Until',
                        value: '${busPass.expiryDate.day}/${busPass.expiryDate.month}/${busPass.expiryDate.year}',
                      ),
                      const SizedBox(height: 8),
                      _BusPassDetailRow(
                        icon: Icons.access_time,
                        label: 'Days Left',
                        value: busPass.expiryDate.difference(DateTime.now()).inDays.toString(),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ] else ...[
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                child: const Padding(
                  padding: EdgeInsets.all(16),
                  child: Row(
                    children: [
                      Icon(Icons.warning, color: Colors.orange),
                      SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'No active bus pass found. Please contact administration.',
                          style: TextStyle(color: Colors.orange),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],

            // Submit Completion Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const StudentCompletionScreen()),
                  );
                },
                icon: const Icon(Icons.assignment_turned_in),
                label: const Text('Submit Completion'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Logout Button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  final busPassProvider = context.read<BusPassProvider>();
                  busPassProvider.clearCurrentBusPass();
                  auth.logout();
                  Navigator.pushReplacementNamed(context, '/login');
                },
                icon: const Icon(Icons.logout),
                label: const Text('Logout'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class _BusPassDetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _BusPassDetailRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.grey[600]),
        const SizedBox(width: 8),
        Text(
          '$label:',
          style: TextStyle(
            color: Colors.grey[600],
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}