import 'package:flutter/material.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/model/vendor_summary_model.dart';

class VendorExhibitionCard extends StatelessWidget {
  final VendorExhibition exhibition;

  const VendorExhibitionCard({
    super.key,
    required this.exhibition,
  });

  Widget amountRow(
      String title,
      num value,
      IconData icon,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 6,
      ),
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
            // ==========================================
            // EXHIBITION NAME
            // ==========================================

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

            // ==========================================
            // FINANCIAL INFORMATION
            // ==========================================

            amountRow(
              "Total Amount",
              exhibition.totalAmount,
              Icons.receipt_long,
            ),

            amountRow(
              "Paid Amount",
              exhibition.paidAmount,
              Icons.check_circle,
            ),

            amountRow(
              "Pending Amount",
              exhibition.pendingAmount,
              Icons.pending_actions,
            ),

            const SizedBox(height: 18),

            // ==========================================
            // PURPOSE BREAKDOWN
            // ==========================================

            const Row(
              children: [
                Icon(
                  Icons.list_alt,
                  size: 20,
                ),

                SizedBox(width: 8),

                Text(
                  "Purpose Breakdown",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 8),

            // ==========================================
            // EMPTY PURPOSES
            // ==========================================

            if (exhibition.purposes.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 10,
                ),
                child: Text(
                  "No purposes available",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              )

            // ==========================================
            // PURPOSE LIST
            // ==========================================

            else
              ...exhibition.purposes.map(
                    (purpose) {
                  return ListTile(
                    dense: true,
                    contentPadding:
                    EdgeInsets.zero,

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
                        fontWeight:
                        FontWeight.bold,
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