import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'providers/auth_provider.dart';
import 'providers/trip_provider.dart';
import 'providers/bus_pass_provider.dart';
import 'providers/user_management_provider.dart';
import 'screens/admin/admin_dashboard_screen.dart';
import 'screens/admin/admin_students_screen.dart';
import 'screens/admin/admin_drivers_screen.dart';
import 'screens/admin/admin_buses_screen.dart';
import 'screens/admin/admin_routes_screen.dart';
import 'screens/admin/admin_bus_passes_screen.dart';
import 'screens/admin/admin_reports_screen.dart';
import 'screens/admin/admin_notifications_screen.dart';
import 'screens/auth/login_screen.dart';
import 'screens/auth/register_screen.dart';
import 'screens/driver/driver_dashboard_screen.dart';
import 'screens/student/student_dashboard_screen.dart';

void main() {
  runApp(const WayBussApp());
}

class WayBussApp extends StatelessWidget {
  const WayBussApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => TripProvider()),
        ChangeNotifierProvider(create: (_) => BusPassProvider()),
        ChangeNotifierProvider(create: (_) => UserManagementProvider()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Way Buss',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
          appBarTheme: const AppBarTheme(backgroundColor: Colors.indigo),
        ),
        initialRoute: '/login',
        routes: {
          '/login': (_) => const LoginScreen(),
          '/register': (_) => const RegisterScreen(),
          '/student': (_) => const StudentDashboardScreen(),
          '/driver': (_) => const DriverDashboardScreen(),
          '/admin': (_) => const AdminDashboardScreen(),
          '/admin/students': (_) => const AdminStudentsScreen(),
          '/admin/drivers': (_) => const AdminDriversScreen(),
          '/admin/buses': (_) => const AdminBusesScreen(),
          '/admin/routes': (_) => const AdminRoutesScreen(),
          '/admin/bus-passes': (_) => const AdminBusPassesScreen(),
          '/admin/reports': (_) => const AdminReportsScreen(),
          '/admin/notifications': (_) => const AdminNotificationsScreen(),
        },
      ),
    );
  }
}
