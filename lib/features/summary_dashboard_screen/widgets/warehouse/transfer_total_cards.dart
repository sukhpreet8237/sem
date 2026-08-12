import 'package:flutter/material.dart';

import '../../model/warehouse_summary_model.dart';

class TransferTotalsCard extends StatelessWidget {
  final TransferTotals totals;

  const TransferTotalsCard({
    super.key,
    required this.totals,
  });

  Widget buildTile({
    required String title,
    required num value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(.2)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color),
            const SizedBox(height: 8),
            Text(
              value.toString(),
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 4),
            Text(title),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Transfer Summary",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            Row(
              children: [

                buildTile(
                  title: "Transferred Out",
                  value: totals.totalTransferredOut,
                  icon: Icons.arrow_upward,
                  color: Colors.red,
                ),

                const SizedBox(width: 12),

                buildTile(
                  title: "Transferred In",
                  value: totals.totalTransferredIn,
                  icon: Icons.arrow_downward,
                  color: Colors.green,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}