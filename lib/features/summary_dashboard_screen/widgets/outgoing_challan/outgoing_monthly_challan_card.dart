import 'package:flutter/material.dart';

import '../../model/outgoing_challan_summary_model.dart';

class OutgoingMonthlyChallanCard extends StatelessWidget {
  final OutgoingMonthlyChallan challan;

  const OutgoingMonthlyChallanCard({
    super.key,
    required this.challan,
  });

  // ============================================================
  // INFORMATION ROW
  // ============================================================

  Widget infoRow({
    required String title,
    required String value,
    required IconData icon,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 5,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 19,
            color: Colors.blueGrey,
          ),

          const SizedBox(width: 10),

          SizedBox(
            width: 100,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 14,
                color: Colors.grey,
              ),
            ),
          ),

          Expanded(
            child: Text(
              value.isEmpty ? "-" : value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // QUANTITY BOX
  // ============================================================

  Widget quantityBox({
    required String title,
    required num value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: color.withOpacity(.10),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: 22,
            ),

            const SizedBox(height: 6),

            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value.toString(),
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 3),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // DATE FORMATTER
  // ============================================================

  String formatDate(String value) {
    if (value.isEmpty) {
      return "-";
    }

    try {
      final date = DateTime.parse(value).toLocal();

      final day = date.day.toString().padLeft(2, '0');
      final month = date.month.toString().padLeft(2, '0');

      return "$day/$month/${date.year}";
    } catch (_) {
      return value;
    }
  }

  // ============================================================
  // BUILD
  // ============================================================

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(
        bottom: 16,
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // ==================================================
            // DOCUMENT NUMBER
            // ==================================================

            Row(
              children: [
                const CircleAvatar(
                  child: Icon(
                    Icons.call_made,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Document Number",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),

                      const SizedBox(height: 2),

                      Text(
                        challan.documentNumber.isEmpty
                            ? "-"
                            : challan.documentNumber,
                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const Divider(height: 28),

            // ==================================================
            // DATE
            // ==================================================

            infoRow(
              title: "Date",
              value: formatDate(
                challan.date,
              ),
              icon: Icons.calendar_month,
            ),

            // ==================================================
            // EXHIBITION
            // ==================================================

            infoRow(
              title: "Exhibition",
              value: challan.exhibitionName,
              icon: Icons.festival,
            ),

            // ==================================================
            // WAREHOUSE
            // ==================================================

            infoRow(
              title: "Warehouse",
              value: challan.fromWarehouseName,
              icon: Icons.warehouse,
            ),

            // ==================================================
            // TRANSPORTER
            // ==================================================

            infoRow(
              title: "Transporter",
              value: challan.transporterName,
              icon: Icons.local_shipping,
            ),

            // ==================================================
            // VEHICLE
            // ==================================================

            infoRow(
              title: "Vehicle No.",
              value: challan.vehicleNo,
              icon: Icons.fire_truck,
            ),

            // ==================================================
            // ITEM COUNT
            // ==================================================

            infoRow(
              title: "Item Count",
              value: challan.itemCount.toString(),
              icon: Icons.inventory_2,
            ),

            const SizedBox(height: 18),

            // ==================================================
            // QUANTITY + RECEIVED
            // ==================================================

            Row(
              children: [
                quantityBox(
                  title: "Quantity",
                  value: challan.totalQuantity,
                  icon: Icons.numbers,
                  color: Colors.orange,
                ),

                const SizedBox(width: 10),

                quantityBox(
                  title: "Received",
                  value: challan.totalReceived,
                  icon: Icons.check_circle,
                  color: Colors.green,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}