import 'package:flutter/material.dart';

import '../../model/labour_summary_model.dart';

class LabourExhibitionCard extends StatelessWidget {
  final LabourExhibitionSummary exhibition;

  const LabourExhibitionCard({
    super.key,
    required this.exhibition,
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
  // FORMAT NUMBER
  // ============================================================

  String formatNumber(num value) {
    if (value % 1 == 0) {
      return value.toInt().toString();
    }

    return value.toStringAsFixed(2);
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
  // SUMMARY TILE
  // ============================================================

  Widget summaryTile({
    required String title,
    required num value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 12,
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
              size: 22,
            ),

            const SizedBox(height: 7),

            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                formatAmount(value),
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 4),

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
  // PURPOSE ROW
  // ============================================================

  Widget purposeRow(
      LabourPurpose purpose,
      ) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 7,
      ),
      child: Row(
        children: [
          const Icon(
            Icons.circle,
            size: 6,
            color: Colors.blueGrey,
          ),

          const SizedBox(width: 8),

          Expanded(
            child: Text(
              purpose.purpose.isEmpty
                  ? "Other"
                  : purpose.purpose,
              style: const TextStyle(
                fontSize: 13,
              ),
            ),
          ),

          Text(
            formatAmount(purpose.amount),
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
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
    required String title,
    required String value,
    IconData? icon,
  }) {
    if (value.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(
        top: 7,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (icon != null) ...[
            Icon(
              icon,
              size: 16,
              color: Colors.blueGrey,
            ),

            const SizedBox(width: 7),
          ],

          Text(
            "$title: ",
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
            ),
          ),

          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // STALL
  // ============================================================

  Widget stallCard(
      LabourSummaryStall stall,
      ) {
    final type = stall.stallType.toUpperCase();

    final bool isWages = type == "WAGES";
    final bool isTender = type == "TENDER";

    final Color typeColor =
    isWages ? Colors.blue : Colors.purple;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: typeColor.withOpacity(.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: typeColor.withOpacity(.15),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================================================
          // STALL HEADER
          // ====================================================

          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: typeColor.withOpacity(.10),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  Icons.storefront_outlined,
                  color: typeColor,
                  size: 20,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      stall.stallName.isEmpty
                          ? "Stall ${stall.stallNo}"
                          : stall.stallName,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    if (stall.stallNo.isNotEmpty)
                      Padding(
                        padding:
                        const EdgeInsets.only(top: 2),
                        child: Text(
                          "Stall No: ${stall.stallNo}",
                          style: const TextStyle(
                            fontSize: 11,
                            color: Colors.black54,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              if (stall.stallType.isNotEmpty)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: typeColor.withOpacity(.10),
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                  child: Text(
                    stall.stallType.toUpperCase(),
                    style: TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: typeColor,
                    ),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 10),

          // ====================================================
          // BASIC DETAILS
          // ====================================================

          detailRow(
            title: "Size",
            value: stall.stallSize,
            icon: Icons.straighten_outlined,
          ),

          detailRow(
            title: "Person",
            value: stall.personName,
            icon: Icons.person_outline,
          ),

          // ====================================================
          // WAGES DETAILS
          // ====================================================

          if (isWages) ...[
            detailRow(
              title: "Wage Days",
              value: formatNumber(
                stall.wageDays,
              ),
              icon: Icons.calendar_today_outlined,
            ),

            detailRow(
              title: "Rate",
              value: formatAmount(
                stall.rate,
              ),
              icon: Icons.currency_rupee,
            ),
          ],

          // ====================================================
          // TENDER DETAILS
          // ====================================================

          if (isTender) ...[
            detailRow(
              title: "PMS",
              value: formatNumber(
                stall.pms,
              ),
              icon: Icons.square_foot_outlined,
            ),

            detailRow(
              title: "Rate",
              value: formatAmount(
                stall.rate,
              ),
              icon: Icons.currency_rupee,
            ),
          ],

          // ====================================================
          // FALLBACK FOR OTHER TYPE
          // ====================================================

          if (!isWages && !isTender) ...[
            if (stall.wageDays != 0)
              detailRow(
                title: "Wage Days",
                value: formatNumber(
                  stall.wageDays,
                ),
              ),

            if (stall.pms != 0)
              detailRow(
                title: "PMS",
                value: formatNumber(
                  stall.pms,
                ),
              ),

            if (stall.rate != 0)
              detailRow(
                title: "Rate",
                value: formatAmount(
                  stall.rate,
                ),
              ),
          ],

          if (stall.remarks.isNotEmpty)
            detailRow(
              title: "Remarks",
              value: stall.remarks,
              icon: Icons.notes_outlined,
            ),

          const SizedBox(height: 14),

          const Divider(),

          const SizedBox(height: 8),

          // ====================================================
          // STALL PAYMENT SUMMARY
          // ====================================================

          const Text(
            "Agreement Summary",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Row(
            children: [
              summaryTile(
                title: "Agreement",
                value: stall.agreementAmount,
                icon: Icons.handshake_outlined,
                color: Colors.blue,
              ),

              const SizedBox(width: 7),

              summaryTile(
                title: "Paid",
                value: stall.paidAmount,
                icon: Icons.payments_outlined,
                color: Colors.green,
              ),

              const SizedBox(width: 7),

              summaryTile(
                title: "Remaining",
                value: stall.remainingAmount,
                icon: Icons.pending_actions_outlined,
                color: Colors.red,
              ),
            ],
          ),

          // ====================================================
          // HISTORY
          // ====================================================

          if (stall.historyDates.isNotEmpty) ...[
            const SizedBox(height: 14),

            const Text(
              "Payment History",
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.black54,
              ),
            ),

            const SizedBox(height: 4),

            ...stall.historyDates.map(
                  (date) => Padding(
                padding: const EdgeInsets.only(
                  top: 5,
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.history,
                      size: 15,
                      color: Colors.blueGrey,
                    ),

                    const SizedBox(width: 6),

                    Text(
                      formatDate(date),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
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
            // EXHIBITION
            // ==================================================

            Row(
              children: [
                const CircleAvatar(
                  child: Icon(
                    Icons.event_outlined,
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

            const SizedBox(height: 16),

            // ==================================================
            // LABOUR DEAL SUMMARY
            // ==================================================

            const Text(
              "Labour Deal Summary",
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [
                summaryTile(
                  title: "Expense",
                  value: exhibition.expenseAmount,
                  icon: Icons.receipt_long_outlined,
                  color: Colors.orange,
                ),

                const SizedBox(width: 7),

                summaryTile(
                  title: "Deal",
                  value: exhibition.dealAmount,
                  icon: Icons.handshake_outlined,
                  color: Colors.green,
                ),

                const SizedBox(width: 7),

                summaryTile(
                  title: "Pending",
                  value: exhibition.pendingAmount,
                  icon: Icons.pending_actions,
                  color: Colors.red,
                ),
              ],
            ),

            // ==================================================
            // PURPOSES
            // ==================================================

            if (exhibition.purposes.isNotEmpty) ...[
              const SizedBox(height: 18),

              const Text(
                "Deal Purpose Breakdown",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              ...exhibition.purposes.map(
                purposeRow,
              ),
            ],

            // ==================================================
            // EXPENSE PURPOSES
            // ==================================================

            if (exhibition.expensePurposes.isNotEmpty) ...[
              const SizedBox(height: 18),

              const Text(
                "Expense Purpose Breakdown",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),

              ...exhibition.expensePurposes.map(
                purposeRow,
              ),
            ],

            const SizedBox(height: 20),

            const Divider(),

            const SizedBox(height: 12),

            // ==================================================
            // STALL AGREEMENT TOTALS
            // ==================================================

            Row(
              children: [
                const Expanded(
                  child: Text(
                    "Stall Agreements",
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
                    color: Colors.indigo.withOpacity(.10),
                    borderRadius:
                    BorderRadius.circular(20),
                  ),
                  child: Text(
                    "${exhibition.stalls.length}",
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(
              children: [
                summaryTile(
                  title: "Agreement",
                  value:
                  exhibition.totalAgreementAmount,
                  icon: Icons.description_outlined,
                  color: Colors.blue,
                ),

                const SizedBox(width: 7),

                summaryTile(
                  title: "Paid",
                  value: exhibition.totalPaid,
                  icon: Icons.payments_outlined,
                  color: Colors.green,
                ),

                const SizedBox(width: 7),

                summaryTile(
                  title: "Remaining",
                  value: exhibition.totalRemaining,
                  icon: Icons.pending_actions_outlined,
                  color: Colors.red,
                ),
              ],
            ),

            const SizedBox(height: 16),

            // ==================================================
            // STALL LIST
            // ==================================================

            if (exhibition.stalls.isEmpty)
              const Padding(
                padding: EdgeInsets.symmetric(
                  vertical: 20,
                ),
                child: Center(
                  child: Text(
                    "No stall agreements available",
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ),
              )
            else
              ...exhibition.stalls.map(
                stallCard,
              ),
          ],
        ),
      ),
    );
  }
}