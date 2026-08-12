import 'package:flutter/material.dart';

import '../../model/incoming_challan_summary_model.dart';

class IncomingChallanTotalsCard extends StatelessWidget {
  final IncomingChallanTotals totals;

  const IncomingChallanTotalsCard({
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
        color: color.withOpacity(.10),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: color.withOpacity(.20),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 27,
            color: color,
          ),

          const SizedBox(height: 8),

          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              value.toString(),
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 5),

          Text(
            title,
            textAlign: TextAlign.center,
            maxLines: 2,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w500,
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
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ==================================================
            // TITLE
            // ==================================================

            const Row(
              children: [
                Icon(
                  Icons.summarize,
                  color: Colors.blue,
                ),

                SizedBox(width: 8),

                Text(
                  "Incoming Challan Summary",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            // ==================================================
            // TOTALS GRID
            // ==================================================

            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),

              crossAxisCount: 2,

              crossAxisSpacing: 12,
              mainAxisSpacing: 12,

              childAspectRatio: 1.25,

              children: [
                // 1. TOTAL CHALLANS

                buildTile(
                  title: "Total Challans",
                  value: totals.totalChallans,
                  icon: Icons.receipt_long,
                  color: Colors.blue,
                ),

                // 2. TOTAL ITEMS

                buildTile(
                  title: "Total Items",
                  value: totals.totalItems,
                  icon: Icons.inventory_2,
                  color: Colors.indigo,
                ),

                // 3. TOTAL QUANTITY

                buildTile(
                  title: "Total Quantity",
                  value: totals.totalQuantity,
                  icon: Icons.numbers,
                  color: Colors.orange,
                ),

                // 4. TOTAL RECEIVED

                buildTile(
                  title: "Total Received",
                  value: totals.totalReceived,
                  icon: Icons.check_circle,
                  color: Colors.green,
                ),

                // 5. TOTAL LOST

                buildTile(
                  title: "Total Lost",
                  value: totals.totalLost,
                  icon: Icons.warning_amber,
                  color: Colors.deepOrange,
                ),

                // 6. TOTAL DEAD

                buildTile(
                  title: "Total Dead",
                  value: totals.totalDead,
                  icon: Icons.cancel,
                  color: Colors.red,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}