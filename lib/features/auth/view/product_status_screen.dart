import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/product_model.dart';
import 'package:sem_group_new/features/auth/model/product_status_model.dart';
import 'package:sem_group_new/features/auth/view/product_detail_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/product_viewmodel.dart';

class ProductStatusSheet extends ConsumerStatefulWidget {
  final Product product;
  final ProductAction action;
  final Future<void> Function() onSuccess;

  const ProductStatusSheet({
    super.key,
    required this.product,
    required this.action,
    required this.onSuccess,
  });

  @override
  ConsumerState<ProductStatusSheet> createState() =>
      _ProductStatusSheetState();
}

class _ProductStatusSheetState extends ConsumerState<ProductStatusSheet> {

  final qtyController = TextEditingController();
  final remarkController = TextEditingController();

  bool loading = false;

  @override
  void dispose() {
    qtyController.dispose();
    remarkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {


    String title;

    switch (widget.action) {
      case ProductAction.lost:
        title = "Mark Product Lost";
        break;

      case ProductAction.dead:
        title = "Mark Product Dead";
        break;

      case ProductAction.repair:
        title = "Send Product For Repair";
        break;

      case ProductAction.productreturn:
        title = "Return Product";
        break;
    }


    return Padding(

      padding: EdgeInsets.only(

        left: 20,

        right: 20,

        top: 20,

        bottom: MediaQuery.of(context).viewInsets.bottom +
            MediaQuery.of(context).padding.bottom +
            20,

      ),

      child: SingleChildScrollView(

        child: Column(

          mainAxisSize: MainAxisSize.min,

          children: [

            Text(
              title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            TextField(

              controller: qtyController,

              keyboardType: TextInputType.number,

              decoration: const InputDecoration(

                labelText: "Quantity",

                border: OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 20),

            TextField(

              controller: remarkController,

              maxLines: 3,

              decoration: const InputDecoration(

                labelText: "Remark",

                border: OutlineInputBorder(),

              ),

            ),

            const SizedBox(height: 25),

            SizedBox(

              width: double.infinity,

              height: 50,

              child: ElevatedButton(
                onPressed: loading
                    ? null
                    : () async {

                  if (qtyController.text.isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Enter quantity"),
                      ),
                    );
                    return;
                  }

                  setState(() {
                    loading = true;
                  });

                  try {


                    final int qty = int.parse(qtyController.text);

                    final String remark = remarkController.text.trim();

                    final request = ProductStatusRequest(
                      quantity: qty,
                      remark: remark,
                      action: widget.action,
                    );

                    final vm = ref.read(productProvider.notifier);

                    switch (widget.action) {

                      case ProductAction.lost:

                        await vm.markLost(

                          productId: widget.product.id,

                          request: request,

                        );

                        break;

                      case ProductAction.dead:

                        await vm.markDead(

                          productId: widget.product.id,

                          request: request,

                        );

                        break;

                      case ProductAction.repair:

                        await vm.sendRepair(

                          productId: widget.product.id,

                          request: request,

                        );

                        break;

                      case ProductAction.productreturn:

                        await vm.productRepair(

                          productId: widget.product.id,

                          request: request,

                        );

                        break;

                    }

                    await widget.onSuccess();

                    if (mounted) {

                      Navigator.pop(context);

                      ScaffoldMessenger.of(context).showSnackBar(

                        const SnackBar(

                          content: Text("Updated Successfully"),

                        ),

                      );

                    }

                  } catch (e) {

                    ScaffoldMessenger.of(context).showSnackBar(

                      SnackBar(

                        content: Text(e.toString()),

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
                    ? const CircularProgressIndicator()
                    : const Text("Submit"),

              ),

            ),

          ],

        ),

      ),

    );
  }
}