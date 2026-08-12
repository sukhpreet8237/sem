import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/transporter_model.dart';
import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
import 'package:sem_group_new/features/auth/returntransportdocuments/incoming_form_notifier.dart';
import 'package:sem_group_new/features/auth/view/transport_letter_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/exhibition_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/transporter_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/warehouseviewmodel.dart';
import 'package:sem_group_new/shared/widgets/app_dropdown.dart';
import 'package:sem_group_new/utils/app_toast.dart';

class IncomingDocumentScreen extends ConsumerStatefulWidget {

  IncomingDocumentScreen({super.key,});

  @override
  ConsumerState<IncomingDocumentScreen> createState() => _IncomingDocumentScreenState();
}

class _IncomingDocumentScreenState extends ConsumerState<IncomingDocumentScreen> {

  final amountCtrl = TextEditingController();

  /// PURPOSE LIST
  final List<String> purposeList = ["Transportation"];

  /// DEFAULT SELECTED
  String selectedPurpose = "Transportation";

  @override

  void dispose() {
    amountCtrl.dispose();
    super.dispose();
  }




  @override
  Widget build(BuildContext context,) {

    final state = ref.watch(incomingFormProvider,);

    final exhibitions = ref.watch(exhibitionProvider,);

    final warehouses = ref.watch(warehouseProvider,);

    final transporters = ref.watch(transporterListProvider,);

     return PopScope(
        onPopInvokedWithResult: (didPop, result) {
          ref.invalidate(incomingFormProvider);
        },
        child: Scaffold(

      backgroundColor: const Color(0xFFF4F7FB),

      appBar: AppBar(elevation: 0, backgroundColor: Colors.white,

        centerTitle: false,
        title: const Text("Incoming Document",
          style: TextStyle(
            color: Colors.black,
            fontWeight:
            FontWeight.w700,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(

          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: EdgeInsets.fromLTRB(16, 16, 16, MediaQuery.of(context).viewInsets.bottom + 120,),
          child: Column(
            children: [

              /// EXHIBITION
              _modernCard(title: "Exhibition",
                child:
                AppDropdown<Exhibition>(value: state.exhibition,

                  label: "Select Exhibition",
                  prefixIcon: Icons.event_available_outlined,
                  searchHint: "Search exhibition...",

                  items: exhibitions,
                  itemLabel: (e) => e.name,

                  onChanged: (e) {

                    if (e == null) {
                      return;
                    }
                    ref.read(incomingFormProvider.notifier,).setExhibition(e,
                    );
                  },
                ),
              ),

              /// WAREHOUSE
              _modernCard(title: "Warehouse",

                child: AppDropdown<Warehouse>(value: state.warehouse,

                  label: "Select Warehouse",
                  prefixIcon: Icons.warehouse_outlined,
                  searchHint: "Search warehouse...",

                  items: warehouses,
                  itemLabel: (w) => w.name,

                  onChanged: (w) {

                    if (w == null) {
                      return;
                    }

                    ref.read(incomingFormProvider.notifier,).setWarehouse(w,);
                  },
                ),
              ),

              /// TRANSPORTER
              _modernCard(title: "Transporter",

                child: transporters.when(
                  data: (list) {
                    return AppDropdown<TransporterModel>(value: state.transporter,

                      label: "Select Transporter",
                      prefixIcon: Icons.local_shipping_outlined,
                      searchHint: "Search transporter...",

                      items: list,
                      itemLabel: (t) => t.name,

                      onChanged: (t) {

                        if (t == null) {
                          return;
                        }

                        ref.read(incomingFormProvider.notifier,).setTransporter(t,);
                      },
                    );
                  },

                  loading: () =>
                  const Center(
                    child: CircularProgressIndicator(),
                  ),

                  error: (_, __) =>
                  const Text("Failed to load transporters",
                  ),
                ),
              ),

              /// VEHICLE NUMBER
              _modernCard(
                title: "Vehicle Number",

                child: TextField(
                  decoration: _inputDecoration("Enter vehicle number",

                    icon: Icons.local_shipping_outlined,
                  ),

                  onChanged: (v) {

                    ref.read(incomingFormProvider.notifier,).setVehicle(v,);
                  },
                ),
              ),

              /// PURPOSE & CHARGES
              _modernCard(title: "Purpose & Charges",

                child: Column(children: [

                    /// PURPOSE DROPDOWN
                    AppDropdown<String>(
                      value: selectedPurpose,

                      label: "Select Purpose",
                      prefixIcon: Icons.sell_outlined,
                      searchHint: "Search purpose...",

                      items: purposeList,
                      itemLabel: (p) => p,

                      onChanged: (v) {

                        if (v == null) {
                          return;
                        }

                        setState(() {
                          selectedPurpose = v;
                        });
                      },
                    ),

                    const SizedBox(height: 14),

                    /// AMOUNT
                    TextField(controller: amountCtrl,

                      keyboardType: TextInputType.number,

                      decoration: _inputDecoration("Enter Amount",

                        icon: Icons.currency_rupee_rounded,
                      ),
                    ),

                    const SizedBox(height: 14),

                    /// ADD BUTTON
                    SizedBox(
                      width: double.infinity,

                      height: 54,

                      child: ElevatedButton.icon(
                        style: _buttonStyle(),

                        onPressed:
                            () {

                          FocusScope.of(context,).unfocus();

                          final amount = double.tryParse(amountCtrl.text.trim(),
                          );

                          /// VALIDATION
                          if (amount == null || amount <= 0) {

                            AppToast.error(
                              "Please enter valid amount",
                            );

                            return;
                          }

                          /// ADD PURPOSE
                          ref.read(incomingFormProvider.notifier,).addPurpose(selectedPurpose, amount,);

                          amountCtrl.clear();

                          AppToast.success(
                            "Purpose added successfully",
                          );

                          setState(() {});
                        },

                        icon: const Icon(Icons.add_rounded,),

                        label: const Text(
                          "Add Purpose",
                        ),
                      ),
                    ),

                    /// PURPOSE LIST
                    if (state.purposes.isNotEmpty)
                      Padding(padding: const EdgeInsets.only(top: 18,),

                        child: Column(children: state.purposes.asMap().entries.map((e) {

                              return Container(margin: const EdgeInsets.only(bottom: 12,),

                                padding: const EdgeInsets.all(16,),

                                decoration: BoxDecoration(gradient: LinearGradient(
                                    colors: [Colors.teal.shade50,
                                      Colors.blue.shade50,],
                                  ),

                                  borderRadius: BorderRadius.circular(18,),
                                ),

                                child: Row(
                                  children: [

                                    Container(padding: const EdgeInsets.all(10,),

                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(14,),
                                      ),

                                      child: const Icon(Icons.payments_outlined, color: Colors.teal,),
                                    ),

                                    const SizedBox(width: 14),

                                    Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,

                                        children: [

                                          Text(e.value['purpose'],

                                            style: const TextStyle(
                                              fontWeight: FontWeight.w700,

                                              fontSize: 15,
                                            ),
                                          ),

                                          const SizedBox(height: 4),

                                          Text("₹ ${e.value['amount']}",

                                            style: TextStyle(color: Colors.grey.shade700,),
                                          ),
                                        ],
                                      ),
                                    ),

                                    IconButton(onPressed: () {

                                        ref.read(incomingFormProvider.notifier,).removePurpose(e.key,);

                                        AppToast.success(
                                          "Purpose removed",
                                        );

                                        setState(() {});
                                      },

                                      icon:
                                      const Icon(Icons.delete_outline_rounded,

                                        color: Colors.red,
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            },
                          ).toList(),
                        ),
                      ),
                  ],
                ),
              ),

              /// PENDING ITEMS
              if (state.loading)
                const Padding(
                  padding: EdgeInsets.all(20,),

                  child: CircularProgressIndicator(),
                )

              else if (state.items.isNotEmpty)
                _modernCard(title: "Pending Items",

                  child: Column(children: state.items.asMap().entries.map((e) {

                        return Container(margin: const EdgeInsets.only(bottom: 14,),

                          padding: const EdgeInsets.all(16,),

                          decoration: BoxDecoration(color: Colors.grey.shade50,

                            borderRadius: BorderRadius.circular(18,),

                            border: Border.all(color: Colors.grey.shade200,),
                          ),

                          child: Column(crossAxisAlignment: CrossAxisAlignment.start,

                            children: [

                              Row(children: [

                                Container(padding: const EdgeInsets.all(10,),

                                    decoration: BoxDecoration(color: Colors.teal.shade50,

                                      borderRadius: BorderRadius.circular(14,),
                                    ),

                                    child: const Icon(Icons.inventory_2_outlined,

                                      color: Colors.teal,
                                    ),
                                  ),

                                  const SizedBox(width: 14),

                                  Expanded(child:
                                    Column(crossAxisAlignment: CrossAxisAlignment.start,

                                      children: [Text(e.value.productName,

                                          style: const TextStyle(
                                            fontSize: 15,

                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),

                                        const SizedBox(height: 6),

                                        Row(children: [
                                          _qtyChip("Total", e.value.totalQty.toString(),
                                            ),

                                            const SizedBox(width: 8),

                                            _qtyChip("Pending", e.value.pendingQty.toString(),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(height: 16),

                              Column(
                                children: [

                                  Row(
                                    children: [

                                      Expanded(
                                        child: TextField(

                                          keyboardType: TextInputType.number,

                                          decoration: _inputDecoration(
                                            "Return",
                                            icon: Icons.keyboard_return,
                                          ),

                                          onChanged: (v) {

                                            ref
                                                .read(incomingFormProvider.notifier)
                                                .updateReturnQty(
                                              e.key,
                                              int.tryParse(v) ?? 0,
                                            );

                                          },

                                        ),
                                      ),

                                      const SizedBox(width: 10),

                                      Expanded(
                                        child: TextField(

                                          keyboardType: TextInputType.number,

                                          decoration: _inputDecoration(
                                            "Lost",
                                            icon: Icons.warning_amber,
                                          ),

                                          onChanged: (v) {

                                            ref
                                                .read(incomingFormProvider.notifier)
                                                .updateLostQty(
                                              e.key,
                                              int.tryParse(v) ?? 0,
                                            );

                                          },

                                        ),
                                      ),

                                    ],
                                  ),

                                  const SizedBox(height: 12),

                                  Row(
                                    children: [

                                      Expanded(
                                        child: TextField(

                                          keyboardType: TextInputType.number,

                                          decoration: _inputDecoration(
                                            "Dead",
                                            icon: Icons.delete_outline,
                                          ),

                                          onChanged: (v) {

                                            ref
                                                .read(incomingFormProvider.notifier)
                                                .updateDeadQty(
                                              e.key,
                                              int.tryParse(v) ?? 0,
                                            );

                                          },

                                        ),
                                      ),

                                      const SizedBox(width: 10),

                                      Expanded(
                                        child: Container(),
                                      ),

                                    ],
                                  ),

                                  const SizedBox(height: 12),

                                  TextField(

                                    decoration: _inputDecoration(
                                      "Remark",
                                      icon: Icons.edit_note,
                                    ),

                                    maxLines: 2,

                                    onChanged: (v) {

                                      ref
                                          .read(incomingFormProvider.notifier)
                                          .updateRemark(
                                        e.key,
                                        v,
                                      );

                                    },

                                  ),

                                ],
                              )


                              // TextField(keyboardType: TextInputType.number,
                              //
                              //   decoration: _inputDecoration("Enter return quantity",
                              //
                              //     icon: Icons.keyboard_return_rounded,
                              //   ),
                              //
                              //   onChanged: (v) {
                              //
                              //     final qty = int.tryParse(v,) ?? 0;
                              //
                              //     if (qty > e.value.pendingQty) {
                              //
                              //       AppToast.error("Return quantity cannot exceed pending quantity",);
                              //       return;
                              //     }
                              //
                              //     ref.read(incomingFormProvider.notifier,).updateReturnQty(e.key, qty,
                              //     );
                              //   },
                              // ),
                            ],
                          ),
                        );
                      },
                    ).toList(),
                  ),
                ),

              const SizedBox(height: 24),
            ],
          ),
        ),
      ),

      /// SUBMIT BUTTON
      bottomNavigationBar:
      SafeArea(
        child: Padding(padding:
          const EdgeInsets.all(16),

          child: SizedBox(height: 56,

            child: ElevatedButton(
              style: _buttonStyle(),

              onPressed: state.isSubmitting ? null : () async {

                /// VALIDATIONS
                if (state.exhibition == null) {

                  AppToast.error("Please select exhibition",);

                  return;
                }

                if (state.warehouse == null) {
                  AppToast.error("Please select warehouse",);

                  return;
                }

                if (state.transporter == null) {

                  AppToast.error(
                    "Please select transporter",
                  );

                  return;
                }

                if (state.vehicleNo.trim().isEmpty) {

                  AppToast.error("Please enter vehicle number",);

                  return;
                }

                if (state.purposes.isEmpty) {

                  AppToast.error("Please add at least one purpose",);

                  return;
                }

                if (state.items.isEmpty) {

                  AppToast.error("No pending items found",);

                  return;
                }

                final hasReturnQty = state.items.any((e) => e.returnQty > 0,);

                if (!hasReturnQty) {

                  AppToast.error("Please enter return quantity",);

                  return;
                }

                final success =
                await ref.read(incomingFormProvider.notifier,).submit();

                if (!success) {
                  return;
                }

                /// CLEAR OLD FORM DATA
                ref.invalidate(incomingFormProvider,);

                if (context.mounted) {

                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) =>
                      const TransportLetterScreen(
                        isIncoming: true,
                      ),
                    ),
                  );



                // final success =
                // await ref
                //     .read(
                //   incomingFormProvider
                //       .notifier,
                // )
                //     .submit();
                //
                // if (!success) {
                //   return;
                // }
                //
                // if (context
                //     .mounted) {
                //
                //   Navigator.push(
                //     context,
                //
                //     MaterialPageRoute(
                //       builder: (_) =>
                //       const TransportLetterScreen(
                //         isIncoming:
                //         true,
                //       ),
                //     ),
                //   );
                }
              },

              child: state.isSubmitting ? const SizedBox(height: 22, width: 22,

                child: CircularProgressIndicator(
                  strokeWidth: 2.5,

                  color: Colors.white,
                ),
              )
                  : const Text("Submit Incoming",

                style: TextStyle(fontSize: 15,

                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ),
      ),
    ));
  }

  Widget _modernCard({required String title, required Widget child,}) {

    return Container(width: double.infinity,

      margin: const EdgeInsets.only(bottom: 16,),

      padding: const EdgeInsets.all(16,),

      decoration: BoxDecoration(color: Colors.white,

        borderRadius: BorderRadius.circular(22,),

        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.04,),

            blurRadius: 14,
          offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(title, style: const TextStyle(
              fontSize: 16,

              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 16),
          child,
        ],
      ),
    );
  }

  Widget _qtyChip(String title, String value,) {

    return Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6,),

      decoration: BoxDecoration(color: Colors.white,

        borderRadius: BorderRadius.circular(30,),

        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Text("$title : $value",

        style: const TextStyle(
          fontWeight: FontWeight.w600,
          fontSize: 12,
        ),
      ),
    );
  }

  InputDecoration _dropdownDecoration(String hint,) {

    return InputDecoration(hintText: hint,

      filled: true,

      fillColor: Colors.grey.shade50,

      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18,),

      border: OutlineInputBorder(borderRadius: BorderRadius.circular(18,),

        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(18,),

        borderSide: BorderSide(
          color: Colors.grey.shade300,
        ),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18,),

        borderSide: const BorderSide(color: Colors.teal, width: 1.5,),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint, {IconData? icon,}) {

    return InputDecoration(
      hintText: hint,

      prefixIcon: icon != null ? Icon(
        icon,
        color: Colors.teal,
      ) : null,
      filled: true,

      fillColor: Colors.grey.shade50,

      contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18,),

      border: OutlineInputBorder(borderRadius: BorderRadius.circular(18,),
        borderSide: BorderSide.none,
      ),

      enabledBorder:
      OutlineInputBorder(borderRadius: BorderRadius.circular(18,),

        borderSide: BorderSide(color: Colors.grey.shade300,),
      ),

      focusedBorder:
      OutlineInputBorder(
        borderRadius: BorderRadius.circular(18,),
        borderSide: const BorderSide(
          color: Colors.teal,
          width: 1.5,
        ),
      ),
    );
  }

  ButtonStyle _buttonStyle() {

    return ElevatedButton.styleFrom(
      backgroundColor: Colors.teal,

      foregroundColor: Colors.white,

      elevation: 0,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18,),
      ),
    );
  }
}






// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
// import 'package:sem_group_new/features/auth/model/transporter_model.dart';
// import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
// import 'package:sem_group_new/features/auth/returntransportdocuments/incoming_form_notifier.dart';
// import 'package:sem_group_new/features/auth/view/transport_letter_screen.dart';
// import 'package:sem_group_new/features/auth/viewmodel/exhibition_viewmodel.dart';
// import 'package:sem_group_new/features/auth/viewmodel/transporter_viewmodel.dart';
// import 'package:sem_group_new/features/auth/viewmodel/warehouseviewmodel.dart';
//
// class IncomingDocumentScreen extends ConsumerWidget {
//   const IncomingDocumentScreen({super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(incomingFormProvider);
//
//     final exhibitions = ref.watch(exhibitionProvider);
//     final warehouses = ref.watch(warehouseProvider);
//     final transporters = ref.watch(transporterListProvider);
//
//     return Scaffold(
//       appBar: AppBar(title: const Text("Incoming Document")),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//
//             /// 1️⃣ EXHIBITION
//             DropdownButtonFormField<Exhibition>(
//               decoration: const InputDecoration(labelText: "Exhibition"),
//               items: exhibitions.map((e) {
//                 return DropdownMenuItem(
//                   value: e,
//                   child: Text(e.name),
//                 );
//               }).toList(),
//               onChanged: (e) {
//                 if (e != null) {
//                   ref.read(incomingFormProvider.notifier).setExhibition(e);
//                 }
//               },
//             ),
//
//             const SizedBox(height: 12),
//
//             /// 2️⃣ WAREHOUSE
//             DropdownButtonFormField<Warehouse>(
//               decoration: const InputDecoration(labelText: "Warehouse"),
//               items: warehouses.map((w) {
//                 return DropdownMenuItem(
//                   value: w,
//                   child: Text(w.name),
//                 );
//               }).toList(),
//               onChanged: (w) {
//                 if (w != null) {
//                   ref.read(incomingFormProvider.notifier).setWarehouse(w);
//                 }
//               },
//             ),
//
//             const SizedBox(height: 12),
//
//             /// 3️⃣ TRANSPORTER
//             transporters.when(
//               data: (list) => DropdownButtonFormField<TransporterModel>(
//                 decoration: const InputDecoration(labelText: "Transporter"),
//                 items: list.map((t) {
//                   return DropdownMenuItem(
//                     value: t,
//                     child: Text(t.name),
//                   );
//                 }).toList(),
//                 onChanged: (t) {
//                   if (t != null) {
//                     ref
//                         .read(incomingFormProvider.notifier)
//                         .setTransporter(t);
//                   }
//                 },
//               ),
//               loading: () => const CircularProgressIndicator(),
//               error: (_, __) => const Text("Failed to load transporters"),
//             ),
//
//             const SizedBox(height: 12),
//
//             /// 4️⃣ VEHICLE
//             TextField(
//               decoration: const InputDecoration(labelText: "Vehicle No"),
//               onChanged: (v) =>
//                   ref.read(incomingFormProvider.notifier).setVehicle(v),
//             ),
//
//             const SizedBox(height: 20),
//
//             /// 5️⃣ PENDING ITEMS
//             ///
//
//
//             /// 5️⃣ PENDING ITEMS
//             if (state.loading)
//               const CircularProgressIndicator()
//             else if (state.items.isNotEmpty)
//               SingleChildScrollView(
//                 scrollDirection: Axis.horizontal,
//                 child: DataTable(
//                   columns: const [
//                     DataColumn(label: Text("Product")),
//                     DataColumn(label: Text("Total")),
//                     DataColumn(label: Text("Pending")),
//                     DataColumn(label: Text("Return")),
//                   ],
//                   rows: state.items.asMap().entries.map((e) {
//                     return DataRow(cells: [
//                       DataCell(Text(e.value.productName)),
//                       DataCell(Text("${e.value.totalQty}")),
//                       DataCell(Text("${e.value.pendingQty}")),
//                       DataCell(
//                         SizedBox(
//                           width: 80,
//                           child: TextField(
//                             keyboardType: TextInputType.number,
//                             decoration: const InputDecoration(
//                               border: OutlineInputBorder(),
//                               isDense: true,
//                             ),
//                             onChanged: (v) {
//                               ref
//                                   .read(incomingFormProvider.notifier)
//                                   .updateReturnQty(
//                                 e.key,
//                                 int.tryParse(v) ?? 0,
//                               );
//                             },
//                           ),
//                         ),
//                       ),
//                     ]);
//                   }).toList(),
//                 ),
//               ),
//
//             // if (state.loading)
//             //   const CircularProgressIndicator()
//             // else if (state.items.isNotEmpty)
//             //   DataTable(
//             //     columns: const [
//             //       DataColumn(label: Text("Product")),
//             //       DataColumn(label: Text("Total")),
//             //       DataColumn(label: Text("Pending")),
//             //       DataColumn(label: Text("Return")),
//             //     ],
//             //     rows: state.items.asMap().entries.map((e) {
//             //       return DataRow(cells: [
//             //         DataCell(Text(e.value.productName)),
//             //         DataCell(Text("${e.value.totalQty}")),
//             //         DataCell(Text("${e.value.pendingQty}")),
//             //         DataCell(
//             //           SizedBox(
//             //             width: 70,
//             //             child: TextField(
//             //               keyboardType: TextInputType.number,
//             //               decoration: const InputDecoration(
//             //                 border: OutlineInputBorder(),
//             //                 isDense: true,
//             //               ),
//             //               onChanged: (v) {
//             //                 ref
//             //                     .read(incomingFormProvider.notifier)
//             //                     .updateReturnQty(
//             //                   e.key,
//             //                   int.tryParse(v) ?? 0,
//             //                 );
//             //               },
//             //             ),
//             //           ),
//             //         ),
//             //       ]);
//             //     }).toList(),
//             //   ),
//
//             const SizedBox(height: 30),
//
//             /// 6️⃣ SUBMIT
//             ///
//             // ElevatedButton(
//             //   onPressed: state.items.isEmpty
//             //       ? null
//             //       : () async {
//             //     await ref
//             //         .read(incomingFormProvider.notifier)
//             //         .submit();
//             //
//             //     // ✅ SAME SCREEN, SAME PROVIDER
//             //     Navigator.push(
//             //       context,
//             //       MaterialPageRoute(
//             //         builder: (_) => const TransportLetterScreen(),
//             //       ),
//             //     );
//             //   },
//             //   child: const Text("Submit Incoming"),
//             // ),
//
//
//             ElevatedButton(
//               onPressed: (state.items.isEmpty || state.isSubmitting)
//                   ? null
//                   : () async {
//                 await ref.read(incomingFormProvider.notifier).submit();
//
//                 if (context.mounted) {
//
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const TransportLetterScreen(
//                         isIncoming: true,
//                       ),
//                     ),
//                   );
//
//                   // Navigator.push(
//                   //   context,
//                   //   MaterialPageRoute(
//                   //     builder: (_) => const TransportLetterScreen(),
//                   //   ),
//                   // );
//                 }
//               },
//               child: state.isSubmitting
//                   ? const SizedBox(
//                 height: 18,
//                 width: 18,
//                 child: CircularProgressIndicator(
//                   strokeWidth: 2,
//                   color: Colors.white,
//                 ),
//               )
//                   : const Text("Submit Incoming"),
//             ),
//
//           ],
//         ),
//       ),
//     );
//   }
// }
