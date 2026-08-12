import 'package:flutter/material.dart';

import '../../model/warehouse_summary_model.dart';

class IncomingChallanCard extends StatelessWidget {
  final IncomingChallan challan;

  const IncomingChallanCard({
    super.key,
    required this.challan,
  });

  Widget buildRow(String title, String value) {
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
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Text(
              challan.documentNumber,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),

            const Divider(),

            buildRow("Date", challan.date),
            buildRow("Exhibition", challan.exhibitionName),
            buildRow("Vehicle", challan.vehicleNo),
            buildRow("Transporter", challan.transporterName),
            buildRow("Items", challan.itemCount.toString()),
            buildRow("Quantity", challan.totalQuantity.toString()),
            buildRow("Lost", challan.totalLost.toString()),
            buildRow("Dead", challan.totalDead.toString()),

          ],
        ),
      ),
    );
  }
}