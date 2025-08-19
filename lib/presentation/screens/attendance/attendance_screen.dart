// lib/presentation/screens/attendance/attendance_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/attendance_provider.dart';

class AttendanceScreen extends StatelessWidget {
  static const routeName = '/attendance';
  
  const AttendanceScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Consumer<AttendanceProvider>(
      builder: (context, attendanceProvider, child) {
        // Trigger location request when first time opened
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!attendanceProvider.isLocationInitialized) {
            attendanceProvider.initializeLocation();
          }
        });

        return Scaffold(
          appBar: AppBar(title: const Text('Presensi')),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Location Status Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Status Lokasi', style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 8),
                        _buildLocationStatus(context, attendanceProvider),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Attendance Type Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Jenis Presensi', style: Theme.of(context).textTheme.titleMedium),
                        const SizedBox(height: 8),
                        DropdownButtonFormField<int>(
                          value: attendanceProvider.selectedAttendanceTypeId,
                          decoration: const InputDecoration(
                            border: OutlineInputBorder(),
                            labelText: 'Pilih Jenis Presensi',
                          ),
                          items: const [
                            DropdownMenuItem(value: 1, child: Text('Normal')),
                            DropdownMenuItem(value: 2, child: Text('Work From Home')),
                            DropdownMenuItem(value: 3, child: Text('Dinas Luar')),
                          ],
                          onChanged: attendanceProvider.setSelectedAttendanceType,
                        ),
                      ],
                    ),
                  ),
                ),

                const Spacer(),

                // Check In Button
                ElevatedButton(
                  onPressed: attendanceProvider.canCheckIn
                      ? () => _handleCheckIn(context, attendanceProvider)
                      : null,
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    textStyle: const TextStyle(fontSize: 18),
                  ),
                  child: attendanceProvider.isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text('CHECK IN'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildLocationStatus(BuildContext context, AttendanceProvider provider) {
    if (provider.isLoadingLocation) {
      return const Row(
        children: [
          SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
          SizedBox(width: 8),
          Text('Mendapatkan lokasi...'),
        ],
      );
    }

    if (provider.currentPosition != null) {
      final position = provider.currentPosition!;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('✓ Lokasi berhasil didapatkan'),
          Text(
            'Lat: ${position.latitude.toStringAsFixed(6)}\n'
            'Lng: ${position.longitude.toStringAsFixed(6)}',
            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
          ),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('✗ Gagal mendapatkan lokasi'),
        if (provider.locationError != null)
          Text(
            provider.locationError!,
            style: const TextStyle(color: Colors.red, fontSize: 12),
          ),
        TextButton(
          onPressed: provider.initializeLocation,
          child: const Text('Coba Lagi'),
        ),
      ],
    );
  }

  Future<void> _handleCheckIn(BuildContext context, AttendanceProvider provider) async {
    print('=== CHECK-IN BUTTON CLICKED ===');
    print('canCheckIn: ${provider.canCheckIn}');
    print('currentPosition: ${provider.currentPosition}');
    print('selectedAttendanceTypeId: ${provider.selectedAttendanceTypeId}');
    
    final success = await provider.checkIn(
      attendanceTypeId: provider.selectedAttendanceTypeId!,
      latitude: provider.currentPosition!.latitude,
      longitude: provider.currentPosition!.longitude,
    );
    
    print('Check-in result: $success');
    
    if (success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Check-in berhasil!')),
      );
      Navigator.of(context).pop();
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.errorMessage ?? 'Check-in gagal')),
      );
    }
  }
}
