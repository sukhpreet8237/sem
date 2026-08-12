import 'package:flutter/material.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/model/transporter_summary_model.dart';

class TransporterSummaryTotalsCard extends StatelessWidget {
  final TransporterSummaryTotals totals;

  const TransporterSummaryTotalsCard({
    super.key,
    required this.totals,
  });

  Widget buildTile(
      String title,
      num value,
      IconData icon,
      Color color,
      ) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(.10),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: color,
          ),

          const SizedBox(height: 8),

          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value.toString(),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13,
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
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Overall Summary",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,

              // Prevent the overflow issue we had earlier.
              childAspectRatio: 1.25,

              children: [
                buildTile(
                  "Deal Amount",
                  totals.dealAmount,
                  Icons.handshake,
                  Colors.orange,
                ),

                buildTile(
                  "Recorded Amount",
                  totals.recordedAmount,
                  Icons.payments,
                  Colors.green,
                ),

                buildTile(
                  "Pending Amount",
                  totals.pendingAmount,
                  Icons.pending_actions,
                  Colors.red,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}