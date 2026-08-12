import 'package:flutter/material.dart';

import '../../model/project_summary_model.dart';

class ProjectNewClientsCard extends StatelessWidget {
  final ProjectNewClients newClients;

  const ProjectNewClientsCard({
    super.key,
    required this.newClients,
  });

  // ============================================================
  // CLIENT CARD
  // ============================================================

  Widget clientCard(
      ProjectNewClient client,
      ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.blue.withOpacity(.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.blue.withOpacity(.15),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================================================
          // CLIENT ICON
          // ====================================================

          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: Colors.blue.withOpacity(.10),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person_add_alt_1_outlined,
              color: Colors.blue,
              size: 21,
            ),
          ),

          const SizedBox(width: 12),

          // ====================================================
          // CLIENT DETAILS
          // ====================================================

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [
                // =================================================
                // NAME
                // =================================================

                Text(
                  client.name.isEmpty
                      ? "Unknown Client"
                      : client.name,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // =================================================
                // COMPANY
                // =================================================

                if (client.company.isNotEmpty) ...[
                  const SizedBox(height: 6),

                  detailRow(
                    icon: Icons.business_outlined,
                    value: client.company,
                  ),
                ],

                // =================================================
                // PHONE
                // =================================================

                if (client.phone.isNotEmpty) ...[
                  const SizedBox(height: 6),

                  detailRow(
                    icon: Icons.phone_outlined,
                    value: client.phone,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // DETAIL ROW
  // ============================================================

  Widget detailRow({
    required IconData icon,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 16,
          color: Colors.blueGrey,
        ),

        const SizedBox(width: 7),

        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
            ),
          ),
        ),
      ],
    );
  }

  // ============================================================
  // BUILD
  // ============================================================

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
            // ==================================================
            // HEADER
            // ==================================================

            Row(
              children: [
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(.10),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.group_add_outlined,
                    color: Colors.blue,
                    size: 22,
                  ),
                ),

                const SizedBox(width: 10),

                const Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        "New Clients",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      SizedBox(height: 2),

                      Text(
                        "Clients added this month",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),

                // =================================================
                // CLIENT COUNT
                // =================================================

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.withOpacity(.10),
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                  child: Text(
                    newClients.count.toString(),
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================================
            // EMPTY
            // ==================================================

            if (newClients.clients.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 24,
                ),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.person_add_disabled_outlined,
                        size: 42,
                        color: Colors.grey,
                      ),

                      SizedBox(height: 10),

                      Text(
                        "No new clients this month",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              )

            // ==================================================
            // CLIENT LIST
            // ==================================================

            else
              ...newClients.clients.map(
                clientCard,
              ),
          ],
        ),
      ),
    );
  }
}