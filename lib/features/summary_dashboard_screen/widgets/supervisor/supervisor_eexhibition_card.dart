import 'package:flutter/material.dart';

import '../../model/supervisor_summary_model.dart' show SupervisorExhibition;

class SupervisorExhibitionCard extends StatelessWidget {
  final SupervisorExhibition exhibition;

  const SupervisorExhibitionCard({
    super.key,
    required this.exhibition,
  });

  Widget amountRow(
      String title,
      num value,
      IconData icon,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: Colors.blueGrey,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
              ),
            ),
          ),

          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget sectionTitle(
      String title,
      IconData icon,
      ) {
    return Row(
      children: [
        Icon(
          icon,
          size: 20,
        ),

        const SizedBox(width: 8),

        Text(
          title,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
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

            // ============================================
            // EXHIBITION NAME
            // ============================================

            Row(
              children: [
                const CircleAvatar(
                  child: Icon(
                    Icons.event,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Text(
                    exhibition.exhibitionName.isEmpty
                        ? "Unknown Exhibition"
                        : exhibition.exhibitionName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const Divider(height: 28),

            // ============================================
            // AMOUNT INFORMATION
            // ============================================

            amountRow(
              "Expense",
              exhibition.expenseAmount,
              Icons.receipt_long,
            ),

            amountRow(
              "Recorded Amount",
              exhibition.dealAmount,
              Icons.payments,
            ),

            amountRow(
              "Pending Amount",
              exhibition.pendingAmount,
              Icons.pending_actions,
            ),

            const SizedBox(height: 20),

            // ============================================
            // PURPOSES
            // ============================================

            sectionTitle(
              "Purpose Breakdown",
              Icons.list_alt,
            ),

            const SizedBox(height: 8),

            if (exhibition.purposes.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 8,
                ),
                child: Text(
                  "No purposes available",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              )
            else
              ...exhibition.purposes.map(
                    (purpose) {
                  return ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,

                    leading: const Icon(
                      Icons.circle,
                      size: 8,
                    ),

                    title: Text(
                      purpose.purpose.isEmpty
                          ? "Other"
                          : purpose.purpose,
                    ),

                    trailing: Text(
                      purpose.amount.toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),

            const SizedBox(height: 16),

            // ============================================
            // EXPENSE PURPOSES
            // ============================================

            sectionTitle(
              "Expense Purpose Breakdown",
              Icons.receipt,
            ),

            const SizedBox(height: 8),

            if (exhibition.expensePurposes.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 8,
                ),
                child: Text(
                  "No expense purposes available",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              )
            else
              ...exhibition.expensePurposes.map(
                    (purpose) {
                  return ListTile(
                    dense: true,
                    contentPadding: EdgeInsets.zero,

                    leading: const Icon(
                      Icons.circle,
                      size: 8,
                    ),

                    title: Text(
                      purpose.purpose.isEmpty
                          ? "Other"
                          : purpose.purpose,
                    ),

                    trailing: Text(
                      purpose.amount.toString(),
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                },
              ),
          ],
        ),
      ),
    );
  }
}