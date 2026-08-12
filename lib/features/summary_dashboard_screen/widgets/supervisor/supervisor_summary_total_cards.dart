import 'package:flutter/material.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/model/supervisor_summary_model.dart';

class SupervisorSummaryTotalsCard extends StatelessWidget {
  final SupervisorSummaryTotals totals;

  const SupervisorSummaryTotalsCard({
    super.key,
    required this.totals,
  });

  // ============================================================
  // SUMMARY TILE
  // ============================================================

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
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Supervisor Summary",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            GridView.count(
              shrinkWrap: true,
              physics:
              const NeverScrollableScrollPhysics(),

              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,

              childAspectRatio: 1.20,

              children: [
                // ============================================
                // EXPENSE AMOUNT
                // ============================================

                buildTile(
                  "Expense Amount",
                  totals.expenseAmount,
                  Icons.receipt_long,
                  Colors.orange,
                ),

                // ============================================
                // DEAL AMOUNT
                // ============================================

                buildTile(
                  "Deal Amount",
                  totals.dealAmount,
                  Icons.handshake_outlined,
                  Colors.green,
                ),

                // ============================================
                // PENDING AMOUNT
                // ============================================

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