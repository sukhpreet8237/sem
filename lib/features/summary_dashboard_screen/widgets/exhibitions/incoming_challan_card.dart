import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class IncomingChallanCard extends StatelessWidget {
  final IncomingChallan challan;

  const IncomingChallanCard({
    super.key,
    required this.challan,
  });

  Widget _info(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.w500),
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
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Incoming Challan",
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Divider(),

            _info("Document", challan.documentNumber),
            _info("Date", challan.date),
            _info("Warehouse", challan.warehouseName),
            _info("Vehicle", challan.vehicleNo),
            _info("Transporter", challan.transporterName),
            _info("Items", challan.itemCount.toString()),
            _info("Quantity", challan.totalQuantity.toString()),
            _info("Lost", challan.totalLost.toString()),
            _info("Dead", challan.totalDead.toString()),

          ],
        ),
      ),
    );
  }
}