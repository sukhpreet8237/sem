import 'package:flutter/material.dart';
import '../../model/exhibition_summary_model.dart';

class ExhibitionStatisticsCard extends StatelessWidget {
  final ExhibitionSummaryModel data;

  const ExhibitionStatisticsCard({
    super.key,
    required this.data,
  });

  Widget buildTile(String title, int value) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.blue.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Text(
            value.toString(),
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    int warehouse = data.warehouseProducts.byWarehouse.length;

    int products = data.warehouseProducts.byWarehouse.fold(
      0,
          (sum, warehouse) => sum + warehouse.products.length,
    );

    int labour = data.labour.people.length;
    int transporter = data.transporter.people.length;
    int supervisor = data.supervisor.people.length;
    int client = data.client.clients.length;
    int outgoing = data.warehouseProducts.outgoingChallans.length;
    int incoming = data.warehouseProducts.incomingChallans.length;

    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Statistics",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 20),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.5,
              children: [
                buildTile("Warehouses", warehouse),
                buildTile("Products", products),
                buildTile("Labours", labour),
                buildTile("Transporters", transporter),
                buildTile("Supervisors", supervisor),
                buildTile("Clients", client),
                buildTile("Outgoing", outgoing),
                buildTile("Incoming", incoming),
              ],
            ),
          ],
        ),
      ),
    );
  }
}