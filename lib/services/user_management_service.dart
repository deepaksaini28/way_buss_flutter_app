import 'package:flutter/foundation.dart';
import '../models/user.dart';

class UserManagementService extends ChangeNotifier {
  static final UserManagementService _instance = UserManagementService._internal();

  factory UserManagementService() {
    return _instance;
  }

  UserManagementService._internal();

  final List<User> _allUsers = [];
  final Map<String, List<String>> _driverStudentMap = {}; // driver_id -> [student_ids]
  final Map<String, String> _studentDriverMap = {}; // student_id -> driver_id
  final Map<String, String> _assignedRoutes = {}; // driver_id -> route_name

  List<User> get allUsers => _allUsers;
  List<User> get students => _allUsers.where((u) => u.role == UserRole.student).toList();
  List<User> get drivers => _allUsers.where((u) => u.role == UserRole.driver).toList();
  List<User> get admins => _allUsers.where((u) => u.role == UserRole.admin).toList();

  void initializeMockData() {
    _allUsers.clear();
    _driverStudentMap.clear();
    _studentDriverMap.clear();
    _assignedRoutes.clear();

    // Add mock students with Indian names
    final indianNames = [
      'Aarav Sharma',
      'Priya Singh',
      'Vihaan Patel',
      'Ananya Gupta',
      'Ishaan Reddy',
    ];
    for (int i = 1; i <= 5; i++) {
      _allUsers.add(
        User(
          id: 'student_$i',
          name: indianNames[i - 1],
          email: 'student$i@college.com',
          role: UserRole.student,
          token: 'token_student_$i',
        ),
      );
    }

    // Add mock drivers
    for (int i = 1; i <= 3; i++) {
      _allUsers.add(
        User(
          id: 'driver_$i',
          name: 'Driver $i',
          email: 'driver$i@college.com',
          role: UserRole.driver,
          token: 'token_driver_$i',
        ),
      );
    }

    // Add admin
    _allUsers.add(
      User(
        id: 'admin_1',
        name: 'Admin',
        email: 'admin@college.com',
        role: UserRole.admin,
        token: 'token_admin_1',
      ),
    );

    // Assign students to drivers
    _driverStudentMap['driver_1'] = ['student_1', 'student_2'];
    _driverStudentMap['driver_2'] = ['student_3', 'student_4'];
    _driverStudentMap['driver_3'] = ['student_5'];

    // Reverse mapping
    _studentDriverMap['student_1'] = 'driver_1';
    _studentDriverMap['student_2'] = 'driver_1';
    _studentDriverMap['student_3'] = 'driver_2';
    _studentDriverMap['student_4'] = 'driver_2';
    _studentDriverMap['student_5'] = 'driver_3';

    // Assign routes to drivers
    _assignedRoutes['driver_1'] = 'Campus to Main Gate';
    _assignedRoutes['driver_2'] = 'Engineering Block to Dormitories';
    _assignedRoutes['driver_3'] = 'Library to Sports Complex';

    notifyListeners();
  }

  User? getUserById(String id) {
    try {
      return _allUsers.firstWhere((u) => u.id == id);
    } catch (e) {
      return null;
    }
  }

  List<User> getStudentsByDriver(String driverId) {
    final studentIds = _driverStudentMap[driverId] ?? [];
    return _allUsers.where((u) => studentIds.contains(u.id)).toList();
  }

  String? getAssignedDriver(String studentId) {
    return _studentDriverMap[studentId];
  }

  User? getAssignedDriverUser(String studentId) {
    final driverId = _studentDriverMap[studentId];
    return driverId != null ? getUserById(driverId) : null;
  }

  String? getAssignedRoute(String driverId) {
    return _assignedRoutes[driverId];
  }

  void assignStudentToDriver(String studentId, String driverId) {
    // Remove from old driver
    _driverStudentMap.forEach((key, value) {
      value.removeWhere((id) => id == studentId);
    });

    // Remove old assignment
    _studentDriverMap.remove(studentId);

    // Add to new driver
    if (!_driverStudentMap.containsKey(driverId)) {
      _driverStudentMap[driverId] = [];
    }
    _driverStudentMap[driverId]!.add(studentId);
    _studentDriverMap[studentId] = driverId;

    notifyListeners();
  }

  void assignRoute(String driverId, String routeName) {
    _assignedRoutes[driverId] = routeName;
    notifyListeners();
  }

  Map<String, dynamic> getDriverStats(String driverId) {
    final students = getStudentsByDriver(driverId);
    final route = _assignedRoutes[driverId] ?? 'Not Assigned';
    return {
      'driverId': driverId,
      'studentCount': students.length,
      'assignedRoute': route,
      'studentsOnRoute': students,
    };
  }

  Map<String, dynamic> getStudentInfo(String studentId) {
    final driverId = _studentDriverMap[studentId];
    final driver = driverId != null ? getUserById(driverId) : null;
    return {
      'studentId': studentId,
      'assignedDriver': driver,
      'assignedRoute': driverId != null ? _assignedRoutes[driverId] : 'Not Assigned',
    };
  }
}
