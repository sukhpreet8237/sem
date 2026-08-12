import 'package:flutter/material.dart';

import '../../model/labour_summary_model.dart';

class LabourSummaryTotalsCard extends StatelessWidget {
  final LabourSummaryTotals totals;

  const LabourSummaryTotalsCard({
    super.key,
    required this.totals,
  });

  // ============================================================
  // FORMAT AMOUNT
  // ============================================================

  String formatAmount(num value) {
    final negative = value < 0;
    final absolute = value.abs();

    final formatted = absolute.toStringAsFixed(0);

    return negative
        ? "-₹$formatted"
        : "₹$formatted";
  }

  // ============================================================
  // SUMMARY TILE
  // ============================================================

  Widget buildTile({
    required String title,
    required num value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 14,
        ),
        decoration: BoxDecoration(
          color: color.withOpacity(.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withOpacity(.15),
          ),
        ),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: color,
              size: 23,
            ),

            const SizedBox(height: 8),

            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                formatAmount(value),
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 5),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // SECTION TITLE
  // ============================================================

  Widget sectionTitle({
    required String title,
    required String subtitle,
    required IconData icon,
  }) {
    return Row(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Container(
          width: 36,
          height: 36,
          decoration: BoxDecoration(
            color: Colors.blueGrey.withOpacity(.08),
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            size: 19,
            color: Colors.blueGrey,
          ),
        ),

        const SizedBox(width: 10),

        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 2),

              Text(
                subtitle,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.black54,
                ),
              ),
            ],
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
            // MAIN HEADER
            // ==================================================

            const Row(
              children: [
                Icon(
                  Icons.account_balance_wallet_outlined,
                  color: Colors.indigo,
                ),

                SizedBox(width: 8),

                Text(
                  "Labour Summary",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ==================================================
            // DEAL / EXPENSE SECTION
            // ==================================================

            sectionTitle(
              title: "Labour Deal Summary",
              subtitle:
              "Expense, deal and pending amounts",
              icon: Icons.handshake_outlined,
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                buildTile(
                  title: "Expense",
                  value: totals.expenseAmount,
                  icon: Icons.receipt_long_outlined,
                  color: Colors.orange,
                ),

                const SizedBox(width: 7),

                buildTile(
                  title: "Deal",
                  value: totals.dealAmount,
                  icon: Icons.handshake_outlined,
                  color: Colors.green,
                ),

                const SizedBox(width: 7),

                buildTile(
                  title: "Pending",
                  value: totals.pendingAmount,
                  icon: Icons.pending_actions,
                  color: Colors.red,
                ),
              ],
            ),

            const SizedBox(height: 22),

            const Divider(),

            const SizedBox(height: 16),

            // ==================================================
            // STALL AGREEMENT SECTION
            // ==================================================

            sectionTitle(
              title: "Stall Agreement Summary",
              subtitle:
              "Agreement, paid and remaining amounts",
              icon: Icons.storefront_outlined,
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                buildTile(
                  title: "Agreement",
                  value:
                  totals.totalAgreementAmount,
                  icon: Icons.description_outlined,
                  color: Colors.blue,
                ),

                const SizedBox(width: 7),

                buildTile(
                  title: "Paid",
                  value: totals.totalPaid,
                  icon: Icons.payments_outlined,
                  color: Colors.green,
                ),

                const SizedBox(width: 7),

                buildTile(
                  title: "Remaining",
                  value: totals.totalRemaining,
                  icon: Icons.pending_actions_outlined,
                  color: Colors.red,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}