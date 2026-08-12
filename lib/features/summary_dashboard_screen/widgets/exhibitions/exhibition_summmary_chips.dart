import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class ExhibitionSummaryChips extends StatelessWidget {
  final ExhibitionSummaryModel data;

  const ExhibitionSummaryChips({
    super.key,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final chips = [
      {
        "title": "Warehouse",
        "value": data.warehouseProducts.byWarehouse.length.toString()
      },
      {
        "title": "Products",
        "value": data.warehouseProducts.byWarehouse
            .fold(0, (sum, e) => sum + e.products.length)
            .toString()
      },
      {
        "title": "Clients",
        "value": data.client.clients.length.toString()
      },
      {
        "title": "Labours",
        "value": data.labour.people.length.toString()
      },
      {
        "title": "Transporters",
        "value": data.transporter.people.length.toString()
      },
      {
        "title": "Supervisors",
        "value": data.supervisor.people.length.toString()
      },
    ];

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Wrap(
          spacing: 10,
          runSpacing: 10,
          children: chips.map((chip) {
            return Chip(
              label: Text(
                "${chip["title"]} (${chip["value"]})",
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}