import '../models/bus_pass.dart';

class BusPassService {
  // Mock data for bus passes
  final List<BusPass> _busPasses = [
    BusPass(
      id: '1',
      studentId: '1',
      studentName: 'John Doe',
      route: 'Route A',
      issueDate: DateTime(2024, 1, 15),
      expiryDate: DateTime(2024, 6, 15),
      status: 'Active',
      fare: 50.0,
      tripsRemaining: 45,
    ),
    BusPass(
      id: '2',
      studentId: '2',
      studentName: 'Jane Smith',
      route: 'Route B',
      issueDate: DateTime(2024, 1, 20),
      expiryDate: DateTime(2024, 6, 20),
      status: 'Active',
      fare: 50.0,
      tripsRemaining: 38,
    ),
    BusPass(
      id: '3',
      studentId: '3',
      studentName: 'Bob Johnson',
      route: 'Route A',
      issueDate: DateTime(2024, 1, 10),
      expiryDate: DateTime(2024, 6, 10),
      status: 'Suspended',
      fare: 50.0,
      tripsRemaining: 0,
    ),
  ];

  // Get bus pass for a specific student
  BusPass? getBusPassForStudent(String studentId) {
    try {
      return _busPasses.firstWhere((pass) => pass.studentId == studentId);
    } catch (e) {
      return null; // No bus pass found for this student
    }
  }

  // Get all bus passes (for admin use)
  List<BusPass> getAllBusPasses() {
    return _busPasses;
  }

  // Update bus pass (for admin use)
  void updateBusPass(BusPass updatedPass) {
    final index = _busPasses.indexWhere((pass) => pass.id == updatedPass.id);
    if (index != -1) {
      _busPasses[index] = updatedPass;
    }
  }

  // Add new bus pass (for admin use)
  void addBusPass(BusPass newPass) {
    _busPasses.add(newPass);
  }

  // Delete bus pass (for admin use)
  void deleteBusPass(String passId) {
    _busPasses.removeWhere((pass) => pass.id == passId);
  }
}