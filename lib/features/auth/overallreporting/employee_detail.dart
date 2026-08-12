import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import 'detail_row.dart';
import 'detail_section.dart';

class EmployeeDetail extends StatelessWidget {
  final Map<String, dynamic> data;

  const EmployeeDetail({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final account =
        data["account_details"] as Map<String, dynamic>? ?? {};

    return Column(
      children: [

        /// Employee Information
        DetailSection(
          title: "Employee Information",
          child: Column(
            children: [

              DetailRow(
                title: "Name",
                value: data["name"]?.toString() ?? "-",
              ),

              DetailRow(
                title: "Phone",
                value: data["phone"]?.toString() ?? "-",
              ),

              DetailRow(
                title: "Email",
                value: data["email"]?.toString() ?? "-",
              ),

              DetailRow(
                title: "Gender",
                value: data["gender"]?.toString() ?? "-",
              ),

              DetailRow(
                title: "Company",
                value: data["company"]?.toString() ?? "-",
              ),

              DetailRow(
                title: "Salary",
                value:
                "₹${data["current_salary"] ?? 0}",
              ),

              DetailRow(
                title: "Joining Date",
                value: _formatDate(
                  data["joining_date"],
                ),
              ),
            ],
          ),
        ),

        /// Bank Details
        DetailSection(
          title: "Bank Details",
          child: Column(
            children: [

              DetailRow(
                title: "Bank Name",
                value:
                account["bank_name"]?.toString() ??
                    "-",
              ),

              DetailRow(
                title: "Account Number",
                value:
                account["account_number"]
                    ?.toString() ??
                    "-",
              ),

              DetailRow(
                title: "IFSC",
                value:
                account["ifsc_code"]?.toString() ??
                    "-",
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _formatDate(dynamic date) {
    if (date == null) return "-";

    return DateFormat(
      "dd MMM yyyy",
    ).format(DateTime.parse(date).toLocal());
  }
}