
import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class SupervisorTotalsCard extends StatelessWidget {
  final SupervisorTotals totals;

  const SupervisorTotalsCard({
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
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(icon, color: color),

          const SizedBox(height: 8),

          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            textAlign: TextAlign.center,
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
          children: [

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Supervisor Summary",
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
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.1,
              children: [

                buildTile(
                  "Expense",
                  totals.expenseAmount,
                  Icons.money_off,
                  Colors.blue,
                ),

                buildTile(
                  "Deal",
                  totals.dealAmount,
                  Icons.payments,
                  Colors.orange,
                ),

                buildTile(
                  "Pending",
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