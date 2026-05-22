import 'package:flutter/material.dart';

class AdminRoutesScreen extends StatefulWidget {
  const AdminRoutesScreen({super.key});

  @override
  State<AdminRoutesScreen> createState() => _AdminRoutesScreenState();
}

class _AdminRoutesScreenState extends State<AdminRoutesScreen> {
  final List<Map<String, dynamic>> _routes = [
    {
      'id': '1',
      'name': 'Route A',
      'startPoint': 'Campus North Gate',
      'endPoint': 'Main Gate',
      'stops': ['Stop 1', 'Stop 2', 'Stop 3'],
      'distance': '5.2 km',
      'estimatedTime': '25 min',
      'status': 'Active',
      'createdDate': '2023-01-15',
    },
    {
      'id': '2',
      'name': 'Route B',
      'startPoint': 'Engineering Block',
      'endPoint': 'Dormitories',
      'stops': ['Stop A', 'Stop B', 'Stop C', 'Stop D'],
      'distance': '3.8 km',
      'estimatedTime': '18 min',
      'status': 'Active',
      'createdDate': '2023-02-20',
    },
    {
      'id': '3',
      'name': 'Route C',
      'startPoint': 'Library',
      'endPoint': 'Sports Complex',
      'stops': ['Stop X', 'Stop Y'],
      'distance': '2.1 km',
      'estimatedTime': '12 min',
      'status': 'Inactive',
      'createdDate': '2023-03-10',
    },
  ];

