import 'package:flutter/material.dart';
import '../../model/warehouse_summary_model.dart';

class WarehouseInfoCard extends StatelessWidget {
  final Warehouse warehouse;

  const WarehouseInfoCard({
    super.key,
    required this.warehouse,
  });

  Widget buildRow(
      String title,
      String value,
      IconData icon,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Icon(
            icon,
            size: 20,
            color: Colors.blue,
          ),

          const SizedBox(width: 12),

          Expanded(
            flex: 2,
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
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
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 20),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            const Text(
              "Warehouse Information",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Divider(height: 24),

            buildRow(
              "Warehouse Name",
              warehouse.name,
              Icons.warehouse,
            ),

            buildRow(
              "Warehouse No",
              warehouse.warehouseNo.toString(),
              Icons.confirmation_number,
            ),

            buildRow(
              "Address",
              warehouse.address,
              Icons.location_on,
            ),

            buildRow(
              "Country",
              warehouse.country,
              Icons.public,
            ),

            buildRow(
              "State",
              warehouse.state,
              Icons.map,
            ),

            buildRow(
              "City",
              warehouse.city,
              Icons.location_city,
            ),

          ],
        ),
      ),
    );
  }
}