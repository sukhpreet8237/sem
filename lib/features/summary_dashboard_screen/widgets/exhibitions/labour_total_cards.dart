import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class LabourTotalsCard extends StatelessWidget {
  final LabourTotals totals;

  const LabourTotalsCard({
    super.key,
    required this.totals,
  });

  Widget tile(String title, num value, Color color) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(title),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Labour Summary",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 20),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 3,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.0,
              children: [

                tile(
                  "Deal",
                  totals.dealAmount,
                  Colors.orange,
                ),

                tile(
                  "Recorded",
                  totals.expenseAmount,
                  Colors.green,
                ),

                tile(
                  "Pending",
                  totals.pendingAmount,
                  Colors.red,
                ),

              ],
            )

          ],
        ),
      ),
    );
  }
}