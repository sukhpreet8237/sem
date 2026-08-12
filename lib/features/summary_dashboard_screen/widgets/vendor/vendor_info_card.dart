import 'package:flutter/material.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/model/vendor_summary_model.dart';

class VendorInfoCard extends StatelessWidget {
  final VendorSummaryInfo vendor;

  const VendorInfoCard({
    super.key,
    required this.vendor,
  });

  Widget infoRow(
      IconData icon,
      String title,
      String value,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 22,
            color: Colors.purple,
          ),

          const SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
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
      margin: const EdgeInsets.only(
        bottom: 16,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                CircleAvatar(
                  child: Icon(
                    Icons.store,
                  ),
                ),

                SizedBox(width: 12),

                Text(
                  "Vendor Information",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            const Divider(),

            infoRow(
              Icons.person,
              "Vendor Name",
              vendor.name,
            ),

            infoRow(
              Icons.category,
              "Category",
              vendor.category,
            ),

            infoRow(
              Icons.phone,
              "Phone",
              vendor.phone,
            ),

            infoRow(
              Icons.email,
              "Email",
              vendor.email,
            ),
          ],
        ),
      ),
    );
  }
}