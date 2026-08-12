import 'package:flutter/material.dart';

import '../../model/warehouse_summary_model.dart';

class TransferInCard extends StatelessWidget {
  final TransferIn transfer;

  const TransferInCard({
    super.key,
    required this.transfer,
  });

  Widget row(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(value),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              transfer.productName,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),

            const Divider(),

            row("Quantity", transfer.quantity.toString()),
            row("From Warehouse", transfer.fromWarehouse),
            row("Date", transfer.date),
            row("Remark", transfer.remark),

          ],
        ),
      ),
    );
  }
}