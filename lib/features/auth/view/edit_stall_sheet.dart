import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/client_exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/update_stall-request_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/client_viemodel.dart';

class EditStallSheet extends ConsumerStatefulWidget {

  final String clientId;
  final String exhibitionId;
  final Stall stall;

  const EditStallSheet({
    super.key,
    required this.clientId,
    required this.exhibitionId,
    required this.stall,
  });

  @override
  ConsumerState<EditStallSheet> createState() =>
      _EditStallSheetState();
}

class _EditStallSheetState
    extends ConsumerState<EditStallSheet> {

  final stallNoCtrl = TextEditingController();

  final stallNameCtrl = TextEditingController();

  final stallSizeCtrl = TextEditingController();

  bool loading = false;

  @override
  void initState() {
    super.initState();

    stallNoCtrl.text = widget.stall.stallNo;

    stallNameCtrl.text = widget.stall.stallName;

    stallSizeCtrl.text = widget.stall.stallSize;
  }

  @override
  void dispose() {
    stallNoCtrl.dispose();
    stallNameCtrl.dispose();
    stallSizeCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Container(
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
              "Edit Stall",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: stallNoCtrl,
              decoration: const InputDecoration(
                labelText: "Stall No",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: stallNameCtrl,
              decoration: const InputDecoration(
                labelText: "Stall Name",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 15),

            TextField(
              controller: stallSizeCtrl,
              decoration: const InputDecoration(
                labelText: "Stall Size",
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

                  if (stallNoCtrl.text.trim().isEmpty ||
                      stallNameCtrl.text.trim().isEmpty ||
                      stallSizeCtrl.text.trim().isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("All fields are required"),
                      ),
                    );
                    return;
                  }

                  setState(() {
                    loading = true;
                  });

                  try {

                    await ref
                        .read(clientProvider.notifier)
                        .updateStall(

                      clientId: widget.clientId,

                      exhibitionId: widget.exhibitionId,

                      stallId: widget.stall.id,

                      request: UpdateStallRequest(

                        stallNo: stallNoCtrl.text.trim(),

                        stallName: stallNameCtrl.text.trim(),

                        stallSize: stallSizeCtrl.text.trim(),

                      ),
                    );

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Stall updated successfully"),
                      ),
                    );

                    if (mounted) {

                      ref.invalidate(
                        clientExhibitionsProvider(widget.clientId),
                      );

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
                },

                child: loading
                    ? const SizedBox(
                  height: 22,
                  width: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                    : const Text("Update Stall"),
              ),
            ),

          ],
        ),
      ),
    );
  }
}