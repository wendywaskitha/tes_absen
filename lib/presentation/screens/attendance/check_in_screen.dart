import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/attendance_provider.dart';

class CheckInScreen extends StatefulWidget {
  static const routeName = '/check-in';
  const CheckInScreen({Key? key}) : super(key: key);

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  int? _selectedAttendanceTypeId;
  int? _selectedOfficeId;
  final _notesController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = context.read<AttendanceProvider>();
      provider.getAttendanceTypes();
      provider.getOffices();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Check In'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Consumer<AttendanceProvider>(
        builder: (context, provider, child) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Dropdown untuk jenis presensi
                const Text('Jenis Presensi', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                DropdownButtonFormField<int>(
                  value: _selectedAttendanceTypeId,
                  decoration: const InputDecoration(border: OutlineInputBorder()),
                  hint: const Text('Pilih jenis presensi'),
                  items: provider.attendanceTypes.map((type) {
                    return DropdownMenuItem(
                      value: type.id,
                      child: Text(type.name),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedAttendanceTypeId = value;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // Dropdown untuk kantor
                const Text('Kantor', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                DropdownButtonFormField<int>(
                  value: _selectedOfficeId,
                  decoration: const InputDecoration(border: OutlineInputBorder()),
                  hint: const Text('Pilih kantor'),
                  items: provider.offices.map((office) {
                    return DropdownMenuItem(
                      value: office.id,
                      child: Text(office.name),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedOfficeId = value;
                    });
                  },
                ),

                const SizedBox(height: 16),

                // Field untuk catatan
                const Text('Catatan (Opsional)', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                TextField(
                  controller: _notesController,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    hintText: 'Tambahkan catatan...',
                  ),
                  maxLines: 3,
                ),

                const SizedBox(height: 24),

                // Tombol check in
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: provider.isLoading ? null : _performCheckIn,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: provider.isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text('Check In Sekarang'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _performCheckIn() {
    if (_selectedAttendanceTypeId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih jenis presensi terlebih dahulu')),
      );
      return;
    }

    final provider = context.read<AttendanceProvider>();
    
    // TODO: Implementasi mendapatkan lokasi GPS
    provider.checkIn(
      attendanceTypeId: _selectedAttendanceTypeId!,
      latitude: 0.0, // TODO: Get actual location
      longitude: 0.0, // TODO: Get actual location
      officeId: _selectedOfficeId,
      notes: _notesController.text.trim().isEmpty ? null : _notesController.text.trim(),
    ).then((success) {
      if (success) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Check in berhasil!')),
        );
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(provider.errorMessage ?? 'Check in gagal'),
            backgroundColor: Colors.red,
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }
}
