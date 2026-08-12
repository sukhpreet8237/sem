import 'package:flutter/material.dart';

import '../../model/client_summary_model.dart' show ClientSummaryInfo;

class ClientInfoCard extends StatelessWidget {
  final ClientSummaryInfo client;

  const ClientInfoCard({
    super.key,
    required this.client,
  });

  Widget infoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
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
      margin: const EdgeInsets.only(
        bottom: 16,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ============================================
            // HEADER
            // ============================================

            Row(
              children: [
                const CircleAvatar(
                  backgroundColor: Colors.blue,
                  child: Icon(
                    Icons.person,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Client Information",
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 3),

                      Text(
                        client.name.isEmpty
                            ? "Unknown Client"
                            : client.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const Divider(
              height: 28,
            ),

            // ============================================
            // CLIENT NAME
            // ============================================

            infoRow(
              icon: Icons.person_outline,
              title: "Client Name",
              value: client.name,
            ),

            // ============================================
            // COMPANY
            // ============================================

            infoRow(
              icon: Icons.business,
              title: "Company",
              value: client.company,
            ),

            // ============================================
            // PHONE
            // ============================================

            infoRow(
              icon: Icons.phone,
              title: "Phone",
              value: client.phone,
            ),
          ],
        ),
      ),
    );
  }
}