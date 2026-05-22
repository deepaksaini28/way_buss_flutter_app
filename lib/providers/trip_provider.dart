import 'package:flutter/material.dart';
import '../models/trip.dart';
import '../models/notification_model.dart';

class TripProvider extends ChangeNotifier {
  bool isLoading = false;
  String? errorMessage;
  List<Trip> tripHistory = [];
  List<AppNotification> notifications = [];

  TripProvider() {
    // Initialize with mock data for UI demonstration
    _loadMockData();
  }

  void _loadMockData() {
    tripHistory = [
      Trip(
        id: '1',
        busId: 'bus1',
        routeName: 'Campus to Main Gate',
        startedAt: DateTime.now().subtract(const Duration(hours: 2)),
        endedAt: DateTime.now().subtract(const Duration(hours: 1, minutes: 30)),
        status: 'completed',
      ),
      Trip(
        id: '2',
        busId: 'bus2',
        routeName: 'Engineering Block to Dormitories',
        startedAt: DateTime.now().subtract(const Duration(hours: 1)),
        status: 'active',
      ),
    ];

    notifications = [
      AppNotification(
        id: '1',
        title: 'Bus Delay',
        message: 'Your bus is running 5 minutes late.',
        receivedAt: DateTime.now().subtract(const Duration(minutes: 10)),
        read: false,
      ),
      AppNotification(
        id: '2',
        title: 'Route Change',
        message: 'Route A has been updated for today.',
        receivedAt: DateTime.now().subtract(const Duration(hours: 1)),
        read: true,
      ),
    ];
  }

  Future<void> fetchTripHistory(String token, String userId) async {
    try {
      isLoading = true;
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 300));
      errorMessage = null;
      // Local mock data is already loaded; this simulates a refresh.
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchNotifications(String token, String userId) async {
    try {
      isLoading = true;
      notifyListeners();
      await Future.delayed(const Duration(milliseconds: 300));
      errorMessage = null;
      // Local mock notifications are already present.
    } catch (error) {
      errorMessage = error.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
