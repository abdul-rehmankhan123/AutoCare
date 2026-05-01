import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import 'vehicle_list_screen.dart';
import 'services_screen.dart';
import 'reminders_screen.dart';
import 'documents_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Vehicle> _vehicles = [
    Vehicle(
      id: '1',
      name: 'Honda Civic',
      model: 'Civic 2.0 EX',
      registrationNumber: 'ABC-123',
      manufacturingDate: '2020-01-15',
      mileage: '45,230 km',
      image: 'assets/images/cars/civic.svg',
      isActive: true,
    ),
    Vehicle(
      id: '2',
      name: 'Toyota Corolla',
      model: 'Corolla LE 2019',
      registrationNumber: 'XYZ-456',
      manufacturingDate: '2019-06-20',
      mileage: '62,000 km',
      image: 'assets/images/cars/toyota.svg',
      isActive: true,
    ),
    Vehicle(
      id: '3',
      name: 'Suzuki Mehran',
      model: 'Mehran VXR 2015',
      registrationNumber: 'PQR-789',
      manufacturingDate: '2015-03-10',
      mileage: '85,500 km',
      image: 'assets/images/cars/mehran.svg',
      isActive: false,
    ),
  ];

  final List<Widget> _screens = [];

  @override
  void initState() {
    super.initState();
    _screens.addAll([
      _HomeScreen(vehicles: _vehicles),
      const VehicleListScreen(),
      const ServicesScreen(),
      const RemindersScreen(),
      const DocumentsScreen(),
      const ProfileScreen(),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.darkBg,
      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) => setState(() => _currentIndex = index),
        backgroundColor: AppTheme.cardBg,
        selectedItemColor: AppTheme.primaryColor,
        unselectedItemColor: AppTheme.textSecondary,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.directions_car),
            label: 'Vehicles',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.build), label: 'Services'),
          BottomNavigationBarItem(
            icon: Icon(Icons.notifications),
            label: 'Reminders',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.description),
            label: 'Documents',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

class _HomeScreen extends StatelessWidget {
  final List<Vehicle> vehicles;

  const _HomeScreen({required this.vehicles});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 600;
    final padding = isSmall ? 16.0 : 20.0;

    return SafeArea(
      child: SingleChildScrollView(
        padding: EdgeInsets.all(padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Hi, Usman 👋', style: AppTheme.heading3),
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppTheme.primaryColor.withOpacity(0.2),
                  ),
                  child: Icon(
                    Icons.notifications_none,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
            SizedBox(height: 8),
            Text('Good to see you in good shape!', style: AppTheme.bodyMedium),
            SizedBox(height: size.height * 0.04),

            // My Vehicles Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('My Vehicles', style: AppTheme.heading3),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'View All',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),

            // Vehicle Cards
            ListView.separated(
              shrinkWrap: true,
              physics: NeverScrollableScrollPhysics(),
              itemCount: vehicles.length,
              separatorBuilder: (_, __) => SizedBox(height: 12),
              itemBuilder: (context, index) {
                final vehicle = vehicles[index];
                return _VehicleCard(vehicle: vehicle);
              },
            ),
            SizedBox(height: size.height * 0.04),

            // Upcoming Services Section
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Upcoming Reminders', style: AppTheme.heading3),
                TextButton(
                  onPressed: () {},
                  child: Text(
                    'See more',
                    style: AppTheme.bodySmall.copyWith(
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12),

            // Reminder Items
            _ReminderItem(
              icon: Icons.oil_barrel_outlined,
              title: 'Engine Oil Change',
              dueDate: '15 May 2024',
              priority: 'High',
              color: AppTheme.warningColor,
            ),
            SizedBox(height: 12),
            _ReminderItem(
              icon: Icons.check_circle_outline,
              title: 'Insurance Renewal',
              dueDate: '20 Jun 2024',
              priority: 'Medium',
              color: AppTheme.successColor,
            ),
            SizedBox(height: 12),
            _ReminderItem(
              icon: Icons.verified_user_outlined,
              title: 'Pollution Test',
              dueDate: '30 Jun 2024',
              priority: 'Medium',
              color: AppTheme.dangerColor,
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _VehicleCard extends StatelessWidget {
  final Vehicle vehicle;

  const _VehicleCard({required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Car Image
          Container(
            width: double.infinity,
            height: 100,
            decoration: BoxDecoration(
              color: AppTheme.primaryColor.withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: vehicle.image.isNotEmpty
                ? Image.asset(vehicle.image, fit: BoxFit.contain)
                : Icon(
                    Icons.directions_car,
                    color: AppTheme.primaryColor,
                    size: 50,
                  ),
          ),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(vehicle.name, style: AppTheme.bodyLarge),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: vehicle.isActive
                      ? AppTheme.successColor.withOpacity(0.2)
                      : AppTheme.dangerColor.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  vehicle.isActive ? 'Active' : 'Inactive',
                  style: AppTheme.bodySmall.copyWith(
                    color: vehicle.isActive
                        ? AppTheme.successColor
                        : AppTheme.dangerColor,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8),
          Text(vehicle.model, style: AppTheme.bodyMedium),
          SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _VehicleInfo(
                label: 'Reg. Number',
                value: vehicle.registrationNumber,
              ),
              _VehicleInfo(label: 'Mileage', value: vehicle.mileage),
            ],
          ),
        ],
      ),
    );
  }
}

class _VehicleInfo extends StatelessWidget {
  final String label;
  final String value;

  const _VehicleInfo({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: AppTheme.bodySmall),
        SizedBox(height: 4),
        Text(
          value,
          style: AppTheme.bodyMedium.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}

class _ReminderItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String dueDate;
  final String priority;
  final Color color;

  const _ReminderItem({
    required this.icon,
    required this.title,
    required this.dueDate,
    required this.priority,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppTheme.cardBg,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.borderColor),
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: AppTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 4),
                Text(dueDate, style: AppTheme.bodySmall),
              ],
            ),
          ),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              priority,
              style: AppTheme.bodySmall.copyWith(
                color: color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