  void _showRouteDialog({Map<String, dynamic>? route}) {
    final isEditing = route != null;
    final nameController = TextEditingController(text: route?['name'] ?? '');
    final startController = TextEditingController(text: route?['startPoint'] ?? '');
    final endController = TextEditingController(text: route?['endPoint'] ?? '');
    final stopsController = TextEditingController(text: route?['stops']?.join(', ') ?? '');
    final distanceController = TextEditingController(text: route?['distance'] ?? '');
    final timeController = TextEditingController(text: route?['estimatedTime'] ?? '');
    String selectedStatus = route?['status'] ?? 'Active';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(isEditing ? Icons.edit : Icons.route, color: Colors.indigo),
            const SizedBox(width: 10),
            Text(isEditing ? 'Edit Route' : 'Add New Route',
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Route Name',
                  prefixIcon: const Icon(Icons.route),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: startController,
                decoration: InputDecoration(
                  labelText: 'Start Point',
                  prefixIcon: const Icon(Icons.location_on),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: endController,
                decoration: InputDecoration(
                  labelText: 'End Point',
                  prefixIcon: const Icon(Icons.flag),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: stopsController,
                decoration: InputDecoration(
                  labelText: 'Stops (comma separated)',
                  prefixIcon: const Icon(Icons.location_searching),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: distanceController,
                      decoration: InputDecoration(
                        labelText: 'Distance',
                        prefixIcon: const Icon(Icons.straighten),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        filled: true,
                        fillColor: Colors.grey[50],
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: timeController,
                      decoration: InputDecoration(
                        labelText: 'Est. Time',
                        prefixIcon: const Icon(Icons.access_time),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                        filled: true,
                        fillColor: Colors.grey[50],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey[300]!),
                  borderRadius: BorderRadius.circular(12),
                  color: Colors.grey[50],
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    value: selectedStatus,
                    isExpanded: true,
                    icon: const Icon(Icons.arrow_drop_down, color: Colors.indigo),
                    items: ['Active', 'Inactive']
                        .map((status) => DropdownMenuItem(
                              value: status,
                              child: Row(
                                children: [
                                  Icon(
                                    status == 'Active' ? Icons.check_circle : Icons.cancel,
                                    color: status == 'Active' ? Colors.green : Colors.red,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(status),
                                ],
                              ),
                            ))
                        .toList(),
                    onChanged: (value) => setState(() => selectedStatus = value!),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton.icon(
            onPressed: () {
              if (nameController.text.isEmpty || startController.text.isEmpty || endController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please fill all required fields')),
                );
                return;
              }

              if (isEditing) {
                setState(() {
                  route['name'] = nameController.text;
                  route['startPoint'] = startController.text;
                  route['endPoint'] = endController.text;
                  route['stops'] = stopsController.text.split(',').map((s) => s.trim()).toList();
                  route['distance'] = distanceController.text;
                  route['estimatedTime'] = timeController.text;
                  route['status'] = selectedStatus;
                });
              } else {
                setState(() {
                  _routes.add({
                    'id': DateTime.now().millisecondsSinceEpoch.toString(),
                    'name': nameController.text,
                    'startPoint': startController.text,
                    'endPoint': endController.text,
                    'stops': stopsController.text.split(',').map((s) => s.trim()).toList(),
                    'distance': distanceController.text,
                    'estimatedTime': timeController.text,
                    'status': selectedStatus,
                    'createdDate': DateTime.now().toString().split(' ')[0],
                  });
                });
              }
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(isEditing ? 'Route updated successfully!' : 'Route added successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            icon: Icon(isEditing ? Icons.save : Icons.add),
            label: Text(isEditing ? 'Update' : 'Add Route'),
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

  void _deleteRoute(String id, String name) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.warning, color: Colors.red),
            const SizedBox(width: 10),
            const Text('Delete Route', style: TextStyle(color: Colors.red)),
          ],
        ),
        content: Text('Are you sure you want to delete "$name"? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _routes.removeWhere((route) => route['id'] == id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('"$name" deleted successfully'),
                  backgroundColor: Colors.red,
                ),
              );
            },
            icon: const Icon(Icons.delete),
            label: const Text('Delete'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manage Routes'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () {},
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.indigo, Colors.white],
            stops: [0.0, 0.3],
          ),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              child: Row(
                children: [
                  const Icon(Icons.route, color: Colors.white, size: 30),
                  const SizedBox(width: 10),
                  Text(
                    '${_routes.length} Routes',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: Container(
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                ),
                child: ListView.builder(
                  padding: const EdgeInsets.all(20),
                  itemCount: _routes.length,
                  itemBuilder: (context, index) {
                    final route = _routes[index];
                    return Card(
                      elevation: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      child: ExpansionTile(
                        leading: CircleAvatar(
                          radius: 20,
                          backgroundColor: route['status'] == 'Active' ? Colors.green[100] : Colors.red[100],
                          child: Icon(
                            route['status'] == 'Active' ? Icons.check_circle : Icons.cancel,
                            color: route['status'] == 'Active' ? Colors.green : Colors.red,
                          ),
                        ),
                        title: Text(
                          route['name'],
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        subtitle: Row(
                          children: [
                            const Icon(Icons.location_on, size: 16, color: Colors.grey),
                            const SizedBox(width: 4),
                            Expanded(
                              child: Text(
                                '${route['startPoint']} → ${route['endPoint']}',
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: route['status'] == 'Active' ? Colors.green[100] : Colors.red[100],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                route['status'],
                                style: TextStyle(
                                  color: route['status'] == 'Active' ? Colors.green[800] : Colors.red[800],
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            PopupMenuButton<String>(
                              icon: const Icon(Icons.more_vert),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              onSelected: (value) {
                                if (value == 'edit') {
                                  _showRouteDialog(route: route);
                                } else if (value == 'delete') {
                                  _deleteRoute(route['id'], route['name']);
                                }
                              },
                              itemBuilder: (context) => [
                                const PopupMenuItem(
                                  value: 'edit',
                                  child: Row(
                                    children: [
                                      Icon(Icons.edit, color: Colors.blue),
                                      SizedBox(width: 8),
                                      Text('Edit'),
                                    ],
                                  ),
                                ),
                                const PopupMenuItem(
                                  value: 'delete',
                                  child: Row(
                                    children: [
                                      Icon(Icons.delete, color: Colors.red),
                                      SizedBox(width: 8),
                                      Text('Delete'),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.straighten, size: 18, color: Colors.indigo),
                                    const SizedBox(width: 8),
                                    Text('Distance: ${route['distance']}',
                                        style: const TextStyle(fontWeight: FontWeight.w500)),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Row(
                                  children: [
                                    const Icon(Icons.access_time, size: 18, color: Colors.indigo),
                                    const SizedBox(width: 8),
                                    Text('Estimated Time: ${route['estimatedTime']}',
                                        style: const TextStyle(fontWeight: FontWeight.w500)),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Icon(Icons.location_searching, size: 18, color: Colors.indigo),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'Stops: ${route['stops'].join(' → ')}',
                                        style: const TextStyle(fontWeight: FontWeight.w500),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showRouteDialog(),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.route),
        label: const Text('Add Route'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}