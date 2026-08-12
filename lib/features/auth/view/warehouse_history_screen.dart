import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:sem_group_new/features/auth/model/warehouse_history_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/warehouse_history_viewmodel.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class WarehouseHistoryScreen extends ConsumerWidget {

  final String warehouseId;
  final String warehouseName;

  const WarehouseHistoryScreen({
    super.key,
    required this.warehouseId,
    required this.warehouseName,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {

    final history = ref.watch(
      warehouseHistoryProvider(
        warehouseId,
      ),
    );

    return Scaffold(

      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        title: Text(
          "$warehouseName History",
        ),
      ),

      body: history.when(

        loading: () => const Center(
          child: CircularProgressIndicator(),
        ),

        error: (e, _) => Center(
          child: Text(
            e.toString(),
          ),
        ),

        data: (list) {

          if (list.isEmpty) {

            return const Center(
              child: Text(
                "No Transfer History Found",
              ),
            );

          }

          return RefreshIndicator(
            onRefresh: () async => ref.invalidate(
              warehouseHistoryProvider(warehouseId),
            ),
            child: ListView.builder(

            padding: const EdgeInsets.all(16),

            itemCount: list.length,

            itemBuilder: (_, index) {

              final item = list[index];

              return _HistoryCard(
                item: item,
              );

            },
            ),
          );

        },
      ),
    );
  }
}

class _HistoryCard extends StatelessWidget {

  final WarehouseHistory item;

  const _HistoryCard({
    required this.item,
  });

  @override
  Widget build(BuildContext context) {

    return Card(

      margin: const EdgeInsets.only(
        bottom: 16,
      ),

      elevation: 3,

      color: AppColors.surface,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),

      child: Padding(

        padding: const EdgeInsets.all(16),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            Row(

              children: [

                Container(

                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(

                    color: AppColors.secondary,

                    borderRadius: BorderRadius.circular(12),

                  ),

                  child: const Icon(
                    Icons.inventory_2,
                    color: AppColors.primary,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(

                  child: Column(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Text(

                        item.productName,

                        style: const TextStyle(
                          fontSize: 17,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textPrimary,
                        ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        item.unit,
                        style: const TextStyle(
                          color: AppColors.textSecondary,
                        ),
                      ),

                    ],
                  ),
                ),
              ],
            ),

            const Divider(height: 30),

            _infoRow(
              Icons.arrow_upward,
              "From",
              item.fromWarehouse,
              Colors.red,
            ),

            const SizedBox(height: 12),

            _infoRow(
              Icons.arrow_downward,
              "To",
              item.toWarehouse,
              Colors.green,
            ),

            const SizedBox(height: 12),

            _infoRow(
              Icons.numbers,
              "Quantity",
              item.quantity.toString(),
              AppColors.primary,
            ),

            const SizedBox(height: 12),

            _infoRow(
              Icons.calendar_today,
              "Date",
              DateFormat(
                "dd MMM yyyy • hh:mm a",
              ).format(
                item.createdAt.toLocal(),
              ),
              Colors.orange,
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(

      IconData icon,

      String title,

      String value,

      Color color,

      ) {

    return Row(

      children: [

        Icon(
          icon,
          color: color,
          size: 20,
        ),

        const SizedBox(width: 10),

        SizedBox(
          width: 70,
          child: Text(
            title,
            style: const TextStyle(
              color: AppColors.textSecondary,
            ),
          ),
        ),

        Expanded(
          child: Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ),

      ],
    );
  }
}