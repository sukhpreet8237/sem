import 'package:flutter/material.dart';

import 'detail_row.dart';
import 'detail_section.dart';

class PersonDetail extends StatelessWidget {
  final Map<String, dynamic> data;

  const PersonDetail({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return DetailSection(
      title: "Person Information",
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
            title: "Address",
            value: data["address"]?.toString() ?? "-",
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