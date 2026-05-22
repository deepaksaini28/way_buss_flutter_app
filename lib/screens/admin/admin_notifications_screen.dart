import 'package:flutter/material.dart';

class AdminNotificationsScreen extends StatefulWidget {
  const AdminNotificationsScreen({super.key});

  @override
  State<AdminNotificationsScreen> createState() => _AdminNotificationsScreenState();
}

class _AdminNotificationsScreenState extends State<AdminNotificationsScreen> {
  final _titleController = TextEditingController();
  final _messageController = TextEditingController();
  String _selectedTarget = 'All Students';
  String _notificationType = 'Push Notification';

  final List<String> _targets = [
    'All Students',
    'All Drivers',
    'Route A Students',
    'Route B Students',
    'Route C Students',
    'Bus 101 Passengers',
    'Bus 203 Passengers',
    'Bus 305 Passengers',
  ];

  final List<String> _types = [
    'Push Notification',
    'SMS',
    'WhatsApp',
    'Email',
  ];

  final List<Map<String, dynamic>> _sentNotifications = [
    {
      'id': '1',
      'title': 'Bus Delay Alert',
      'message': 'Bus 101 is running 10 minutes late due to traffic.',
      'target': 'Route A Students',
      'type': 'Push Notification',
      'sentAt': '2024-01-15 08:30',
      'status': 'Sent',
    },
    {
      'id': '2',
      'title': 'Route Change',
      'message': 'Route B will be diverted due to road construction.',
      'target': 'Route B Students',
      'type': 'SMS',
      'sentAt': '2024-01-15 07:15',
      'status': 'Sent',
    },
  ];

  void _sendNotification() {
    if (_titleController.text.isEmpty || _messageController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill in all fields')),
      );
      return;
    }

    setState(() {
      _sentNotifications.insert(0, {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'title': _titleController.text,
        'message': _messageController.text,
        'target': _selectedTarget,
        'type': _notificationType,
        'sentAt': DateTime.now().toString().substring(0, 16),
        'status': 'Sent',
      });
    });

    _titleController.clear();
    _messageController.clear();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$_notificationType sent to $_selectedTarget')),
    );
  }

  @override
  void dispose() {
    _titleController.dispose();
    _messageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Send Notifications'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Compose Notification', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: _titleController,
                      decoration: const InputDecoration(
                        labelText: 'Notification Title',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: _messageController,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'Message',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: _selectedTarget,
                            decoration: const InputDecoration(
                              labelText: 'Target Audience',
                              border: OutlineInputBorder(),
                            ),
                            items: _targets.map((target) {
                              return DropdownMenuItem(value: target, child: Text(target));
                            }).toList(),
                            onChanged: (value) => setState(() => _selectedTarget = value!),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: DropdownButtonFormField<String>(
                            initialValue: _notificationType,
                            decoration: const InputDecoration(
                              labelText: 'Notification Type',
                              border: OutlineInputBorder(),
                            ),
                            items: _types.map((type) {
                              return DropdownMenuItem(value: type, child: Text(type));
                            }).toList(),
                            onChanged: (value) => setState(() => _notificationType = value!),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _sendNotification,
                      icon: const Icon(Icons.send),
                      label: const Text('Send Notification'),
                      style: ElevatedButton.styleFrom(
                        minimumSize: const Size.fromHeight(50),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Text('Recent Notifications', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _sentNotifications.length,
              itemBuilder: (context, index) {
                final notification = _sentNotifications[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.blue,
                      child: Icon(
                        notification['type'] == 'Push Notification' ? Icons.notifications :
                        notification['type'] == 'SMS' ? Icons.sms :
                        notification['type'] == 'WhatsApp' ? Icons.message :
                        Icons.email,
                        color: Colors.white,
                      ),
                    ),
                    title: Text(notification['title']),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(notification['message']),
                        Text('${notification['target']} • ${notification['sentAt']}',
                            style: TextStyle(color: Colors.grey[600], fontSize: 12)),
                      ],
                    ),
                    trailing: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        notification['status'],
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
