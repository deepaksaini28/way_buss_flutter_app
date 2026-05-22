import 'package:flutter/material.dart';

class AdminHomeScreen extends StatelessWidget {
  const AdminHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Admin Panel', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 20),
            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                children: [
                  _ActionCard(
                    title: 'Manage Students',
                    icon: Icons.school,
                    onTap: () => Navigator.pushNamed(context, '/admin/students'),
                  ),
                  _ActionCard(
                    title: 'Manage Drivers',
                    icon: Icons.drive_eta,
                    onTap: () => Navigator.pushNamed(context, '/admin/drivers'),
                  ),
                  _ActionCard(
                    title: 'Manage Buses',
                    icon: Icons.directions_bus,
                    onTap: () => Navigator.pushNamed(context, '/admin/buses'),
                  ),
                  _ActionCard(
                    title: 'Manage Routes',
                    icon: Icons.route,
                    onTap: () => Navigator.pushNamed(context, '/admin/routes'),
                  ),
                  _ActionCard(
                    title: 'Bus Passes',
                    icon: Icons.confirmation_number,
                    onTap: () => Navigator.pushNamed(context, '/admin/bus-passes'),
                  ),
                  _ActionCard(
                    title: 'View Reports',
                    icon: Icons.bar_chart,
                    onTap: () => Navigator.pushNamed(context, '/admin/reports'),
                  ),
                  _ActionCard(
                    title: 'Send Notifications',
                    icon: Icons.notifications_active,
                    onTap: () => Navigator.pushNamed(context, '/admin/notifications'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ActionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionCard({
    required this.title,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 32),
              const Spacer(),
              Text(title, style: Theme.of(context).textTheme.titleMedium),
            ],
          ),
        ),
      ),
    );
  }
}
