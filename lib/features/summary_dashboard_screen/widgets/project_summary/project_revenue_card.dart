import 'package:flutter/material.dart';

import '../../model/project_summary_model.dart';

class ProjectRevenueCard extends StatelessWidget {
  final ProjectRevenue revenue;

  const ProjectRevenueCard({
    super.key,
    required this.revenue,
  });

  // ============================================================
  // FORMAT AMOUNT
  // ============================================================

  String formatAmount(num value) {
    final negative = value < 0;
    final absolute = value.abs();

    final text = absolute.toStringAsFixed(0);

    return negative ? "-₹$text" : "₹$text";
  }

  // ============================================================
  // FORMAT DATE
  // ============================================================

  String formatDate(String value) {
    if (value.isEmpty) {
      return "-";
    }

    try {
      final date = DateTime.parse(value).toLocal();

      return "${date.day.toString().padLeft(2, '0')}/"
          "${date.month.toString().padLeft(2, '0')}/"
          "${date.year}";
    } catch (_) {
      return value;
    }
  }

  // ============================================================
  // PAYMENT FIELD NAME
  // ============================================================

  String paymentFieldName(String field) {
    if (field.isEmpty) {
      return "Payment";
    }

    switch (field) {
      case "advance_payment":
        return "Advance Payment";

      case "received_payment":
        return "Received Payment";

      case "deal_amount":
        return "Deal Amount";

      default:
        return field
            .replaceAll("_", " ")
            .split(" ")
            .map(
              (word) => word.isEmpty
              ? ""
              : "${word[0].toUpperCase()}${word.substring(1)}",
        )
            .join(" ");
    }
  }

  // ============================================================
  // SUMMARY TILE
  // ============================================================

  Widget summaryTile({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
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
          children: [
            Icon(
              icon,
              color: color,
              size: 25,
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

            const SizedBox(height: 4),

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
      ),
    );
  }

  // ============================================================
  // DETAIL ROW
  // ============================================================

  Widget detailRow({
    required IconData icon,
    required String text,
  }) {
    if (text.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(
        top: 6,
      ),
      child: Row(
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
              text,
              style: const TextStyle(
                fontSize: 12,
                color: Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // PAYMENT CARD
  // ============================================================

  Widget paymentCard(
      ProjectPayment payment,
      ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.green.withOpacity(.15),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================================================
          // CLIENT + AMOUNT
          // ====================================================

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(.10),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.currency_rupee,
                  size: 20,
                  color: Colors.green,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      payment.clientName.isEmpty
                          ? "Unknown Client"
                          : payment.clientName,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    if (payment.companyName.isNotEmpty) ...[
                      const SizedBox(height: 3),

                      Text(
                        payment.companyName,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.black54,
                        ),
                      ),
                    ],
                  ],
                ),
              ),

              const SizedBox(width: 8),

              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  formatAmount(payment.amount),
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // ====================================================
          // EXHIBITION
          // ====================================================

          detailRow(
            icon: Icons.event_outlined,
            text: payment.exhibitionName,
          ),

          // ====================================================
          // PAYMENT TYPE
          // ====================================================

          detailRow(
            icon: Icons.payments_outlined,
            text: paymentFieldName(
              payment.field,
            ),
          ),

          // ====================================================
          // DATE
          // ====================================================

          detailRow(
            icon: Icons.calendar_today_outlined,
            text: formatDate(
              payment.date,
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
                  Icons.trending_up,
                  color: Colors.green,
                ),

                SizedBox(width: 8),

                Text(
                  "Revenue & Payments",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================================
            // SUMMARY
            // ==================================================

            Row(
              children: [
                summaryTile(
                  title: "Collected",
                  value: formatAmount(
                    revenue.collected,
                  ),
                  icon:
                  Icons.account_balance_wallet_outlined,
                  color: Colors.green,
                ),

                const SizedBox(width: 10),

                summaryTile(
                  title: "Payments",
                  value:
                  revenue.paymentCount.toString(),
                  icon: Icons.receipt_long_outlined,
                  color: Colors.blue,
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ==================================================
            // PAYMENT HISTORY HEADER
            // ==================================================

            Row(
              children: [
                const Expanded(
                  child: Text(
                    "Payment History",
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color:
                    Colors.green.withOpacity(.10),
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                  child: Text(
                    "${revenue.payments.length}",
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // ==================================================
            // NO PAYMENTS
            // ==================================================

            if (revenue.payments.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 24,
                ),
                child: Center(
                  child: Column(
                    children: [
                      Icon(
                        Icons.payments_outlined,
                        size: 42,
                        color: Colors.grey,
                      ),

                      SizedBox(height: 10),

                      Text(
                        "No payments recorded this month",
                        style: TextStyle(
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              )

            // ==================================================
            // PAYMENT LIST
            // ==================================================

            else
              ...revenue.payments.map(
                paymentCard,
              ),
          ],
        ),
      ),
    );
  }
}