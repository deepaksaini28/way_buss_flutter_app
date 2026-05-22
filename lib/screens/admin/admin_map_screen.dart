import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class AdminMapScreen extends StatefulWidget {
  const AdminMapScreen({super.key});

  @override
  State<AdminMapScreen> createState() => _AdminMapScreenState();
}

class _AdminMapScreenState extends State<AdminMapScreen> {
  final LatLng _center = const LatLng(37.42796133580664, -122.085749655962);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        GoogleMap(
          initialCameraPosition: CameraPosition(target: _center, zoom: 12.0),
          markers: {
            const Marker(
              markerId: MarkerId('bus1'),
              position: LatLng(37.430, -122.090),
              infoWindow: InfoWindow(title: 'Bus 101'),
            ),
            const Marker(
              markerId: MarkerId('bus2'),
              position: LatLng(37.423, -122.082),
              infoWindow: InfoWindow(title: 'Bus 203'),
            ),
          },
        ),
        Positioned(
          top: 16,
          left: 16,
          right: 16,
          child: Card(
            elevation: 4,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Active fleet', style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('Monitor all buses across college routes in real time.'),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
