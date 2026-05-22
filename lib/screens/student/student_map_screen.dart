import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:provider/provider.dart';

import '../../providers/auth_provider.dart';
import '../../services/socket_service.dart';

class StudentMapScreen extends StatefulWidget {
  const StudentMapScreen({super.key});

  @override
  State<StudentMapScreen> createState() => _StudentMapScreenState();
}

class _StudentMapScreenState extends State<StudentMapScreen> {
  late SocketService _socketService;
  GoogleMapController? _mapController;
  
  final LatLng _initialLocation = const LatLng(37.42796133580664, -122.085749655962);
  late Set<Marker> _markers;
  String _busEta = '3-5 minutes';
  bool _isConnected = false;
  String? _connectionError;

  @override
  void initState() {
    super.initState();
    _markers = {
      Marker(
        markerId: const MarkerId('bus'),
        position: _initialLocation,
        infoWindow: const InfoWindow(title: 'Live bus location'),
      ),
    };
    
    _socketService = SocketService();
    _setupSocketConnection();
  }

  void _setupSocketConnection() {
    final authProvider = context.read<AuthProvider>();
    final token = authProvider.user?.token;

    if (token == null) {
      setState(() {
        _connectionError = 'Not authenticated';
      });
      return;
    }

    // Connect to socket service
    _socketService.connect(token: token);
    
    // Listen for location updates
    _socketService.onEvent('location_update', (data) {
      if (!mounted) return;

      final lat = data['latitude'] as double?;
      final lng = data['longitude'] as double?;
      final eta = data['eta'] as String?;

      if (lat != null && lng != null) {
        setState(() {
          _isConnected = true;
          _markers = {
            Marker(
              markerId: const MarkerId('bus'),
              position: LatLng(lat, lng),
              infoWindow: InfoWindow(
                title: 'Live bus location',
                snippet: 'ETA: $eta',
              ),
            ),
          };
          if (eta != null) {
            _busEta = eta;
          }
        });

        // Animate camera to bus location only if mounted and controller is initialized
        if (mounted && _mapController != null) {
          try {
            _mapController?.animateCamera(
              CameraUpdate.newLatLngBounds(
                LatLngBounds(
                  southwest: LatLng(lat - 0.01, lng - 0.01),
                  northeast: LatLng(lat + 0.01, lng + 0.01),
                ),
                50,
              ),
            );
          } catch (e) {
            // Ignore errors if controller is not ready
          }
        }
      }
    });

    // Listen for connection events
    _socketService.onEvent('connected', (data) {
      if (!mounted) return;
      setState(() {
        _isConnected = true;
        _connectionError = null;
      });
    });

    _socketService.onEvent('disconnected', (data) {
      if (!mounted) return;
      setState(() {
        _isConnected = false;
      });
    });
  }

  @override
  void dispose() {
    _socketService.disconnect();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GoogleMap(
          onMapCreated: (controller) {
            _mapController = controller;
          },
          initialCameraPosition: CameraPosition(
            target: _initialLocation,
            zoom: 14.5,
          ),
          markers: _markers,
        ),
        Positioned(
          left: 16,
          right: 16,
          top: 16,
          child: Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Live bus tracking',
                              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              'Your bus is $_busEta away. Updates refresh in real time.',
                              style: const TextStyle(fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: _isConnected ? Colors.green : Colors.red,
                          shape: BoxShape.circle,
                        ),
                        padding: const EdgeInsets.all(8),
                        child: Icon(
                          _isConnected ? Icons.check : Icons.close,
                          color: Colors.white,
                          size: 16,
                        ),
                      ),
                    ],
                  ),
                  if (_connectionError != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      'Error: $_connectionError',
                      style: const TextStyle(color: Colors.red, fontSize: 12),
                    ),
                  ]
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
