import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class WarehouseTotalsCard extends StatelessWidget {
  final WarehouseTotals totals;

  const WarehouseTotalsCard({
    super.key,
    required this.totals,
  });

  Widget _buildTile(String title, num value) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 22,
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
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Warehouse Totals",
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
              childAspectRatio: 1.8,
              children: [

                _buildTile(
                  "Total Sent",
                  totals.totalSent,
                ),

                _buildTile(
                  "Returned",
                  totals.totalReturned,
                ),

                _buildTile(
                  "Lost",
                  totals.totalLost,
                ),

                _buildTile(
                  "Dead",
                  totals.totalDead,
                ),

                _buildTile(
                  "Pending",
                  totals.stillPending,
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }
}