import 'package:flutter/material.dart';

import 'detail_row.dart';
import 'detail_section.dart';

class DealAmountDetail extends StatelessWidget {
  final Map<String, dynamic> data;

  const DealAmountDetail({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final purposes =
        (data["purposes"] as List?) ?? [];

    return DetailSection(
      title: "Deal Amount",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          DetailRow(
            title: "Remarks",
            value: data["remarks"]?.toString() ?? "-",
          ),

          const SizedBox(height: 16),

          const Text(
            "Purposes",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 10),

          ...purposes.map(
                (purpose) => Padding(
              padding: const EdgeInsets.symmetric(
                vertical: 6,
              ),
              child: Row(
                children: [

                  Expanded(
                    child: Text(
                      purpose["purpose"]?.toString() ??
                          "-",
                    ),
                  ),

                  Text(
                    "₹${purpose["amount"]}",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const Divider(height: 28),

          DetailRow(
            title: "Total Amount",
            value:
            "₹${data["totalAmount"] ?? 0}",
          ),
        ],
      ),
    );
  }
}