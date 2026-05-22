import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../models/bus_pass.dart';
import '../../providers/bus_pass_provider.dart';

class AdminBusPassesScreen extends StatefulWidget {
  const AdminBusPassesScreen({super.key});

  @override
  State<AdminBusPassesScreen> createState() => _AdminBusPassesScreenState();
}

class _AdminBusPassesScreenState extends State<AdminBusPassesScreen> {
  // Remove local bus passes list - now using provider

  // Search and filter state
  final TextEditingController _searchController = TextEditingController();
  String _selectedStatusFilter = 'All';
  bool _isSearchVisible = false;

  // Get filtered bus passes
  List<BusPass> get _filteredBusPasses {
    final busPassProvider = context.read<BusPassProvider>();
    final allPasses = busPassProvider.getAllBusPasses();
    return allPasses.where((busPass) {
      final matchesSearch = _searchController.text.isEmpty ||
          busPass.studentName.toLowerCase().contains(_searchController.text.toLowerCase()) ||
          busPass.route.toLowerCase().contains(_searchController.text.toLowerCase());

      final matchesStatus = _selectedStatusFilter == 'All' || busPass.status == _selectedStatusFilter;

      return matchesSearch && matchesStatus;
    }).toList();
  }

  void _showBusPassDialog({BusPass? busPass}) {
    final isEditing = busPass != null;
    final studentNameController = TextEditingController(text: busPass?.studentName ?? '');
    final routeController = TextEditingController(text: busPass?.route ?? '');
    final fareController = TextEditingController(text: busPass?.fare.toString() ?? '');
    final tripsController = TextEditingController(text: busPass?.tripsRemaining.toString() ?? '');
    String selectedStatus = busPass?.status ?? 'Active';
    DateTime selectedExpiryDate = busPass?.expiryDate ?? DateTime.now().add(const Duration(days: 150));

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(isEditing ? Icons.edit : Icons.confirmation_number, color: Colors.indigo),
            const SizedBox(width: 10),
            Text(isEditing ? 'Edit Bus Pass' : 'Issue New Bus Pass',
                style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: studentNameController,
                decoration: InputDecoration(
                  labelText: 'Student Name',
                  prefixIcon: const Icon(Icons.person),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: routeController,
                decoration: InputDecoration(
                  labelText: 'Route',
                  prefixIcon: const Icon(Icons.route),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: fareController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Fare Amount',
                  prefixIcon: const Icon(Icons.attach_money),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  filled: true,
                  fillColor: Colors.grey[50],
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: tripsController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Trips Remaining',
                  prefixIcon: const Icon(Icons.confirmation_number),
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
                    value: selectedStatus,
                    isExpanded: true,
                    icon: const Icon(Icons.arrow_drop_down, color: Colors.indigo),
                    items: ['Active', 'Suspended', 'Expired']
                        .map((status) => DropdownMenuItem(
                              value: status,
                              child: Row(
                                children: [
                                  Icon(
                                    status == 'Active'
                                        ? Icons.check_circle
                                        : status == 'Suspended'
                                            ? Icons.pause_circle
                                            : Icons.cancel,
                                    color: status == 'Active'
                                        ? Colors.green
                                        : status == 'Suspended'
                                            ? Colors.orange
                                            : Colors.red,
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
              const SizedBox(height: 16),
              ListTile(
                title: const Text('Expiry Date'),
                subtitle: Text(selectedExpiryDate.toString().split(' ')[0]),
                trailing: const Icon(Icons.calendar_today),
                onTap: () async {
                  final picked = await showDatePicker(
                    context: context,
                    initialDate: selectedExpiryDate,
                    firstDate: DateTime.now(),
                    lastDate: DateTime.now().add(const Duration(days: 365)),
                  );
                  if (picked != null) {
                    setState(() => selectedExpiryDate = picked);
                  }
                },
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
              if (studentNameController.text.isEmpty ||
                  routeController.text.isEmpty ||
                  fareController.text.isEmpty ||
                  tripsController.text.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please fill all required fields')),
                );
                return;
              }

              if (isEditing) {
                final busPassProvider = context.read<BusPassProvider>();
                final updatedPass = BusPass(
                  id: busPass.id,
                  studentId: busPass.studentId,
                  studentName: studentNameController.text,
                  route: routeController.text,
                  issueDate: busPass.issueDate,
                  expiryDate: selectedExpiryDate,
                  status: selectedStatus,
                  fare: double.parse(fareController.text),
                  tripsRemaining: int.parse(tripsController.text),
                );
                busPassProvider.updateBusPass(updatedPass);
              } else {
                final busPassProvider = context.read<BusPassProvider>();
                final newPass = BusPass(
                  id: DateTime.now().millisecondsSinceEpoch.toString(),
                  studentId: DateTime.now().millisecondsSinceEpoch.toString(),
                  studentName: studentNameController.text,
                  route: routeController.text,
                  issueDate: DateTime.now(),
                  expiryDate: selectedExpiryDate,
                  status: selectedStatus,
                  fare: double.parse(fareController.text),
                  tripsRemaining: int.parse(tripsController.text),
                );
                busPassProvider.addBusPass(newPass);
              }
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(isEditing ? 'Bus pass updated successfully!' : 'Bus pass issued successfully!'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            icon: Icon(isEditing ? Icons.save : Icons.confirmation_number),
            label: Text(isEditing ? 'Update' : 'Issue Pass'),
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

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Row(
          children: [
            Icon(Icons.filter_list, color: Colors.indigo),
            SizedBox(width: 10),
            Text('Filter Bus Passes', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(12),
                color: Colors.grey[50],
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _selectedStatusFilter,
                  isExpanded: true,
                  icon: const Icon(Icons.arrow_drop_down, color: Colors.indigo),
                  items: ['All', 'Active', 'Suspended', 'Expired']
                      .map((status) => DropdownMenuItem(
                            value: status,
                            child: Row(
                              children: [
                                Icon(
                                  status == 'All'
                                      ? Icons.all_inclusive
                                      : status == 'Active'
                                          ? Icons.check_circle
                                          : status == 'Suspended'
                                              ? Icons.pause_circle
                                              : Icons.cancel,
                                  color: status == 'All'
                                      ? Colors.indigo
                                      : status == 'Active'
                                          ? Colors.green
                                          : status == 'Suspended'
                                              ? Colors.orange
                                              : Colors.red,
                                  size: 20,
                                ),
                                const SizedBox(width: 8),
                                Text(status),
                              ],
                            ),
                          ))
                      .toList(),
                  onChanged: (value) => setState(() => _selectedStatusFilter = value!),
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              setState(() {
                _selectedStatusFilter = 'All';
              });
              Navigator.pop(context);
            },
            child: const Text('Clear Filters', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.indigo,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Apply'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: _isSearchVisible
            ? TextField(
                controller: _searchController,
                autofocus: true,
                decoration: const InputDecoration(
                  hintText: 'Search by student name or route...',
                  border: InputBorder.none,
                  hintStyle: TextStyle(color: Colors.white70),
                ),
                style: const TextStyle(color: Colors.white),
                onChanged: (value) => setState(() {}),
              )
            : const Text('Bus Passes'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        elevation: 0,
        leading: _isSearchVisible
            ? IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: () {
                  setState(() {
                    _isSearchVisible = false;
                    _searchController.clear();
                  });
                },
              )
            : null,
        actions: [
          if (!_isSearchVisible) ...[
            IconButton(
              icon: const Icon(Icons.search),
              onPressed: () {
                setState(() {
                  _isSearchVisible = true;
                });
              },
            ),
            IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: _showFilterDialog,
            ),
          ],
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
                  const Icon(Icons.confirmation_number, color: Colors.white, size: 30),
                  const SizedBox(width: 10),
                  Text(
                    '${_filteredBusPasses.length} Bus Passes${_filteredBusPasses.length != context.read<BusPassProvider>().getAllBusPasses().length ? ' (filtered)' : ''}',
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
                  itemCount: _filteredBusPasses.length,
                  itemBuilder: (context, index) {
                    final busPass = _filteredBusPasses[index];
                    return Card(
                      elevation: 4,
                      margin: const EdgeInsets.only(bottom: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(16),
                        leading: CircleAvatar(
                          radius: 25,
                          backgroundColor: busPass.isActive
                              ? Colors.green[100]
                              : busPass.status == 'Suspended'
                                  ? Colors.orange[100]
                                  : Colors.red[100],
                          child: Icon(
                            busPass.isActive
                                ? Icons.check_circle
                                : busPass.status == 'Suspended'
                                    ? Icons.pause_circle
                                    : Icons.cancel,
                            color: busPass.isActive
                                ? Colors.green
                                : busPass.status == 'Suspended'
                                    ? Colors.orange
                                    : Colors.red,
                          ),
                        ),
                        title: Text(
                          busPass.studentName,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Icon(Icons.route, size: 16, color: Colors.indigo),
                                const SizedBox(width: 4),
                                Text(busPass.route),
                                const SizedBox(width: 16),
                                const Icon(Icons.attach_money, size: 16, color: Colors.green),
                                const SizedBox(width: 4),
                                Text('\$${busPass.fare.toStringAsFixed(2)}'),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.confirmation_number, size: 16, color: Colors.blue),
                                const SizedBox(width: 4),
                                Text('${busPass.tripsRemaining} trips remaining'),
                                const SizedBox(width: 16),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: busPass.isActive
                                        ? Colors.green[100]
                                        : busPass.status == 'Suspended'
                                            ? Colors.orange[100]
                                            : Colors.red[100],
                                    borderRadius: BorderRadius.circular(10),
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
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(Icons.calendar_today, size: 16, color: Colors.grey),
                                const SizedBox(width: 4),
                                Text('Expires: ${busPass.expiryDate.toString().split(' ')[0]}'),
                              ],
                            ),
                          ],
                        ),
                        trailing: PopupMenuButton<String>(
                          icon: const Icon(Icons.more_vert),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                          onSelected: (value) {
                            if (value == 'edit') {
                              _showBusPassDialog(busPass: busPass);
                            } else if (value == 'view_details') {
                              _showBusPassDetails(busPass);
                            }
                          },
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: 'view_details',
                              child: Row(
                                children: [
                                  Icon(Icons.visibility, color: Colors.blue),
                                  SizedBox(width: 8),
                                  Text('View Details'),
                                ],
                              ),
                            ),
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
        onPressed: () => _showBusPassDialog(),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        icon: const Icon(Icons.confirmation_number),
        label: const Text('Issue Pass'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  void _showBusPassDetails(BusPass busPass) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.confirmation_number, color: Colors.indigo),
            const SizedBox(width: 10),
            Text('Bus Pass Details', style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _DetailRow(label: 'Student Name', value: busPass.studentName),
            _DetailRow(label: 'Route', value: busPass.route),
            _DetailRow(label: 'Fare', value: '\$${busPass.fare.toStringAsFixed(2)}'),
            _DetailRow(label: 'Trips Remaining', value: busPass.tripsRemaining.toString()),
            _DetailRow(label: 'Status', value: busPass.status),
            _DetailRow(label: 'Issue Date', value: busPass.issueDate.toString().split(' ')[0]),
            _DetailRow(label: 'Expiry Date', value: busPass.expiryDate.toString().split(' ')[0]),
            _DetailRow(label: 'Days Until Expiry', value: busPass.expiryDate.difference(DateTime.now()).inDays.toString()),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(value),
        ],
      ),
    );
  }
}