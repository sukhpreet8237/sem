import 'package:flutter/material.dart';

import 'detail_row.dart';
import 'detail_section.dart';

class WorkPaymentDetail extends StatelessWidget {
  final Map<String, dynamic> data;

  const WorkPaymentDetail({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return DetailSection(
      title: "Work Payment",
      child: Column(
        children: [

          DetailRow(
            title: "Person",
            value: data["personName"]?.toString() ?? "-",
          ),

          DetailRow(
            title: "Work Type",
            value: data["workType"]?.toString() ?? "-",
          ),

          DetailRow(
            title: "Labour Type",
            value: data["labourType"]?.toString() ?? "-",
          ),

          DetailRow(
            title: "Rate",
            value: "₹${data["rate"] ?? 0}",
          ),

          DetailRow(
            title: "Days",
            value: data["wageDays"]?.toString() ?? "-",
          ),

          DetailRow(
            title: "Total Amount",
            value: "₹${data["totalAmount"] ?? 0}",
          ),

          DetailRow(
            title: "Remarks",
            value: data["remarks"]?.toString() ?? "-",
          ),
        ],
      ),
    );
  }
}