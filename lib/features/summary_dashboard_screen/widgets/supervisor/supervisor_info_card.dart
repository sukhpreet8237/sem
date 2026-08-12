import 'package:flutter/material.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/model/supervisor_summary_model.dart';

class SupervisorInfoCard extends StatelessWidget {
  final SupervisorSummaryInfo supervisor;

  const SupervisorInfoCard({
    super.key,
    required this.supervisor,
  });

  Widget infoRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 22,
            color: Colors.blue,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 3),

                Text(
                  value.isEmpty ? "-" : value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Supervisor Information",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            infoRow(
              Icons.person,
              "Name",
              supervisor.name,
            ),

            infoRow(
              Icons.phone,
              "Mobile Number",
              supervisor.mobileNumber,
            ),

            infoRow(
              Icons.email,
              "Email",
              supervisor.gmail,
            ),
          ],
        ),
      ),
    );
  }
}