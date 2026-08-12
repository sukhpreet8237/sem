import 'package:flutter/material.dart';
import '../../model/warehouse_summary_model.dart';

class ProductCard extends StatelessWidget {
  final Product product;

  const ProductCard({
    super.key,
    required this.product,
  });

  Widget buildItem(
      String title,
      num value,
      IconData icon,
      Color color,
      ) {
    return Row(
      children: [
        Icon(
          icon,
          size: 18,
          color: color,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(title),
        ),
        Text(
          value.toString(),
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              product.name,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              "${product.category} • ${product.unit}",
              style: TextStyle(
                color: Colors.grey.shade600,
              ),
            ),

            const Divider(height: 24),

            buildItem(
              "Total Items",
              product.noOfItem,
              Icons.inventory_2,
              Colors.blue,
            ),

            const SizedBox(height: 10),

            buildItem(
              "Repair",
              product.repairItem,
              Icons.build,
              Colors.orange,
            ),

            const SizedBox(height: 10),

            buildItem(
              "Out For Exhibition",
              product.outForExhibition,
              Icons.local_shipping,
              Colors.purple,
            ),

            const SizedBox(height: 10),

            buildItem(
              "Lost",
              product.lost,
              Icons.remove_circle,
              Colors.red,
            ),

            const SizedBox(height: 10),

            buildItem(
              "Dead",
              product.dead,
              Icons.cancel,
              Colors.grey,
            ),

            const SizedBox(height: 10),

            buildItem(
              "Available",
              product.totalNo,
              Icons.check_circle,
              Colors.green,
            ),
          ],
        ),
      ),
    );
  }
}