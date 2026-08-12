import 'package:flutter/material.dart';
import '../../model/warehouse_summary_model.dart';

class ExhibitionProductTile extends StatelessWidget {
  final ExhibitionProduct product;

  const ExhibitionProductTile({
    super.key,
    required this.product,
  });

  Widget buildRow(String title, num value, Color color) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            style: const TextStyle(fontSize: 13),
          ),
        ),
        Text(
          value.toString(),
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: Colors.grey.shade50,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              product.productName,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            const Divider(),

            buildRow(
              "Total Sent",
              product.totalSent,
              Colors.blue,
            ),

            const SizedBox(height: 6),

            buildRow(
              "Returned",
              product.totalReturned,
              Colors.green,
            ),

            const SizedBox(height: 6),

            buildRow(
              "Lost",
              product.lost,
              Colors.red,
            ),

            const SizedBox(height: 6),

            buildRow(
              "Dead",
              product.dead,
              Colors.grey,
            ),

            const SizedBox(height: 6),

            buildRow(
              "Pending",
              product.stillPending,
              Colors.orange,
            ),
          ],
        ),
      ),
    );
  }
}