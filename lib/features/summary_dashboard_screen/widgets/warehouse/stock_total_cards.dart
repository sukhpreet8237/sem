import 'package:flutter/material.dart';
import '../../model/warehouse_summary_model.dart';

class StockTotalsCard extends StatelessWidget {
  final StockTotals totals;

  const StockTotalsCard({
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
            color: color,
            size: 24,
          ),

          const SizedBox(height: 6),

          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 13),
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
              "Stock Summary",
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
                  title: "Total Items",
                  value: totals.noOfItem,
                  icon: Icons.inventory_2,
                  color: Colors.blue,
                ),

                buildTile(
                  title: "Repair",
                  value: totals.repairItem,
                  icon: Icons.build,
                  color: Colors.orange,
                ),

                buildTile(
                  title: "Out For Exhibition",
                  value: totals.outForExhibition,
                  icon: Icons.local_shipping,
                  color: Colors.purple,
                ),

                buildTile(
                  title: "Lost",
                  value: totals.lost,
                  icon: Icons.remove_circle,
                  color: Colors.red,
                ),

                buildTile(
                  title: "Dead",
                  value: totals.dead,
                  icon: Icons.cancel,
                  color: Colors.grey,
                ),

                buildTile(
                  title: "Available",
                  value: totals.totalNo,
                  icon: Icons.check_circle,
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