import 'package:flutter/material.dart';
import '../../model/client_summary_model.dart';

class ClientTotalsCard extends StatelessWidget {
  final ClientProfitTotals totals;

  const ClientTotalsCard({
    super.key,
    required this.totals,
  });

  // ============================================================
  // MONEY FORMAT
  // ============================================================

  String formatAmount(num value) {
    return "₹${value.toStringAsFixed(0)}";
  }

  // ============================================================
  // SUMMARY TILE
  // ============================================================

  Widget buildTile({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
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
            size: 26,
          ),

          const SizedBox(height: 8),

          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 6),

          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PROFIT ROW
  // ============================================================

  Widget profitRow({
    required String title,
    required num amount,
    required num percentage,
    required IconData icon,
  }) {
    final isProfit = amount >= 0;

    final color = isProfit
        ? Colors.green
        : Colors.red;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(.25),
        ),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor:
            color.withOpacity(.12),
            child: Icon(
              icon,
              color: color,
            ),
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
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  formatAmount(amount),
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 10,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: color.withOpacity(.12),
              borderRadius:
              BorderRadius.circular(20),
            ),
            child: Text(
              "${percentage.toStringAsFixed(2)}%",
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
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
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.analytics,
                  color: Colors.blue,
                ),

                SizedBox(width: 8),

                Text(
                  "Financial Summary",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================================
            // REVENUE + EXPENSE GRID
            // ==================================================

            GridView.count(
              shrinkWrap: true,
              physics:
              const NeverScrollableScrollPhysics(),

              crossAxisCount: 2,

              crossAxisSpacing: 12,
              mainAxisSpacing: 12,

              // More vertical room prevents RenderFlex overflow.
              childAspectRatio: 1.15,

              children: [
                buildTile(
                  title: "Revenue Billed",
                  value: formatAmount(
                    totals.revenueBilled,
                  ),
                  icon: Icons.receipt_long,
                  color: Colors.blue,
                ),

                buildTile(
                  title: "Revenue Collected",
                  value: formatAmount(
                    totals.revenueCollected,
                  ),
                  icon: Icons.account_balance_wallet,
                  color: Colors.green,
                ),

                buildTile(
                  title: "Expense Agreed",
                  value: formatAmount(
                    totals.exhibitionExpenseAgreed,
                  ),
                  icon: Icons.handshake,
                  color: Colors.orange,
                ),

                buildTile(
                  title: "Expense Recorded",
                  value: formatAmount(
                    totals.exhibitionExpenseRecorded,
                  ),
                  icon: Icons.payments,
                  color: Colors.deepOrange,
                ),
              ],
            ),

            const SizedBox(height: 20),

            const Text(
              "Profit",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            // ==================================================
            // ACTUAL PROFIT
            // ==================================================

            profitRow(
              title: "Actual Profit",
              amount: totals.profitActual,
              percentage:
              totals.profitActualPercent,
              icon: totals.profitActual >= 0
                  ? Icons.trending_up
                  : Icons.trending_down,
            ),

            // ==================================================
            // PROJECTED PROFIT
            // ==================================================

            profitRow(
              title: "Projected Profit",
              amount: totals.profitProjected,
              percentage:
              totals.profitProjectedPercent,
              icon: totals.profitProjected >= 0
                  ? Icons.trending_up
                  : Icons.trending_down,
            ),
          ],
        ),
      ),
    );
  }
}