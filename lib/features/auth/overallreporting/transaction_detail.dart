import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'detail_row.dart';
import 'detail_section.dart';

class TransactionDetail extends StatelessWidget {
  final Map<String, dynamic> data;

  const TransactionDetail({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final purposes =
        (data["purposes"] as List?) ?? [];

    return DetailSection(
      title: "Transaction Information",
      child: Column(
        children: [

          DetailRow(
            title: "Category",
            value: data["category"]?.toString() ?? "-",
          ),

          DetailRow(
            title: "Payment Mode",
            value: data["payment_mode"]?.toString() ?? "-",
          ),

          DetailRow(
            title: "Remark",
            value: data["remark"]?.toString() ?? "-",
          ),

          DetailRow(
            title: "Vehicle",
            value: data["vehicle_number"]?.toString() ?? "-",
          ),

          DetailRow(
            title: "Date",
            value: _formatDate(
              data["transaction_date"],
            ),
          ),

          const SizedBox(height: 20),

          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Purposes",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),

          const SizedBox(height: 10),

          ...purposes.map(
                (purpose) => Padding(
              padding:
              const EdgeInsets.symmetric(
                vertical: 6,
              ),
              child: Row(
                children: [

                  Expanded(
                    child: Text(
                      purpose["purpose"]
                          ?.toString() ??
                          "-",
                    ),
                  ),

                  Text(
                    "₹${purpose["amount"]}",
                    style: const TextStyle(
                      fontWeight:
                      FontWeight.bold,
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
            "₹${data["total_amount"] ?? 0}",
          ),
        ],
      ),
    );
  }

  String _formatDate(dynamic date) {
    if (date == null) return "-";

    return DateFormat(
      "dd MMM yyyy",
    ).format(DateTime.parse(date).toLocal());
  }
}