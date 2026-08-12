import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class ClientTotalsCard extends StatelessWidget {
  final ClientTotals totals;

  const ClientTotalsCard({
    super.key,
    required this.totals,
  });

  Widget buildTile(String title, num value, Color color, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(.12),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(icon,color: color),

          const SizedBox(height:8),

          Text(
            value.toString(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize:20,
            ),
          ),

          const SizedBox(height:4),

          Text(
            title,
            textAlign: TextAlign.center,
          )

        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom:16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Client Summary",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize:18,
                ),
              ),
            ),

            const SizedBox(height:20),

            GridView.count(
              shrinkWrap:true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount:2,
              childAspectRatio:1.4,
              crossAxisSpacing:12,
              mainAxisSpacing:12,
              children: [

                buildTile(
                  "Deal",
                  totals.totalDealAmount,
                  Colors.orange,
                  Icons.payments,
                ),

                buildTile(
                  "Paid",
                  totals.totalPaid,
                  Colors.green,
                  Icons.check_circle,
                ),

                buildTile(
                  "Remaining",
                  totals.totalRemaining,
                  Colors.red,
                  Icons.pending_actions,
                ),

              ],
            )

          ],
        ),
      ),
    );
  }
}