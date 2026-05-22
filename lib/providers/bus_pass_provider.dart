import 'package:flutter/material.dart';
import '../models/bus_pass.dart';
import '../services/bus_pass_service.dart';

class BusPassProvider with ChangeNotifier {
  final BusPassService _busPassService = BusPassService();
  BusPass? _currentStudentBusPass;

  BusPass? get currentStudentBusPass => _currentStudentBusPass;

  // Load bus pass for a specific student
  void loadBusPassForStudent(String studentId) {
    _currentStudentBusPass = _busPassService.getBusPassForStudent(studentId);
    notifyListeners();
  }

  // Get all bus passes (for admin)
  List<BusPass> getAllBusPasses() {
    return _busPassService.getAllBusPasses();
  }

  // Update bus pass
  void updateBusPass(BusPass updatedPass) {
    _busPassService.updateBusPass(updatedPass);
    // If this is the current student's pass, update it
    if (_currentStudentBusPass?.id == updatedPass.id) {
      _currentStudentBusPass = updatedPass;
    }
    notifyListeners();
  }

  // Add new bus pass
  void addBusPass(BusPass newPass) {
    _busPassService.addBusPass(newPass);
    notifyListeners();
  }

  // Delete bus pass
  void deleteBusPass(String passId) {
    _busPassService.deleteBusPass(passId);
    // If this was the current student's pass, clear it
    if (_currentStudentBusPass?.id == passId) {
      _currentStudentBusPass = null;
    }
    notifyListeners();
  }

  // Clear current bus pass (useful when logging out)
  void clearCurrentBusPass() {
    _currentStudentBusPass = null;
    notifyListeners();
  }
}