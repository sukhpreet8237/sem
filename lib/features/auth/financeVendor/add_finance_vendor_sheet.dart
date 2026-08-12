import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/financeVendor/finance_vendor_provider.dart';
import 'package:sem_group_new/features/auth/viewmodel/vendor_viewmodel.dart';
import 'package:sem_group_new/shared/widgets/app_dropdown.dart';

class AddFinanceVendorSheet
    extends ConsumerStatefulWidget {

  final String? vendorId;

  const AddFinanceVendorSheet({
    super.key,
    this.vendorId,
  });

  @override
  ConsumerState<AddFinanceVendorSheet>
  createState() =>
      _AddFinanceVendorSheetState();
}

class _AddFinanceVendorSheetState
    extends ConsumerState<AddFinanceVendorSheet> {

  final formKey =
  GlobalKey<FormState>();

  final taxableController =
  TextEditingController();

  String? selectedVendorId;

  DateTime selectedDate =
  DateTime.now();

  String selectedRate = "5";

  double gstAmount = 0;

  @override
  void initState() {
    super.initState();

    selectedVendorId =
        widget.vendorId;

    Future.microtask(() {
      ref
          .read(
        vendorProvider.notifier,
      )
          .loadVendors();
    });

    taxableController.addListener(
      calculateGST,
    );
  }

  void calculateGST() {
    final amount =
        double.tryParse(
          taxableController.text,
        ) ??
            0;

    gstAmount =
        amount *
            (double.parse(
              selectedRate,
            ) /
                100);

    setState(() {});
  }

  Future<void> submit() async {

    if (!formKey.currentState!
        .validate()) {
      return;
    }

    final success = await ref
        .read(
      financeVendorProvider
          .notifier,
    )
        .createVendorEntry(
      vendorId:
      selectedVendorId!,
      taxableAmount:
      taxableController.text,
      rate: selectedRate,
      date:
      "${selectedDate.year}-${selectedDate.month.toString().padLeft(2, '0')}-${selectedDate.day.toString().padLeft(2, '0')}",
    );

    if (success && mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {

    final vendors =
    ref.watch(vendorProvider);

    final financeVendors = vendors.where(
          (e) =>
      e.category.toLowerCase().trim() ==
          "finance vendor",
    ).toList();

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

          child: SingleChildScrollView(
            child: Column(
              mainAxisSize:
              MainAxisSize.min,

              children: [

                const Text(
                  "Add Taxable Entry",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                AppDropdown<String>(
                  value: selectedVendorId,
                  label: "Select Finance Vendor",
                  prefixIcon: Icons.business,
                  searchHint: "Search vendor...",
                  items: financeVendors.map((v) => v.id).toList(),
                  itemLabel: (id) => financeVendors
                      .firstWhere((e) => e.id == id)
                      .vendorName,
                  onChanged: (selected) {
                    if (selected != null) {
                      setState(() {
                        selectedVendorId = selected;
                      });
                    }
                  },
                ),

                const SizedBox(
                  height: 14,
                ),

                TextFormField(
                  controller:
                  taxableController,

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
                    "Taxable Amount",
                    border:
                    OutlineInputBorder(),
                  ),
                ),

                const SizedBox(
                  height: 14,
                ),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "GST Rate",
                    style: TextStyle(
                      color: Colors.grey.shade700,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: List.generate(
                    15,
                        (index) {
                      final rate =
                          "${index + 1}";

                      return ChoiceChip(
                        label: Text("$rate%"),
                        selected:
                        selectedRate == rate,
                        onSelected: (_) {
                          setState(() {
                            selectedRate = rate;
                          });

                          calculateGST();
                        },
                      );
                    },
                  ),
                ),

                const SizedBox(
                  height: 14,
                ),

                ListTile(
                  title:
                  const Text(
                    "Date",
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
                      DateTime(
                          2020),

                      lastDate:
                      DateTime(
                          2035),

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
                  height: 20,
                ),

                Container(
                  width:
                  double.infinity,

                  padding:
                  const EdgeInsets
                      .all(16),

                  decoration:
                  BoxDecoration(
                    color: Colors
                        .teal
                        .shade50,

                    borderRadius:
                    BorderRadius
                        .circular(
                      14,
                    ),
                  ),

                  child: Text(
                    "GST Amount : ₹${gstAmount.toStringAsFixed(0)}",
                    style:
                    const TextStyle(
                      fontSize: 18,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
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
                      "Create Entry",
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}