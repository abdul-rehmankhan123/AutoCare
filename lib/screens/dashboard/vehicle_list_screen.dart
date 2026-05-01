import 'package:flutter/material.dart';
import '../../theme/app_theme.dart';
import '../../models/models.dart';
import 'add_vehicle_screen.dart';

class VehicleListScreen extends StatefulWidget {
  const VehicleListScreen({super.key});

  @override
  State<VehicleListScreen> createState() => _VehicleListScreenState();
}

class _VehicleListScreenState extends State<VehicleListScreen> {
  final List<Vehicle> vehicles = [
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

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmall = size.width < 600;
    final padding = isSmall ? 16.0 : 20.0;

    return SafeArea(
      child: Scaffold(
        backgroundColor: AppTheme.darkBg,
        appBar: AppBar(
          title: Text('My Vehicles'),
          backgroundColor: AppTheme.darkBg,
          elevation: 0,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.all(padding),
          child: Column(
            children: [
              ListView.separated(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: vehicles.length,
                separatorBuilder: (_, __) => SizedBox(height: 16),
                itemBuilder: (context, index) {
                  return _VehicleListItem(vehicle: vehicles[index]);
                },
              ),
              SizedBox(height: 24),
            ],
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).push(
              MaterialPageRoute(builder: (context) => const AddVehicleScreen()),
            );
          },
          child: Icon(Icons.add),
        ),
      ),
    );
  }
}

class _VehicleListItem extends StatelessWidget {
  final Vehicle vehicle;

  const _VehicleListItem({required this.vehicle});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.cardBg,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.borderColor),
        ),
        child: Row(
          children: [
            Container(
              width: 80,
              height: 60,
              decoration: BoxDecoration(
                color: AppTheme.primaryColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: vehicle.image.isNotEmpty
                  ? Image.asset(vehicle.image, fit: BoxFit.contain)
                  : Icon(Icons.directions_car, color: AppTheme.primaryColor),
            ),
            SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(vehicle.name, style: AppTheme.bodyLarge),
                  SizedBox(height: 4),
                  Text(vehicle.model, style: AppTheme.bodySmall),
                  SizedBox(height: 4),
                  Text(
                    'Reg: ${vehicle.registrationNumber}',
                    style: AppTheme.bodySmall,
                  ),
                ],
              ),
            ),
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
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
