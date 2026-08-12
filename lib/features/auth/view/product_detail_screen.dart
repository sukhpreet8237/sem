import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/view/product_status_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/product_viewmodel.dart';
import 'package:sem_group_new/theme/app_colors.dart';
import '../model/product_model.dart';
import '../transferProductModule/transfer_product_sheet.dart';

enum ProductAction {

  lost,

  dead,

  repair,

  productreturn,

}

class ProductDetailScreen extends ConsumerStatefulWidget {
  final Product product;
  final String categoryName;

  const ProductDetailScreen({
    super.key,
    required this.product,
    required this.categoryName,
  });

  @override
  ConsumerState<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState
    extends ConsumerState<ProductDetailScreen> {

// class ProductDetailScreen extends ConsumerWidget {
//   final Product product;
//   final String categoryName;
//
//
//   const ProductDetailScreen({super.key, required this.product,required this.categoryName,
//    });

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    ref.read(productProvider.notifier).loadProducts(
      widget.product.warehouseId,
    );
  }

  @override



  void _openStatusSheet(
  BuildContext context,
  WidgetRef ref,
  ProductAction action,
  ) {

  showModalBottomSheet(

  context: context,

  isScrollControlled: true,

  builder: (_) => ProductStatusSheet(

  product: widget.product,

  action: action,

  onSuccess: () async {

  await ref.read(productProvider.notifier).loadProducts(
  widget.product.warehouseId,
  );

  },
  ),
  );
  }
  Widget build(BuildContext context) {
    final products = ref.watch(productProvider);

    final currentProduct = products.firstWhere(
          (e) => e.id == widget.product.id,
      orElse: () => widget.product,
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Text(currentProduct.name),
        backgroundColor: AppColors.primary,
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          await ref.read(productProvider.notifier).loadProducts(
            currentProduct.warehouseId,
          );
        },
        child: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(
          16,
          16,
          16,
          16 + MediaQuery.of(context).padding.bottom,
        ),
        child: Column(
          children: [

            /// HEADER CARD
            _headerCard(),

            const SizedBox(height: 16),

            /// INVENTORY INFO
            _infoCard(
              title: "Inventory Details",
              children: [
                _infoRow("Total Stock", "${currentProduct.noOfItem} ${currentProduct.unit}"),
                _infoRow("Available", currentProduct.totalNo.toString()),
                _infoRow("Category", widget.categoryName),
              ],
            ),

            const SizedBox(height: 16),

            /// STATUS INFO
            _infoCard(
              title: "Status Breakdown",
              children: [
                _statusRow("Out for Exhibition", currentProduct.outForExhibition),
                _statusRow("Repair Items", currentProduct.repairItem),
                _statusRow("Lost", currentProduct.lost),
                _statusRow("Dead", currentProduct.dead),
                //_statusRow("Repaired", currentProduct.re),
              ],
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.compare_arrows),
                label: const Text(
                  "Transfer Product",
                  style: TextStyle(
                    fontSize: 16,
                  ),
                ),
                onPressed: () async {

                  await showModalBottomSheet(

                    context: context,

                    isScrollControlled: true,

                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(
                        top: Radius.circular(20),
                      ),
                    ),


                      // builder: (_) =>   TransferProductSheet(
                      //   product: widget.product,
                      //   currentWarehouseId: widget.product.warehouseId,
                      // )


                    builder: (_) => TransferProductSheet(
                      product: currentProduct,
                      currentWarehouseId: currentProduct.warehouseId,
                    ),

                  );

                  /// refresh product list

                  ref.read(productProvider.notifier).loadProducts(
                    currentProduct.warehouseId,
                  );
                },
              ),
            ),


            const SizedBox(height: 12),

             // Row(
             //    children: [
             //
             //      Expanded(
             //        child: ElevatedButton(
             //          onPressed: () {
             //            _openStatusSheet(
             //              context,
             //              ref,
             //              ProductAction.lost,
             //            );
             //          },
             //          child: const Text("Lost"),
             //        ),
             //      ),
             //
             //      const SizedBox(width: 5),
             //
             //      Expanded(
             //        child: ElevatedButton(
             //          onPressed: () {
             //            _openStatusSheet(
             //              context,
             //              ref,
             //              ProductAction.dead,
             //            );
             //          },
             //          child: const Text("Dead"),
             //        ),
             //      ),
             //
             //      const SizedBox(width: 5),
             //
             //      Expanded(
             //        child: ElevatedButton(
             //          onPressed: () {
             //            _openStatusSheet(
             //              context,
             //              ref,
             //              ProductAction.repair,
             //            );
             //          },
             //          child: const Text("Repair"),
             //        ),
             //      ),
             //      const SizedBox(width: 5),
             //
             //      Expanded(
             //        child: ElevatedButton(
             //          onPressed: () {
             //            _openStatusSheet(
             //              context,
             //              ref,
             //              ProductAction.productreturn,
             //            );
             //          },
             //          child: const Text("Return"),
             //        ),
             //      ),
             //    ],
             //  ),


            Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: _actionButton(
                        title: "Lost",
                        color: Colors.red,
                        onTap: () {
                          _openStatusSheet(context, ref, ProductAction.lost);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _actionButton(
                        title: "Dead",
                        color: Colors.black87,
                        onTap: () {
                          _openStatusSheet(context, ref, ProductAction.dead);
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Row(
                  children: [
                    Expanded(
                      child: _actionButton(
                        title: "Repair",
                        color: Colors.orange,
                        onTap: () {
                          _openStatusSheet(context, ref, ProductAction.repair);
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _actionButton(
                        title: "Return",
                        color: Colors.green,
                        onTap: () {
                          _openStatusSheet(context, ref, ProductAction.productreturn);
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
      ));
  }


  Widget _actionButton({
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return SizedBox(
      height: 50,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  /// ================= UI WIDGETS =================

  Widget _headerCard() {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: AppColors.secondary,
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.inventory,
                size: 30,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.product.name,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    "Warehouse Name: ${widget.product.warehouseName}",
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _infoCard({
    required String title,
    required List<Widget> children,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(color: AppColors.textSecondary)),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _statusRow(String label, int value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Chip(
            label: Text(value.toString()),
            backgroundColor: value > 0
                ? AppColors.secondary
                : Colors.grey.shade200,
          ),
        ],
      ),
    );
  }
}
