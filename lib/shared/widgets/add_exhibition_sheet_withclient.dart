import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/add_exhibition_request_in_client.dart';
import 'package:sem_group_new/features/auth/viewmodel/client_viemodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/exhibition_viewmodel.dart';
import 'package:sem_group_new/shared/widgets/app_dropdown.dart';

class AddExhibitionSheet extends ConsumerStatefulWidget {
  final String clientId;

  const AddExhibitionSheet({
    super.key,
    required this.clientId,
  });

  @override
  ConsumerState<AddExhibitionSheet> createState() =>
      _AddExhibitionSheetState();
}

class _AddExhibitionSheetState extends ConsumerState<AddExhibitionSheet> {

  final _formKey = GlobalKey<FormState>();
  final stallNoCtrl = TextEditingController();
  final stallNameCtrl = TextEditingController();
  final stallSizeCtrl = TextEditingController();
  final dealCtrl = TextEditingController();
  final advanceCtrl = TextEditingController();
  final receivedCtrl = TextEditingController();

  bool loading = false;
  String? selectedExhibitionId;

  @override
  void dispose() {
    stallNoCtrl.dispose();
    stallNameCtrl.dispose();
    stallSizeCtrl.dispose();
    dealCtrl.dispose();
    advanceCtrl.dispose();
    receivedCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final exhibitions = ref.watch(exhibitionProvider);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),

        child: Form(
          key: _formKey,

          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,

              children: [

                const Text(
                  "Add Exhibition",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 25),

                AppDropdown<String>(
                  value: selectedExhibitionId,
                  label: "Select Exhibition",
                  prefixIcon: Icons.event_available_outlined,
                  searchHint: "Search exhibition...",
                  items: exhibitions.map((e) => e.id).toList(),
                  itemLabel: (id) =>
                      exhibitions.firstWhere((e) => e.id == id).name,
                  onChanged: (v) {
                    setState(() {
                      selectedExhibitionId = v;
                    });
                  },
                  validator: (v) =>
                  v == null ? "Select Exhibition" : null,
                ),

                const SizedBox(height: 15),

                _field(
                  controller: stallNoCtrl,
                  label: "Stall Number",
                ),

                const SizedBox(height: 15),

                _field(
                  controller: stallNameCtrl,
                  label: "Stall Name",
                ),

                const SizedBox(height: 15),

                _field(
                  controller: stallSizeCtrl,
                  label: "Stall Size",
                ),

                const SizedBox(height: 15),

                _field(
                  controller: dealCtrl,
                  label: "Deal Amount",
                  number: true,
                ),

                const SizedBox(height: 15),

                _field(
                  controller: advanceCtrl,
                  label: "Advance Payment",
                  number: true,
                ),

                const SizedBox(height: 15),

                // _field(
                //   controller: receivedCtrl,
                //   label: "Received Payment",
                //   number: true,
                // ),

                const SizedBox(height: 30),

                SizedBox(
                  width: double.infinity,
                  height: 50,

                  child: ElevatedButton(

                    onPressed: loading
                        ? null
                        : _save,

                    child: loading
                        ? const CircularProgressIndicator()
                        : const Text("SAVE"),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    bool number = false,
  }) {
    return TextFormField(
      controller: controller,

      keyboardType: number
          ? TextInputType.number
          : TextInputType.text,

      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(),
      ),

      validator: (v) {

        if (v == null || v.trim().isEmpty) {
          return "Required";
        }

        return null;
      },
    );
  }

  Future<void> _save() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    setState(() {
      loading = true;
    });

    try {

      final request = AddExhibitionRequest(
        stallNo: stallNoCtrl.text.trim(),
        stallName: stallNameCtrl.text.trim(),
        stallSize: stallSizeCtrl.text.trim(),
        dealAmount: double.tryParse(dealCtrl.text) ?? 0,
        advancePayment: double.tryParse(advanceCtrl.text) ?? 0,
        receivedPayment: double.tryParse(receivedCtrl.text) ?? 0,
      );

      await ref
          .read(clientProvider.notifier)
          .addClientToExhibition(
        clientId: widget.clientId,
        exhibitionId: selectedExhibitionId!,
        request: request,
      );

      if (mounted) {

        ref.invalidate(clientExhibitionsProvider(widget.clientId),);

        ref.invalidate(clientSummaryProvider(widget.clientId),);

        Navigator.pop(context, true);
      }
    } catch (e) {

      debugPrint(e.toString());

    } finally {

      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }
}