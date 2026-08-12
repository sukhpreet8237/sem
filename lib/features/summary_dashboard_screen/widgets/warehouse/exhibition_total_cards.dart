import 'package:flutter/material.dart';
import '../../model/warehouse_summary_model.dart';

class ExhibitionTotalsCard extends StatelessWidget {
  final ExhibitionTotals totals;

  const ExhibitionTotalsCard({
    super.key,
    required this.totals,
  });

  Widget buildTile({
    required String title,
    required num value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: color.withOpacity(.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withOpacity(.25)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color),
          const SizedBox(height: 8),
          Text(
            value.toString(),
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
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
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Exhibition Summary",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 16),

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.3,
              children: [

                buildTile(
                  title: "Total Sent",
                  value: totals.totalSent,
                  icon: Icons.outbox,
                  color: Colors.blue,
                ),

                buildTile(
                  title: "Returned",
                  value: totals.totalReturned,
                  icon: Icons.assignment_return,
                  color: Colors.green,
                ),

                buildTile(
                  title: "Lost",
                  value: totals.totalLost,
                  icon: Icons.remove_circle,
                  color: Colors.red,
                ),

                buildTile(
                  title: "Dead",
                  value: totals.totalDead,
                  icon: Icons.cancel,
                  color: Colors.grey,
                ),

                buildTile(
                  title: "Pending",
                  value: totals.stillPending,
                  icon: Icons.hourglass_bottom,
                  color: Colors.orange,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}