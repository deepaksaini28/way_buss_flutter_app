import 'dart:async';
import 'dart:math';

class SocketService {
  static final SocketService _instance = SocketService._internal();

  factory SocketService() {
    return _instance;
  }

  SocketService._internal();

  final Map<String, List<Function(dynamic)>> _callbacks = {};
  bool _isConnected = false;
  Timer? _locationUpdateTimer;

  double _currentLat = 37.42796133580664;
  double _currentLng = -122.085749655962;
  final Random _random = Random();

  bool get isConnected => _isConnected;

  void connect({required String token}) {
    _connectMock(token);
  }

  void _connectMock(String token) {
    _isConnected = true;
    _emit('connected', {'status': 'connected', 'token': token});
    _startLocationUpdates();
  }

  void _startLocationUpdates() {
    _locationUpdateTimer?.cancel();
    _locationUpdateTimer = Timer.periodic(
      const Duration(seconds: 2),
      (_) {
        _currentLat += (_random.nextDouble() - 0.5) * 0.0001;
        _currentLng += (_random.nextDouble() - 0.5) * 0.0001;

        _emit('location_update', {
          'busId': 'bus_live_1',
          'latitude': _currentLat,
          'longitude': _currentLng,
          'speed': _random.nextInt(60) + 10,
          'eta': '3-5 minutes',
          'timestamp': DateTime.now().toIso8601String(),
        });
      },
    );
  }

  void emitLocation(double latitude, double longitude) {
    if (!_isConnected) return;
    _emit('user_location', {
      'latitude': latitude,
      'longitude': longitude,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  void emit(String event, dynamic data) {
    if (!_isConnected) return;
    _emit(event, data);
  }

  void onEvent(String event, Function(dynamic) callback) {
    _callbacks.putIfAbsent(event, () => []);
    _callbacks[event]!.add(callback);
  }

  void _emit(String event, dynamic data) {
    if (_callbacks.containsKey(event)) {
      for (var callback in _callbacks[event]!) {
        callback(data);
      }
    }
  }

  void disconnect() {
    _locationUpdateTimer?.cancel();
    _isConnected = false;
    _emit('disconnected', {});
  }
}
