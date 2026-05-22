import 'package:flutter/material.dart';

class AdminBusesScreen extends StatefulWidget {
  const AdminBusesScreen({super.key});

  @override
  State<AdminBusesScreen> createState() => _AdminBusesScreenState();
}

class _AdminBusesScreenState extends State<AdminBusesScreen> {
  final List<Map<String, dynamic>> _buses = [
    {
      'id': '1',
      'number': 'Bus 101',
      'capacity': 50,
      'route': 'Route A',
      'driver': 'Mike Wilson',
      'status': 'Active',
      'registrationDate': '2023-01-15',
    },
    {
      'id': '2',
      'number': 'Bus 203',
      'capacity': 45,
      'route': 'Route B',
      'driver': 'Sarah Davis',
      'status': 'Active',
      'registrationDate': '2023-02-20',
    },
    {
      'id': '3',
      'number': 'Bus 305',
      'capacity': 40,
      'route': 'None',
      'driver': 'None',
      'status': 'Maintenance',
      'registrationDate': '2023-03-10',
    },
  ];

  void _showBusDialog({Map<String, dynamic>? bus}) {
    final isEditing = bus != null;
    final numberController = TextEditingController(text: bus?['number'] ?? '');
    final capacityController = TextEditingController(text: bus?['capacity']?.toString() ?? '');
    String selectedRoute = bus?['route'] ?? 'None';
    String selectedDriver = bus?['driver'] ?? 'None';
    String selectedStatus = bus?['status'] ?? 'Active';

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(isEditing ? Icons.edit : Icons.directions_bus, color: Colors.indigo),
            const SizedBox(width: 10),
            Text(isEditing ? 'Edit Bus' : 'Add New Bus',
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: numberController,
                decoration: InputDecoration(
                  labelText: 'Bus Number',
                  prefixIcon: const Icon(Icons.directions_bus),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: capacityController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Capacity',
                  prefixIcon: const Icon(Icons.people),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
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
                    value: selectedRoute,
                    isExpanded: true,
                    icon: const Icon(Icons.route, color: Colors.indigo),
                    items: ['None', 'Route A', 'Route B', 'Route C']
                        .map((route) => DropdownMenuItem(
                              value: route,
                              child: Row(
                                children: [
                                  Icon(
                                    route == 'None' ? Icons.cancel : Icons.route,
                                    color: route == 'None' ? Colors.grey : Colors.indigo,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(route),
                                ],
                              ),
                            ))
                        .toList(),
                    onChanged: (value) => setState(() => selectedRoute = value!),
                  ),
                ),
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
                    value: selectedDriver,
                    isExpanded: true,
                    icon: const Icon(Icons.person, color: Colors.indigo),
                    items: ['None', 'Mike Wilson', 'Sarah Davis', 'Tom Brown']
                        .map((driver) => DropdownMenuItem(
                              value: driver,
                              child: Row(
                                children: [
                                  Icon(
                                    driver == 'None' ? Icons.cancel : Icons.person,
                                    color: driver == 'None' ? Colors.grey : Colors.indigo,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(driver),
                                ],
                              ),
                            ))
                        .toList(),
                    onChanged: (value) => setState(() => selectedDriver = value!),
                  ),
                ),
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
                    items: ['Active', 'Maintenance', 'Out of Service']
                        .map((status) => DropdownMenuItem(
                              value: status,
                              child: Row(
                                children: [
                                  Icon(
                                    status == 'Active' ? Icons.check_circle :
                                    status == 'Maintenance' ? Icons.build :
                                    Icons.cancel,
                                    color: status == 'Active' ? Colors.green :
                                           status == 'Maintenance' ? Colors.orange : Colors.red,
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
              if (numberController.text.isEmpty || capacityController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please fill all required fields')),
                );
                return;
              }

              final capacity = int.tryParse(capacityController.text);
              if (capacity == null || capacity <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please enter a valid capacity')),
                );
                return;
              }

              if (isEditing) {
                setState(() {
                  bus['number'] = numberController.text;
                  bus['capacity'] = capacity;
                  bus['route'] = selectedRoute;
                  bus['driver'] = selectedDriver;
                  bus['status'] = selectedStatus;
                });
              } else {
                setState(() {
                  _buses.add({
                    'id': DateTime.now().millisecondsSinceEpoch.toString(),
                    'number': numberController.text,
                    'capacity': capacity,
                    'route': selectedRoute,
                    'driver': selectedDriver,
                    'status': selectedStatus,
                    'registrationDate': DateTime.now().toString().split(' ')[0],
                  });
                });
              }
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(isEditing ? 'Bus updated successfully!' : 'Bus added successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            icon: Icon(isEditing ? Icons.save : Icons.add),
            label: Text(isEditing ? 'Update' : 'Add Bus'),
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

  void _deleteBus(String id, String number) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.warning, color: Colors.red),
            const SizedBox(width: 10),
            const Text('Delete Bus', style: TextStyle(color: Colors.red)),
          ],
        ),
        content: Text('Are you sure you want to delete "$number"? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton.icon(
            onPressed: () {
              setState(() {
                _buses.removeWhere((bus) => bus['id'] == id);
              });
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('"$number" deleted successfully'),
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
        title: const Text('Manage Buses'),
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
                  const Icon(Icons.directions_bus, color: Colors.white, size: 30),
                  const SizedBox(width: 10),
                  Text(
                    '${_buses.length} Buses',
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
                  itemCount: _buses.length,
                  itemBuilder: (context, index) {
                    final bus = _buses[index];
                    return Card(
                      elevation: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        leading: CircleAvatar(
                          radius: 25,
                          backgroundColor: bus['status'] == 'Active' ? Colors.green[100] :
                                          bus['status'] == 'Maintenance' ? Colors.orange[100] : Colors.red[100],
                          child: Icon(
                            bus['status'] == 'Active' ? Icons.check_circle :
                            bus['status'] == 'Maintenance' ? Icons.build : Icons.cancel,
                            color: bus['status'] == 'Active' ? Colors.green :
                                   bus['status'] == 'Maintenance' ? Colors.orange : Colors.red,
                          ),
                        ),
                        title: Text(
                          bus['number'],
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.people, size: 16, color: Colors.grey),
                                const SizedBox(width: 4),
                                Text('Capacity: ${bus['capacity']}'),
                                const SizedBox(width: 16),
                                const Icon(Icons.route, size: 16, color: Colors.indigo),
                                const SizedBox(width: 4),
                                Text('Route: ${bus['route']}'),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.person, size: 16, color: Colors.indigo),
                                const SizedBox(width: 4),
                                Text('Driver: ${bus['driver']}'),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: bus['status'] == 'Active' ? Colors.green[100] :
                                       bus['status'] == 'Maintenance' ? Colors.orange[100] : Colors.red[100],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                bus['status'],
                                style: TextStyle(
                                  color: bus['status'] == 'Active' ? Colors.green[800] :
                                         bus['status'] == 'Maintenance' ? Colors.orange[800] : Colors.red[800],
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        trailing: PopupMenuButton<String>(
                          icon: const Icon(Icons.more_vert),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          onSelected: (value) {
                            if (value == 'edit') {
                              _showBusDialog(bus: bus);
                            } else if (value == 'delete') {
                              _deleteBus(bus['id'], bus['number']);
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
        onPressed: () => _showBusDialog(),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.directions_bus),
        label: const Text('Add Bus'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }
}