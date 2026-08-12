import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/product_model.dart';
import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
import 'package:sem_group_new/features/auth/transferProductModule/transfer_product_model.dart';
import 'package:sem_group_new/features/auth/transferProductModule/transfer_product_viemodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/product_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/warehouseviewmodel.dart';
import 'package:sem_group_new/shared/widgets/app_dropdown.dart';
import 'package:sem_group_new/utils/app_toast.dart' show AppToast;

class TransferProductSheet extends ConsumerStatefulWidget {

  final Product product;
  final String currentWarehouseId;

  const TransferProductSheet({
    super.key,
    required this.product,
    required this.currentWarehouseId,
  });

  @override
  ConsumerState<TransferProductSheet> createState() =>
      _TransferProductSheetState();
}

class _TransferProductSheetState extends ConsumerState<TransferProductSheet> {

  Warehouse? fromWarehouse;

  Warehouse? toWarehouse;

  final qtyCtrl = TextEditingController();

  bool loading = false;

  @override
  // void initState() {
  //   super.initState();
  //
  //   Future.microtask(() {
  //
  //     ref.read(warehouseProvider.notifier).fetchWarehouses();
  //
  //   });
  //
  // }


  @override
  void initState() {
    super.initState();

    Future.microtask(() async {
      await ref.read(warehouseProvider.notifier).fetchWarehouses();

      final warehouses = ref.read(warehouseProvider);

      fromWarehouse = warehouses.firstWhere(
            (w) => w.id == widget.currentWarehouseId,
      );

      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  void dispose() {
    qtyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final warehouses = ref.watch(
      warehouseProvider,
    );

    return Padding(

      padding: EdgeInsets.only(

        left: 20,

        right: 20,

        top: 20,

        bottom: MediaQuery
            .of(context)
            .viewInsets
            .bottom +
            MediaQuery
                .of(context)
                .padding
                .bottom +
            20,

      ),

      child: SingleChildScrollView(

        child: Column(

          mainAxisSize: MainAxisSize.min,

          children: [

            const Text(
              "Transfer Product",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),

            const SizedBox(height: 25),

            InputDecorator(
              decoration: const InputDecoration(
                labelText: "From Warehouse",
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.lock),
              ),
              child: Text(
                fromWarehouse?.name ?? "Loading...",
                style: const TextStyle(fontSize: 16),
              ),
            ),

            // DropdownButtonFormField<Warehouse>(
            //
            //   value: fromWarehouse,
            //
            //   decoration: const InputDecoration(
            //
            //     labelText: "From Warehouse",
            //
            //     border: OutlineInputBorder(),
            //
            //   ),
            //
            //   items: warehouses.map((w) {
            //     return DropdownMenuItem(
            //
            //       value: w,
            //
            //       child: Text(w.name),
            //
            //     );
            //   }).toList(),
            //
            //
            //   onChanged: null,
            //   // onChanged: (w) {
            //   //   setState(() {
            //   //     fromWarehouse = w;
            //   //   });
            //   // },
            //
            // ),

            const SizedBox(height: 20),

            AppDropdown<Warehouse>(

              value: toWarehouse,

              label: "To Warehouse",

              prefixIcon: Icons.warehouse_outlined,

              searchHint: "Search warehouse...",

              items: warehouses
                  .where((w) => w.id != widget.currentWarehouseId)
                  .toList(),

              itemLabel: (w) => w.name,

              onChanged: (w) {
                setState(() {
                  toWarehouse = w;
                });
              },

            ),

            const SizedBox(height: 20),

            TextField(
              controller: qtyCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Quantity (Available ${widget.product.totalNo})",
                border: const OutlineInputBorder(),
              ),
              onChanged: (value) {
                final qty = int.tryParse(value) ?? 0;

                if (qty > widget.product.totalNo) {
                  AppToast.error(
                    "Only ${widget.product.totalNo} items are available.",
                  );

                  qtyCtrl.text = widget.product.totalNo.toString();

                  qtyCtrl.selection = TextSelection.fromPosition(
                    TextPosition(offset: qtyCtrl.text.length),
                  );
                }
              },
            ),



            // TextField(
            //
            //   controller: qtyCtrl,
            //
            //   keyboardType: TextInputType.number,
            //
            //   decoration: InputDecoration(
            //
            //     labelText:
            //     "Quantity (Available ${widget.product.totalNo})",
            //
            //     border: const OutlineInputBorder(),
            //
            //   ),
            //
            // ),

            const SizedBox(height: 25),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(

                onPressed: loading
                    ? null
                    : () async {
                  if (fromWarehouse == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Select From Warehouse"),
                      ),
                    );

                    return;
                  }

                  if (toWarehouse == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Select To Warehouse"),
                      ),
                    );

                    return;
                  }

                  /// Same warehouse validation
                  if (fromWarehouse!.id == toWarehouse!.id) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "From Warehouse and To Warehouse cannot be same",
                        ),
                      ),
                    );

                    return;
                  }

                  if (qtyCtrl.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Enter quantity",
                        ),
                      ),
                    );

                    return;
                  }

                  final qty = int.tryParse(qtyCtrl.text) ?? 0;

                  if (qty <= 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                          "Quantity should be greater than zero",
                        ),
                      ),
                    );

                    return;
                  }

                  // /// Available quantity validation
                  // if (qty > widget.product.noOfItem) {
                  //   ScaffoldMessenger.of(context).showSnackBar(
                  //     SnackBar(
                  //       content: Text(
                  //         "Only ${widget.product.noOfItem} items available",
                  //       ),
                  //     ),
                  //   );
                  //
                  //   return;
                  // }

                  if (qty > widget.product.totalNo) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          "Only ${widget.product.totalNo} items available",
                        ),
                      ),
                    );
                    return;
                  }


                  setState(() {
                    loading = true;
                  });

                  try {
                    await ref.read(transferProductProvider.notifier,
                    ).transferProduct(request: TransferProductRequest(

                        productId: widget.product.id,

                        fromWarehouseId: fromWarehouse!.id,

                        toWarehouseId: toWarehouse!.id,

                        quantity: qty,

                      ),
                    );

                    /// refresh current warehouse

                    await ref.read(productProvider.notifier).loadProducts(fromWarehouse!.id,);

                    if (mounted) {
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Product transferred successfully",),
                        ),
                      );
                    }
                  } catch (e) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          e.toString(),
                        ),
                      ),
                    );
                  } finally {
                    if (mounted) {
                      setState(() {
                        loading = false;
                      });
                    }
                  }
                },
                child: loading
                    ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                ) : const Text("Transfer Product",),
              ),
            ),
          ],
        ),
      ),
    );
  }}