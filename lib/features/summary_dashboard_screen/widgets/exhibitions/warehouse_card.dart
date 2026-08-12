import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class WarehouseCard extends StatelessWidget {
  final WarehouseData warehouse;

  const WarehouseCard({
    super.key,
    required this.warehouse,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [
                const Icon(Icons.warehouse),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    warehouse.warehouseName,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            ...warehouse.products.map(
                  (product) => _ProductCard(product: product),
            ),

          ],
        ),
      ),
    );
  }
}

class _ProductCard extends StatelessWidget {
  final ProductSummary product;

  const _ProductCard({
    required this.product,
  });

  Widget row(String title, num value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [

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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey.shade100,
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

            row("Total Sent", product.totalSent),
            row("Returned", product.totalReturned),
            row("Lost", product.lost),
            row("Dead", product.dead),
            row("Pending", product.stillPending),

          ],
        ),
      ),
    );
  }
}