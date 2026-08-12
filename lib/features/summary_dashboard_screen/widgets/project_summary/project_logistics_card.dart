import 'package:flutter/material.dart';

import '../../model/project_summary_model.dart';

class ProjectLogisticsCard extends StatelessWidget {
  final ProjectLogistics logistics;

  const ProjectLogisticsCard({
    super.key,
    required this.logistics,
  });

  // ============================================================
  // DATE FORMATTER
  // ============================================================

  String formatDate(String value) {
    if (value.isEmpty) {
      return "-";
    }

    try {
      final date = DateTime.parse(value).toLocal();

      return "${date.day.toString().padLeft(2, '0')}/"
          "${date.month.toString().padLeft(2, '0')}/"
          "${date.year}";
    } catch (_) {
      return value;
    }
  }

  // ============================================================
  // VALUE FORMATTER
  // ============================================================

  String formatNumber(num value) {
    if (value % 1 == 0) {
      return value.toInt().toString();
    }

    return value.toStringAsFixed(2);
  }

  // ============================================================
  // SUMMARY TILE
  // ============================================================

  Widget summaryTile({
    required String title,
    required String value,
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
          color: color.withOpacity(.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: color.withOpacity(.15),
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: color,
              size: 23,
            ),

            const SizedBox(height: 7),

            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 4),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 11,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ============================================================
  // DETAIL ROW
  // ============================================================

  Widget detailRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    if (value.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(
        top: 7,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            size: 16,
            color: Colors.blueGrey,
          ),

          const SizedBox(width: 7),

          Text(
            "$title: ",
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black54,
            ),
          ),

          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // OUTGOING CHALLAN CARD
  // ============================================================

  Widget outgoingChallanCard(
      ProjectOutgoingChallan challan,
      ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.deepOrange.withOpacity(.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.deepOrange.withOpacity(.15),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================================================
          // DOCUMENT NUMBER
          // ====================================================

          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color:
                  Colors.deepOrange.withOpacity(.10),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.call_made,
                  color: Colors.deepOrange,
                  size: 20,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      challan.documentNumber.isEmpty
                          ? "Outgoing Challan"
                          : challan.documentNumber,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      formatDate(challan.date),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color:
                  Colors.deepOrange.withOpacity(.10),
                  borderRadius:
                  BorderRadius.circular(20),
                ),
                child: Text(
                  "Qty ${formatNumber(challan.totalQuantity)}",
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 7),

          detailRow(
            icon: Icons.event_outlined,
            title: "Exhibition",
            value: challan.exhibitionName,
          ),

          detailRow(
            icon: Icons.warehouse_outlined,
            title: "Warehouse",
            value: challan.fromWarehouseName,
          ),

          detailRow(
            icon: Icons.local_shipping_outlined,
            title: "Transporter",
            value: challan.transporterName,
          ),

          detailRow(
            icon: Icons.directions_car_outlined,
            title: "Vehicle",
            value: challan.vehicleNo,
          ),

          detailRow(
            icon: Icons.inventory_2_outlined,
            title: "Items",
            value: challan.itemCount.toString(),
          ),
        ],
      ),
    );
  }

  // ============================================================
  // INCOMING CHALLAN CARD
  // ============================================================

  Widget incomingChallanCard(
      ProjectIncomingChallan challan,
      ) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        bottom: 10,
      ),
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(.04),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.green.withOpacity(.15),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ====================================================
          // HEADER
          // ====================================================

          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(.10),
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.call_received,
                  color: Colors.green,
                  size: 20,
                ),
              ),

              const SizedBox(width: 10),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      challan.documentNumber.isEmpty
                          ? "Incoming Challan"
                          : challan.documentNumber,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 3),

                    Text(
                      formatDate(challan.date),
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black54,
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(.10),
                  borderRadius:
                  BorderRadius.circular(20),
                ),
                child: Text(
                  "Qty ${formatNumber(challan.totalQuantity)}",
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 7),

          // ====================================================
          // DETAILS
          // ====================================================

          detailRow(
            icon: Icons.event_outlined,
            title: "Exhibition",
            value: challan.exhibitionName,
          ),

          detailRow(
            icon: Icons.warehouse_outlined,
            title: "Warehouse",
            value: challan.fromWarehouseName,
          ),

          detailRow(
            icon: Icons.local_shipping_outlined,
            title: "Transporter",
            value: challan.transporterName,
          ),

          detailRow(
            icon: Icons.directions_car_outlined,
            title: "Vehicle",
            value: challan.vehicleNo,
          ),

          detailRow(
            icon: Icons.inventory_2_outlined,
            title: "Items",
            value: challan.itemCount.toString(),
          ),

          const SizedBox(height: 12),

          // ====================================================
          // QUANTITY BREAKDOWN
          // ====================================================

          Row(
            children: [
              summaryTile(
                title: "Received",
                value: formatNumber(
                  challan.totalReceived,
                ),
                icon: Icons.check_circle_outline,
                color: Colors.green,
              ),

              const SizedBox(width: 7),

              summaryTile(
                title: "Lost",
                value: formatNumber(
                  challan.totalLost,
                ),
                icon: Icons.warning_amber_outlined,
                color: Colors.orange,
              ),

              const SizedBox(width: 7),

              summaryTile(
                title: "Dead",
                value: formatNumber(
                  challan.totalDead,
                ),
                icon: Icons.cancel_outlined,
                color: Colors.red,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ============================================================
  // OUTGOING SECTION
  // ============================================================

  Widget outgoingSection() {
    final outgoing = logistics.outgoing;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        top: 16,
      ),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.deepOrange.withOpacity(.18),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          // ====================================================
          // HEADER
          // ====================================================

          const Row(
            children: [
              Icon(
                Icons.call_made,
                color: Colors.deepOrange,
              ),

              SizedBox(width: 8),

              Text(
                "Outgoing Challans",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ====================================================
          // TOTALS
          // ====================================================

          Row(
            children: [
              summaryTile(
                title: "Challans",
                value: outgoing
                    .totals.totalChallans
                    .toString(),
                icon: Icons.description_outlined,
                color: Colors.deepOrange,
              ),

              const SizedBox(width: 10),

              summaryTile(
                title: "Quantity",
                value: formatNumber(
                  outgoing.totals.totalQuantity,
                ),
                icon: Icons.inventory_2_outlined,
                color: Colors.blue,
              ),
            ],
          ),

          const SizedBox(height: 16),

          // ====================================================
          // CHALLAN LIST
          // ====================================================

          if (outgoing.challans.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(
                vertical: 20,
              ),
              child: Center(
                child: Text(
                  "No outgoing challans",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),
            )
          else
            ...outgoing.challans.map(
              outgoingChallanCard,
            ),
        ],
      ),
    );
  }

  // ============================================================
  // INCOMING SECTION
  // ============================================================

  Widget incomingSection() {
    final incoming = logistics.incoming;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(
        top: 16,
      ),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: Colors.green.withOpacity(.18),
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          // ====================================================
          // HEADER
          // ====================================================

          const Row(
            children: [
              Icon(
                Icons.call_received,
                color: Colors.green,
              ),

              SizedBox(width: 8),

              Text(
                "Incoming Challans",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // ====================================================
          // FIRST TOTAL ROW
          // ====================================================

          Row(
            children: [
              summaryTile(
                title: "Challans",
                value: incoming
                    .totals.totalChallans
                    .toString(),
                icon: Icons.description_outlined,
                color: Colors.green,
              ),

              const SizedBox(width: 8),

              summaryTile(
                title: "Quantity",
                value: formatNumber(
                  incoming.totals.totalQuantity,
                ),
                icon: Icons.inventory_2_outlined,
                color: Colors.blue,
              ),
            ],
          ),

          const SizedBox(height: 8),

          // ====================================================
          // SECOND TOTAL ROW
          // ====================================================

          Row(
            children: [
              summaryTile(
                title: "Received",
                value: formatNumber(
                  incoming.totals.totalReceived,
                ),
                icon: Icons.check_circle_outline,
                color: Colors.green,
              ),

              const SizedBox(width: 7),

              summaryTile(
                title: "Lost",
                value: formatNumber(
                  incoming.totals.totalLost,
                ),
                icon: Icons.warning_amber_outlined,
                color: Colors.orange,
              ),

              const SizedBox(width: 7),

              summaryTile(
                title: "Dead",
                value: formatNumber(
                  incoming.totals.totalDead,
                ),
                icon: Icons.cancel_outlined,
                color: Colors.red,
              ),
            ],
          ),

          const SizedBox(height: 16),

          // ====================================================
          // CHALLANS
          // ====================================================

          if (incoming.challans.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(
                vertical: 20,
              ),
              child: Center(
                child: Text(
                  "No incoming challans",
                  style: TextStyle(
                    color: Colors.grey,
                  ),
                ),
              ),
            )
          else
            ...incoming.challans.map(
              incomingChallanCard,
            ),
        ],
      ),
    );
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
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [
            // ==================================================
            // MAIN HEADER
            // ==================================================

            const Row(
              children: [
                Icon(
                  Icons.local_shipping_outlined,
                  color: Colors.indigo,
                ),

                SizedBox(width: 8),

                Text(
                  "Logistics",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),

            // ==================================================
            // OUTGOING
            // ==================================================

            outgoingSection(),

            // ==================================================
            // INCOMING
            // ==================================================

            incomingSection(),
          ],
        ),
      ),
    );
  }
}