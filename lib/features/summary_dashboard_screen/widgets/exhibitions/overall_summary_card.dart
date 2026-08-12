import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class OverallSummaryCard extends StatelessWidget {
  final Overall overall;

  const OverallSummaryCard({
    super.key,
    required this.overall,
  });

  Widget buildTile({
    required String title,
    required num value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(.10),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(.25)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(
            icon,
            color: color,
          ),

          const SizedBox(height: 8),

          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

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

      margin: const EdgeInsets.only(bottom: 20),

      child: Padding(

        padding: const EdgeInsets.all(14),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            const Text(
              "Overall Financial Summary",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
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
                  title: "Revenue\nBilled",
                  value: overall.revenueBilled,
                  icon: Icons.account_balance_wallet,
                  color: Colors.blue,
                ),

                buildTile(
                  title: "Revenue\nCollected",
                  value: overall.revenueCollected,
                  icon: Icons.payments,
                  color: Colors.green,
                ),

                buildTile(
                  title: "Expense\nAgreed",
                  value: overall.expenseAgreed,
                  icon: Icons.request_quote,
                  color: Colors.orange,
                ),

                buildTile(
                  title: "Expense\nRecorded",
                  value: overall.expenseRecorded,
                  icon: Icons.receipt_long,
                  color: Colors.deepOrange,
                ),

                buildTile(
                  title: "Projected\nProfit",
                  value: overall.profitProjected,
                  icon: Icons.trending_up,
                  color: Colors.indigo,
                ),

                buildTile(
                  title: "Actual\nProfit",
                  value: overall.profitActual,
                  icon: Icons.analytics,
                  color: overall.profitActual >= 0
                      ? Colors.green
                      : Colors.red,
                ),

              ],
            ),

          ],

        ),

      ),

    );

  }
}