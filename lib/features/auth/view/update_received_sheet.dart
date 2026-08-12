import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/client_exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/update_payment_request_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/client_viemodel.dart';

class UpdateReceivedSheet extends ConsumerStatefulWidget {
  final String clientId;
  final String exhibitionId;
  final Stall stall;

  const UpdateReceivedSheet({
    super.key,
    required this.clientId,
    required this.exhibitionId,
    required this.stall,
  });

  @override
  ConsumerState<UpdateReceivedSheet> createState() =>
      _UpdateReceivedSheetState();
}

class _UpdateReceivedSheetState
    extends ConsumerState<UpdateReceivedSheet> {

  late TextEditingController receivedCtrl;

  bool loading = false;

  @override
  void initState() {
    super.initState();

    receivedCtrl = TextEditingController(
    //  text: widget.stall.receivedPayment.toStringAsFixed(0),
    );
  }

  @override
  void dispose() {
    receivedCtrl.dispose();
    super.dispose();
  }

  Future<void> updateReceived() async {

    if (receivedCtrl.text.trim().isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Received payment is required"),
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

          receivedPayment: double.parse(
            receivedCtrl.text,
          ),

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
              "Update Received Payment",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: receivedCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Received Payment",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 25),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(

                onPressed: loading ? null : updateReceived,

                child: loading
                    ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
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