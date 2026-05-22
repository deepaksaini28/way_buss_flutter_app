import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';

class AdminProfileScreen extends StatelessWidget {
  const AdminProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = context.watch<AuthProvider>();
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Admin Profile', style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 18),
            Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.admin_panel_settings)),
                title: Text(auth.user?.name ?? 'Admin'),
                subtitle: Text(auth.user?.email ?? 'admin@waybuss.com'),
              ),
            ),
            const SizedBox(height: 12),
            const ListTile(
              leading: Icon(Icons.support_agent),
              title: Text('Support'),
              subtitle: Text('Send push / SMS / WhatsApp updates'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                auth.logout();
                Navigator.pushReplacementNamed(context, '/login');
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
            ),
          ],
        ),
      ),
    );
  }
}
