import 'package:flutter/material.dart';
import '../models/user_profile.dart';
import '../viewmodels/health_access_view_model.dart';

class HealthAccessScreen extends StatelessWidget {
  final UserProfile userProfile;
  final Function(String) onLog;

  const HealthAccessScreen({
    Key? key,
    required this.userProfile,
    required this.onLog,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final vm = HealthAccessViewModel(
      userProfile: userProfile,
      onLog: onLog,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Records'),
        backgroundColor: const Color(0xFFef4444),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Digital Health Access',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Your medical information at your fingertips',
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 32),

            vm.hasHealthRecord
                ? Column(
                    children: [
                      Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(20),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Recent Records',
                                  style: TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 16),
                              _buildHealthItem(
                                  'Blood Type', 'O+', Icons.bloodtype),
                              _buildHealthItem('Last Checkup', '15 Nov 2024',
                                  Icons.calendar_today),
                              _buildHealthItem('Allergies', 'None recorded',
                                  Icons.warning),
                              _buildHealthItem('Vaccinations', 'Up to date',
                                  Icons.vaccines),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      ElevatedButton.icon(
                        onPressed: () => vm.openFullRecord(context),
                        icon: const Icon(Icons.folder_open),
                        label: const Text('View Full Records'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFef4444),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          minimumSize: const Size(double.infinity, 0),
                        ),
                      ),
                    ],
                  )
                : const Center(child: Text('No health records available')),
          ],
        ),
      ),
    );
  }

  Widget _buildHealthItem(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFef4444)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label,
                    style: const TextStyle(
                        color: Colors.grey, fontSize: 12)),
                Text(value,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
