import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/financeVendor/finance_vendor_provider.dart';

class AddPaymentSheet
    extends ConsumerStatefulWidget {

  final String vendorId;

  const AddPaymentSheet({
    super.key,
    required this.vendorId,
  });

  @override
  ConsumerState<AddPaymentSheet>
  createState() =>
      _AddPaymentSheetState();
}

class _AddPaymentSheetState
    extends ConsumerState<AddPaymentSheet> {

  final amountController =
  TextEditingController();

  DateTime selectedDate =
  DateTime.now();

  final formKey =
  GlobalKey<FormState>();

  Future<void> submit() async {

    if (!formKey.currentState!
        .validate()) {
      return;
    }

    final success = await ref
        .read(financeVendorProvider.notifier,)
        .addPayment(
      vendorId:
      widget.vendorId,

      paidAmount:
      amountController.text,

      paidDate:
      "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}",
    );

    if (success && mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom:
          MediaQuery.of(context)
              .viewInsets
              .bottom +
              24,
        ),

        child: Form(
          key: formKey,

          child: Column(
            mainAxisSize:
            MainAxisSize.min,

            children: [

              const Text(
                "Add Payment",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              TextFormField(
                controller:
                amountController,

                keyboardType:
                TextInputType
                    .number,

                validator: (v) =>
                v == null ||
                    v.isEmpty
                    ? "Enter amount"
                    : null,

                decoration:
                const InputDecoration(
                  labelText:
                  "Paid Amount",

                  border:
                  OutlineInputBorder(),
                ),
              ),

              const SizedBox(
                height: 16,
              ),

              ListTile(
                title:
                const Text(
                  "Payment Date",
                ),

                subtitle: Text(
                  "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                ),

                trailing:
                const Icon(
                  Icons.calendar_month,
                ),

                onTap: () async {

                  final date =
                  await showDatePicker(
                    context:
                    context,

                    firstDate:
                    DateTime(2020),

                    lastDate:
                    DateTime(2035),

                    initialDate:
                    selectedDate,
                  );

                  if (date != null) {
                    setState(() {
                      selectedDate =
                          date;
                    });
                  }
                },
              ),

              const SizedBox(
                height: 24,
              ),

              SizedBox(
                width:
                double.infinity,

                height: 55,

                child:
                ElevatedButton(
                  onPressed:
                  submit,

                  child:
                  const Text(
                    "Submit Payment",
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}