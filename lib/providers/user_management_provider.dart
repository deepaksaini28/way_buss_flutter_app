import 'package:flutter/material.dart';
import '../services/user_management_service.dart';
import '../models/user.dart';

class UserManagementProvider extends ChangeNotifier {
  final UserManagementService _service = UserManagementService();

  UserManagementProvider() {
    _service.initializeMockData();
  }

  List<User> get allUsers => _service.allUsers;
  List<User> get students => _service.students;
  List<User> get drivers => _service.drivers;
  List<User> get admins => _service.admins;

  User? getUserById(String id) => _service.getUserById(id);
  
  List<User> getStudentsByDriver(String driverId) => _service.getStudentsByDriver(driverId);
  
  String? getAssignedDriver(String studentId) => _service.getAssignedDriver(studentId);
  
  User? getAssignedDriverUser(String studentId) => _service.getAssignedDriverUser(studentId);
  
  String? getAssignedRoute(String driverId) => _service.getAssignedRoute(driverId);

  void assignStudentToDriver(String studentId, String driverId) {
    _service.assignStudentToDriver(studentId, driverId);
    notifyListeners();
  }

  void assignRoute(String driverId, String routeName) {
    _service.assignRoute(driverId, routeName);
    notifyListeners();
  }

  Map<String, dynamic> getDriverStats(String driverId) => _service.getDriverStats(driverId);

  Map<String, dynamic> getStudentInfo(String studentId) => _service.getStudentInfo(studentId);
}
