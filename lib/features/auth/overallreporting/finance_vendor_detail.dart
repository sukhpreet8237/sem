import 'package:flutter/material.dart';

import 'detail_row.dart';
import 'detail_section.dart';

class FinanceVendorDetail extends StatelessWidget {
  final Map<String, dynamic> data;

  const FinanceVendorDetail({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return DetailSection(
      title: "Finance Vendor",
      child: Column(
        children: [

          DetailRow(
            title: "Vendor",
            value: data["vendor"]?.toString() ?? "-",
          ),

          DetailRow(
            title: "Taxable Amount",
            value: "₹${data["taxableAmount"] ?? 0}",
          ),

          DetailRow(
            title: "Paid Amount",
            value: "₹${data["paidAmount"] ?? 0}",
          ),

          DetailRow(
            title: "Balance",
            value: "₹${data["balance"] ?? 0}",
          ),

          DetailRow(
            title: "Remaining",
            value: "₹${data["remainingBalance"] ?? 0}",
          ),
        ],
      ),
    );
  }
}