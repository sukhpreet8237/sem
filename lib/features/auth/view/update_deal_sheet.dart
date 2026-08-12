import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/client_exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/update_payment_request_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/client_viemodel.dart';

class UpdateDealSheet extends ConsumerStatefulWidget {
  final String clientId;
  final String exhibitionId;
  final Stall stall;

  const UpdateDealSheet({
    super.key,
    required this.clientId,
    required this.exhibitionId,
    required this.stall,
  });

  @override
  ConsumerState<UpdateDealSheet> createState() =>
      _UpdateDealSheetState();
}

class _UpdateDealSheetState
    extends ConsumerState<UpdateDealSheet> {

  late TextEditingController dealCtrl;
  late TextEditingController advanceCtrl;

  bool loading = false;

  @override
  void initState() {
    super.initState();

    dealCtrl = TextEditingController(
     // text: widget.stall.dealAmount.toStringAsFixed(0),
    );

    advanceCtrl = TextEditingController(
      //text: widget.stall.advancePayment.toStringAsFixed(0),
    );
  }

  @override
  void dispose() {
    dealCtrl.dispose();
    advanceCtrl.dispose();
    super.dispose();
  }

  Future<void> update() async {

    if (dealCtrl.text.isEmpty || advanceCtrl.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Both fields are required"),
        ),
      );
      return;
    }

    setState(() {
      loading = true;
    });

    try {

      await ref.read(clientProvider.notifier).updatePayment(

        clientId: widget.clientId,

        exhibitionId: widget.exhibitionId,

        stallId: widget.stall.id,

        request: UpdatePaymentRequest(

          dealAmount: double.parse(dealCtrl.text),

          advancePayment: double.parse(advanceCtrl.text),

        ),
      );

      ref.invalidate(
        clientExhibitionsProvider(widget.clientId),
      );

      if (mounted) {
        Navigator.pop(context);
      }

    } catch (e) {

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );

    } finally {

      if (mounted) {
        setState(() {
          loading = false;
        });
      }

    }

  }

  @override
  Widget build(BuildContext context) {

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

            const Text(
              "Update Deal",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: dealCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Deal Amount",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: advanceCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Advance Payment",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(

                onPressed: loading ? null : update,

                child: loading
                    ? const CircularProgressIndicator(
                  color: Colors.white,
                )
                    : const Text("Update"),
              ),
            ),

          ],
        ),
      ),
    );
  }
}