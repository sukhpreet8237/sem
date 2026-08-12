import 'package:flutter/material.dart';

import '../../model/warehouse_summary_model.dart';
import 'exhibition_product_tile.dart';

class ExhibitionCard extends StatelessWidget {
  final ExhibitionData exhibition;

  const ExhibitionCard({
    super.key,
    required this.exhibition,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Row(
              children: [

                const Icon(
                  Icons.event,
                  color: Colors.blue,
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: Text(
                    exhibition.exhibitionName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            ...exhibition.products.map(
                  (product) => ExhibitionProductTile(
                product: product,
              ),
            ),
          ],
        ),
      ),
    );
  }
}