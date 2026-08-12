import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class ProductLossCard extends StatelessWidget {
  final ProductLossUnits productLoss;

  const ProductLossCard({
    super.key,
    required this.productLoss,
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
        color: color.withOpacity(.10),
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
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [

            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Product Loss",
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
              childAspectRatio: 0.9,
              children: [

                buildTile(
                  "Lost",
                  productLoss.lost,
                  Icons.remove_circle,
                  Colors.red,
                ),

                buildTile(
                  "Dead",
                  productLoss.dead,
                  Icons.cancel,
                  Colors.grey,
                ),

                buildTile(
                  "Pending",
                  productLoss.stillPending,
                  Icons.hourglass_bottom,
                  Colors.orange,
                ),

              ],
            ),
          ],
        ),
      ),
    );
  }
}