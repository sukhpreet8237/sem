import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/summary_viewmodel/warehouse_summary_viewmodel.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/warehouse/exhibition_total_cards.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/warehouse/product_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/warehouse/stock_total_cards.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/warehouse/transfer_in_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/warehouse/transfer_out_card.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/warehouse/transfer_total_cards.dart';
import 'package:sem_group_new/features/summary_dashboard_screen/widgets/warehouse/warehouse_info_card.dart';

import '../widgets/warehouse/exhibition_card.dart';
import '../widgets/warehouse/incoming-challan_card.dart';
import '../widgets/warehouse/warehouse_outgoing_challan_card.dart';

class WarehouseSummaryScreen extends ConsumerWidget {
  final String warehouseId;

  const WarehouseSummaryScreen({
    super.key,
    required this.warehouseId,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final summary = ref.watch(
      warehouseSummaryProvider(warehouseId),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Warehouse Summary"),
      ),
      body: summary.when(
        loading: () =>
        const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Text(e.toString()),
        ),
        data: (data) {
          return SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(16, 16, 16, 16 + MediaQuery.of(context).padding.bottom),
            child: Column(
              children: [

                WarehouseInfoCard(
                  warehouse: data.warehouse,
                ),

                const SizedBox(height: 16),

                StockTotalsCard(
                  totals: data.stockTotals,
                ),

                const SizedBox(height: 16),

                const SizedBox(height: 16),

                const Text(
                  "Products",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                ...data.products.map(
                      (product) => ProductCard(
                    product: product,
                  ),
                ),

                const SizedBox(height: 20),

                ExhibitionTotalsCard(
                  totals: data.exhibitionActivity.totals,
                ),

                const SizedBox(height: 20),

                const Text(
                  "Exhibitions",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 16),

                ...data.exhibitionActivity.byExhibition.map(
                      (exhibition) => ExhibitionCard(
                    exhibition: exhibition,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Outgoing Challans",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                ...data.exhibitionActivity.outgoingChallans.map(
                      (challan) => OutgoingChallanCard(
                    challan: challan,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "Incoming Challans",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 12),

                ...data.exhibitionActivity.incomingChallans.map(
                      (challan) => IncomingChallanCard(
                    challan: challan,
                  ),
                ),
                  const SizedBox(height: 20),

          TransferTotalsCard(
          totals: data.transfers.totals,
          ),

          const SizedBox(height: 20),

          const Text(
          "Transfer Out",
          style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          ),
          ),

          const SizedBox(height: 12),

          ...data.transfers.out.map(
          (transfer) => TransferOutCard(
          transfer: transfer,
          ),
          ),

          const SizedBox(height: 20),

          const Text(
          "Transfer In",
          style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          ),
          ),

          const SizedBox(height: 12),
                ...data.transfers.transferIn.map(
          (transfer) => TransferInCard(
          transfer: transfer,
          ),
          ),

          const SizedBox(height: 30),

                // Next widgets go here
              ],
            ),
          );
        },
      ),
    );
  }
}