import 'package:flutter/material.dart';

import '../../model/project_summary_model.dart';

class ProjectFinancialOverviewCard extends StatelessWidget {
  final ProjectRevenue revenue;
  final ProjectExpenses expenses;
  final ProjectProfit profit;

  const ProjectFinancialOverviewCard({
    super.key,
    required this.revenue,
    required this.expenses,
    required this.profit,
  });

  // ============================================================
  // FORMAT AMOUNT
  // ============================================================

  String formatAmount(num value) {
    final negative = value < 0;
    final absoluteValue = value.abs();

    final formatted = absoluteValue.toStringAsFixed(0);

    return negative
        ? "-₹$formatted"
        : "₹$formatted";
  }

  // ============================================================
  // FINANCIAL TILE
  // ============================================================

  Widget financialTile({
    required String title,
    required num value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: color.withOpacity(.15),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // ====================================================
          // ICON
          // ====================================================

          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: color.withOpacity(.12),
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: color,
              size: 22,
            ),
          ),

          const SizedBox(height: 10),

          // ====================================================
          // VALUE
          // ====================================================

          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              formatAmount(value),
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 5),

          // ====================================================
          // TITLE
          // ====================================================

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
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
    // Backend already gives actual profit.
    final actualProfit = profit.actual;

    final bool isProfit = actualProfit >= 0;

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

            const Row(
              children: [
                Icon(
                  Icons.account_balance_outlined,
                  color: Colors.indigo,
                ),

                SizedBox(width: 8),

                Text(
                  "Financial Overview",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================================
            // FIRST ROW
            // ==================================================

            Row(
              children: [
                Expanded(
                  child: financialTile(
                    title: "Revenue Collected",
                    value: revenue.collected,
                    icon:
                    Icons.account_balance_wallet_outlined,
                    color: Colors.green,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: financialTile(
                    title: "Expenses Recorded",
                    value: expenses.recorded,
                    icon: Icons.receipt_long_outlined,
                    color: Colors.orange,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // ==================================================
            // SECOND ROW
            // ==================================================

            Row(
              children: [
                Expanded(
                  child: financialTile(
                    title: "Expenses Paid",
                    value: expenses.paid,
                    icon: Icons.payments_outlined,
                    color: Colors.blue,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: financialTile(
                    title: isProfit
                        ? "Actual Profit"
                        : "Actual Loss",
                    value: actualProfit,
                    icon: isProfit
                        ? Icons.trending_up
                        : Icons.trending_down,
                    color: isProfit
                        ? Colors.green
                        : Colors.red,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================================
            // PROFIT / LOSS STATUS
            // ==================================================

            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: (isProfit
                    ? Colors.green
                    : Colors.red)
                    .withOpacity(.07),
                borderRadius:
                BorderRadius.circular(12),
                border: Border.all(
                  color: (isProfit
                      ? Colors.green
                      : Colors.red)
                      .withOpacity(.15),
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: (isProfit
                          ? Colors.green
                          : Colors.red)
                          .withOpacity(.12),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      isProfit
                          ? Icons.trending_up
                          : Icons.trending_down,
                      color: isProfit
                          ? Colors.green
                          : Colors.red,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: [
                        Text(
                          isProfit
                              ? "Project is in Profit"
                              : "Project is in Loss",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight:
                            FontWeight.bold,
                            color: isProfit
                                ? Colors.green
                                : Colors.red,
                          ),
                        ),

                        const SizedBox(height: 3),

                        Text(
                          "Actual: ${formatAmount(actualProfit)}",
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black54,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}