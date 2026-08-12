import 'package:flutter/material.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/model/client_summary_model.dart';

class ClientExhibitionCard extends StatelessWidget {
  final ClientExhibitionSummary exhibition;

  const ClientExhibitionCard({
    super.key,
    required this.exhibition,
  });

  String formatAmount(num value) {
    return "₹${value.toStringAsFixed(0)}";
  }

  Widget amountRow({
    required String title,
    required num value,
    required IconData icon,
    Color? color,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 6,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            size: 20,
            color: color ?? Colors.blueGrey,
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

          const SizedBox(width: 10),

          Flexible(
            child: Text(
              formatAmount(value),
              textAlign: TextAlign.end,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget profitCard({
    required String title,
    required num amount,
    required num percentage,
  }) {
    final bool isPositive = amount >= 0;

    final Color color = isPositive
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
              isPositive
                  ? Icons.trending_up
                  : Icons.trending_down,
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
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                ),

                const SizedBox(height: 4),

                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    formatAmount(amount),
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: 8),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 9,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: color.withOpacity(.12),
              borderRadius:
              BorderRadius.circular(20),
            ),
            child: Text(
              "${percentage.toStringAsFixed(2)}%",
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.bold,
                color: color,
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
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            // ==========================================
            // EXHIBITION HEADER
            // ==========================================

            Row(
              children: [
                const CircleAvatar(
                  child: Icon(
                    Icons.festival,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Exhibition",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 2),

                      Text(
                        exhibition.exhibitionName.isEmpty
                            ? "Unknown Exhibition"
                            : exhibition.exhibitionName,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold,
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

            // ==========================================
            // REVENUE
            // ==========================================

            const Text(
              "Revenue",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            amountRow(
              title: "Revenue Billed",
              value: exhibition.revenueBilled,
              icon: Icons.receipt_long,
              color: Colors.blue,
            ),

            amountRow(
              title: "Revenue Collected",
              value: exhibition.revenueCollected,
              icon: Icons.account_balance_wallet,
              color: Colors.green,
            ),

            const SizedBox(height: 14),

            // ==========================================
            // EXPENSES
            // ==========================================

            const Text(
              "Exhibition Expenses",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

            amountRow(
              title: "Expense Agreed",
              value:
              exhibition.exhibitionExpenseAgreed,
              icon: Icons.handshake,
              color: Colors.orange,
            ),

            amountRow(
              title: "Expense Recorded",
              value:
              exhibition.exhibitionExpenseRecorded,
              icon: Icons.payments,
              color: Colors.deepOrange,
            ),

            const SizedBox(height: 16),

            // ==========================================
            // PROFIT
            // ==========================================

            const Text(
              "Profit",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            profitCard(
              title: "Actual Profit",
              amount: exhibition.profitActual,
              percentage:
              exhibition.profitActualPercent,
            ),

            profitCard(
              title: "Projected Profit",
              amount: exhibition.profitProjected,
              percentage:
              exhibition.profitProjectedPercent,
            ),
          ],
        ),
      ),
    );
  }
}