// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
// import 'package:sem_group_new/features/auth/model/product_model.dart';
// import 'package:sem_group_new/features/auth/model/transporter_model.dart';
// import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
// import 'package:sem_group_new/features/auth/transportdocuments/outgoing_form_provider.dart';
// import 'package:sem_group_new/features/auth/transportdocuments/submit_outgoing.dart';
// import 'package:sem_group_new/features/auth/view/transport_letter_screen.dart';
// import 'package:sem_group_new/features/auth/viewmodel/exhibition_viewmodel.dart';
// import 'package:sem_group_new/features/auth/viewmodel/product_viewmodel.dart';
// import 'package:sem_group_new/features/auth/viewmodel/transporter_viewmodel.dart';
// import 'package:sem_group_new/features/auth/viewmodel/warehouseviewmodel.dart';
//
//
//  const purposesList = [
//   'Transportation',
// ];
//
// class OutgoingFormScreen extends ConsumerStatefulWidget {
//   const OutgoingFormScreen({super.key});
//
//   @override
//   ConsumerState<OutgoingFormScreen> createState() =>
//       _OutgoingFormScreenState();
//
// }
//
// class _OutgoingFormScreenState
//     extends ConsumerState<OutgoingFormScreen> {
//
//   Product? selectedProduct;
//   final qtyCtrl = TextEditingController(text: "1");
//
//
//
//   String selectedPurpose = 'Transportation';
//   final purposeAmountCtrl = TextEditingController();
//
//   @override
//   void dispose() {
//     qtyCtrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final form = ref.watch(outgoingFormProvider);
//     final exhibitions = ref.watch(exhibitionProvider);
//     final warehouses = ref.watch(warehouseProvider);
//     final products = ref.watch(productProvider);
//     final transporters = ref.watch(transporterListProvider);
//
//     return Scaffold(
//       appBar: AppBar(title: const Text("Outgoing Document")),
//       body: SingleChildScrollView(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//
//             /// EXHIBITION
//             _card(
//               DropdownButtonFormField<Exhibition>(
//                 value: form.exhibition,
//                 hint: const Text("Select Exhibition"),
//                 items: exhibitions.map((e) =>
//                     DropdownMenuItem(
//                         value: e,
//                         child: Text(e.name))).toList(),
//                 onChanged: (e) =>
//                     ref.read(outgoingFormProvider.notifier)
//                         .setExhibition(e!),
//               ),
//             ),
//
//             /// TRANSPORTER
//             _card(
//               transporters.when(
//                 data: (list) => DropdownButtonFormField<TransporterModel>(
//                   value: form.transporter,
//                   hint: const Text("Select Transporter"),
//                   items: list.map((t) =>
//                       DropdownMenuItem(
//                           value: t,
//                           child: Text(t.name))).toList(),
//                   onChanged: (t) =>
//                       ref.read(outgoingFormProvider.notifier)
//                           .setTransporter(t!),
//                 ),
//                 loading: () => const CircularProgressIndicator(),
//                 error: (_, __) => const Text("Error"),
//               ),
//             ),
//
//             /// VEHICLE
//             _card(
//               TextField(
//                 decoration:
//                 const InputDecoration(labelText: "Vehicle No"),
//                 onChanged: (v) =>
//                     ref.read(outgoingFormProvider.notifier)
//                         .setVehicle(v),
//               ),
//             ),
//
//
//             /// REMARKS
//             _card(
//               TextField(
//                 maxLines: 3,
//                 decoration: const InputDecoration(
//                   labelText: "Remarks",
//                   hintText: "Enter remarks",
//                 ),
//                 onChanged: (v) => ref
//                     .read(outgoingFormProvider.notifier)
//                     .setRemarks(v),
//               ),
//             ),
//
//             /// PURPOSES
//             _card(
//               Column(
//                 children: [
//
//                   DropdownButtonFormField<String>(
//                     value: selectedPurpose,
//                     items: purposesList.map((p) {
//                       return DropdownMenuItem(
//                         value: p,
//                         child: Text(p),
//                       );
//                     }).toList(),
//                     onChanged: (v) {
//                       if (v != null) {
//                         setState(() {
//                           selectedPurpose = v;
//                         });
//                       }
//                     },
//                   ),
//
//                   const SizedBox(height: 10),
//
//                   TextField(
//                     controller: purposeAmountCtrl,
//                     keyboardType: TextInputType.number,
//                     decoration: const InputDecoration(
//                       labelText: "Purpose Amount",
//                     ),
//                   ),
//
//                   const SizedBox(height: 10),
//
//                   ElevatedButton(
//                     onPressed: () {
//                       final amount =
//                       double.tryParse(purposeAmountCtrl.text);
//
//                       if (amount == null || amount <= 0) {
//                         return;
//                       }
//
//                       ref
//                           .read(outgoingFormProvider.notifier)
//                           .addPurpose(
//                         selectedPurpose,
//                         amount,
//                       );
//
//                       purposeAmountCtrl.clear();
//                     },
//                     child: const Text("Add Purpose"),
//                   ),
//
//                   const SizedBox(height: 10),
//
//                   ...form.purposes.asMap().entries.map((e) {
//                     return ListTile(
//                       title: Text(e.value.purpose),
//                       subtitle: Text("₹${e.value.amount}"),
//                       trailing: IconButton(
//                         icon: const Icon(Icons.delete),
//                         onPressed: () {
//                           ref
//                               .read(outgoingFormProvider.notifier)
//                               .removePurpose(e.key);
//                         },
//                       ),
//                     );
//                   }),
//
//                 ],
//               ),
//             ),
//
//             /// WAREHOUSE
//             _card(
//               DropdownButtonFormField<Warehouse>(
//                 value: form.warehouse,
//                 hint: const Text("Select Warehouse"),
//                 items: warehouses.map((w) =>
//                     DropdownMenuItem(
//                         value: w,
//                         child: Text(w.name))).toList(),
//                 onChanged: (w) {
//                   if (w == null) return;
//
//                   setState(() {
//                     selectedProduct = null;
//                     qtyCtrl.text = "1";
//                   });
//
//                   ref.read(outgoingFormProvider.notifier)
//                       .setWarehouse(w);
//
//                   ref.read(productProvider.notifier)
//                       .loadProducts(w.id);
//                 },
//               ),
//             ),
//
//             /// PRODUCT SECTION
//             if (products.isNotEmpty)
//               _card(
//                 Column(
//                   crossAxisAlignment:
//                   CrossAxisAlignment.start,
//                   children: [
//
//                     DropdownButtonFormField<Product>(
//                       value: selectedProduct,
//                       hint: const Text("Select Product"),
//                       items: products.map((p) {
//                         final alreadyAdded =
//                         form.items.any((item) =>
//                         item.product.id == p.id);
//
//                         return DropdownMenuItem(
//                           value: p,
//                           child: Row(
//                             mainAxisAlignment:
//                             MainAxisAlignment
//                                 .spaceBetween,
//                             children: [
//                               Text(
//                                 p.name,
//                                 style: TextStyle(
//                                   color: alreadyAdded
//                                       ? Colors.grey
//                                       : Colors.black,
//                                 ),
//                               ),
//                               Text(
//                                 "Stock: ${p.totalNo}",
//                                 style: const TextStyle(
//                                     fontSize: 12,
//                                     color: Colors.blue),
//                               ),
//                             ],
//                           ),
//                         );
//                       }).toList(),
//                       onChanged: (p) {
//                         if (p == null) return;
//
//                         final alreadyAdded =
//                         form.items.any((item) =>
//                         item.product.id == p.id);
//
//                         if (alreadyAdded) {
//                           ScaffoldMessenger.of(context)
//                               .showSnackBar(
//                             const SnackBar(
//                               content: Text(
//                                   "Product already added"),
//                             ),
//                           );
//                           return;
//                         }
//
//                         setState(() {
//                           selectedProduct = p;
//                         });
//                       },
//                     ),
//
//                     const SizedBox(height: 6),
//
//                     if (selectedProduct != null)
//                       Text(
//                         "Available Quantity: ${selectedProduct!.totalNo}",
//                         style: const TextStyle(
//                             color: Colors.green,
//                             fontWeight:
//                             FontWeight.w600),
//                       ),
//
//                     const SizedBox(height: 8),
//
//                     TextField(
//                       controller: qtyCtrl,
//                       keyboardType:
//                       TextInputType.number,
//                       decoration:
//                       const InputDecoration(
//                         labelText: "Quantity",
//                       ),
//                     ),
//
//                     const SizedBox(height: 8),
//
//                     ElevatedButton(
//                       onPressed: () {
//                         if (selectedProduct ==
//                             null) return;
//
//                         final qty = int.tryParse(
//                             qtyCtrl.text) ??
//                             0;
//
//                         if (qty <= 0) return;
//
//                         if (qty >
//                             selectedProduct!.totalNo) {
//                           ScaffoldMessenger.of(
//                               context)
//                               .showSnackBar(
//                             const SnackBar(
//                               content: Text(
//                                   "Quantity exceeds available stock"),
//                             ),
//                           );
//                           return;
//                         }
//
//                         ref
//                             .read(
//                             outgoingFormProvider
//                                 .notifier)
//                             .addItem(
//                             selectedProduct!,
//                             qty);
//
//                         setState(() {
//                           selectedProduct = null;
//                           qtyCtrl.text = "1";
//                         });
//                       },
//                       child:
//                       const Text("Add Product"),
//                     )
//                   ],
//                 ),
//               ),
//
//             /// ADDED ITEMS
//             if (form.items.isNotEmpty)
//               Column(
//                 children: form.items
//                     .asMap()
//                     .entries
//                     .map((e) => Card(
//                   child: ListTile(
//                     title: Text(
//                         e.value.product.name),
//                     subtitle: Text(
//                         "Qty: ${e.value.quantity}"),
//                     trailing: IconButton(
//                       icon: const Icon(
//                           Icons.delete,
//                           color:
//                           Colors.red),
//                       onPressed: () =>
//                           ref.read(outgoingFormProvider.notifier)
//                               .removeItem(
//                               e.key),
//                     ),
//                   ),
//                 ))
//                     .toList(),
//               ),
//
//             const SizedBox(height: 20),
//
//             ElevatedButton(
//               onPressed: (form.items.isEmpty ||
//                   form.isLoading)
//                   ? null
//                   : () async {
//                 await submitOutgoing(ref);
//
//                 if (mounted) {
//
//                   Navigator.push(
//                     context,
//                     MaterialPageRoute(
//                       builder: (_) => const TransportLetterScreen(
//                         isIncoming: false,
//                       ),
//                     ),
//                   );
//                   // Navigator.push(
//                   //   context,
//                   //   MaterialPageRoute(
//                   //     builder: (_) =>
//                   //     const TransportLetterScreen(),
//                   //   ),
//                   // );
//                 }
//               },
//               child: form.isLoading
//                   ? const CircularProgressIndicator(
//                 color: Colors.white,
//               )
//                   : const Text(
//                   "Submit & Generate PDF"),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   Widget _card(Widget child) =>
//       Card(child: Padding(
//         padding: const EdgeInsets.all(12),
//         child: child,
//       ));
// }



















import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/model/product_model.dart';
import 'package:sem_group_new/features/auth/model/transporter_model.dart';
import 'package:sem_group_new/features/auth/model/warehouse_model.dart';
import 'package:sem_group_new/features/auth/transportdocuments/outgoing_form_provider.dart';
import 'package:sem_group_new/features/auth/transportdocuments/submit_outgoing.dart';
import 'package:sem_group_new/features/auth/view/transport_letter_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/exhibition_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/product_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/transporter_viewmodel.dart';
import 'package:sem_group_new/features/auth/viewmodel/warehouseviewmodel.dart';
import 'package:sem_group_new/shared/widgets/app_dropdown.dart';

const purposesList = [
  'Transportation',
];

class OutgoingFormScreen
    extends ConsumerStatefulWidget {

  const OutgoingFormScreen({
    super.key,
  });

  @override
  ConsumerState<OutgoingFormScreen>
  createState() =>
      _OutgoingFormScreenState();
}

class _OutgoingFormScreenState
    extends ConsumerState<OutgoingFormScreen> {

  Product? selectedProduct;

  final qtyCtrl =
  TextEditingController(
    text: "1",
  );

  String selectedPurpose =
      'Transportation';

  final purposeAmountCtrl =
  TextEditingController();


  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      final warehouse = ref.read(outgoingFormProvider).warehouse;

      if (warehouse != null) {
        ref.read(productProvider.notifier).loadProducts(warehouse.id);
      }
    });
  }

  @override
  void dispose() {

    qtyCtrl.dispose();
    purposeAmountCtrl.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final form =
    ref.watch(
      outgoingFormProvider,
    );

    final exhibitions =
    ref.watch(
      exhibitionProvider,
    );

    final warehouses =
    ref.watch(
      warehouseProvider,
    );

    final products =
    ref.watch(
      productProvider,
    );

    final transporters =
    ref.watch(
      transporterListProvider,
    );

    return PopScope(
        onPopInvokedWithResult: (didPop, result) {
          ref.invalidate(outgoingFormProvider);
        },
        child: Scaffold(
      backgroundColor:
      const Color(0xFFF6F8FB),

      appBar: AppBar(
        elevation: 0,
        backgroundColor:
        Colors.white,

        centerTitle: false,

        title: const Text(
          "Outgoing Document",

          style: TextStyle(
            color: Colors.black,
            fontWeight:
            FontWeight.w700,
          ),
        ),
      ),

      body: SafeArea(
        child:
        SingleChildScrollView(
          keyboardDismissBehavior:
          ScrollViewKeyboardDismissBehavior
              .onDrag,

          padding:
          EdgeInsets.fromLTRB(
            16,
            16,
            16,
            MediaQuery.of(context)
                .viewInsets
                .bottom +
                120,
          ),

          child: Column(
            children: [

              /// EXHIBITION
              _modernCard(
                title: "Exhibition",

                child:
                AppDropdown<Exhibition>(
                  value:
                  form.exhibition,

                  label: "Select Exhibition",
                  prefixIcon: Icons.event_available_outlined,
                  searchHint: "Search exhibition...",

                  items: exhibitions,
                  itemLabel: (e) => e.name,

                  onChanged: (e) {

                    if (e == null) {
                      return;
                    }

                    ref
                        .read(
                      outgoingFormProvider
                          .notifier,
                    )
                        .setExhibition(
                      e,
                    );
                  },
                ),
              ),

              /// TRANSPORTER
              _modernCard(
                title: "Transporter",

                child:
                transporters.when(
                  data: (list) {

                    return AppDropdown<TransporterModel>(
                      value:
                      form.transporter,

                      label: "Select Transporter",
                      prefixIcon: Icons.local_shipping_outlined,
                      searchHint: "Search transporter...",

                      items: list,
                      itemLabel: (t) => t.name,

                      onChanged: (t) {

                        if (t == null) {
                          return;
                        }

                        ref
                            .read(
                          outgoingFormProvider
                              .notifier,
                        )
                            .setTransporter(
                          t,
                        );
                      },
                    );
                  },

                  loading: () =>
                  const Center(
                    child:
                    CircularProgressIndicator(),
                  ),

                  error: (_, __) =>
                  const Text(
                    "Failed to load transporters",
                  ),
                ),
              ),

              /// VEHICLE
              _modernCard(
                title: "Vehicle Number",

                child: TextField(
                  decoration:
                  _inputDecoration(
                    "Enter vehicle number",
                  ),

                  onChanged: (v) {

                    ref
                        .read(
                      outgoingFormProvider
                          .notifier,
                    )
                        .setVehicle(
                      v,
                    );
                  },
                ),
              ),

              /// REMARKS
              _modernCard(
                title: "Remarks",

                child: TextField(
                  maxLines: 3,

                  decoration:
                  _inputDecoration(
                    "Enter remarks",
                  ),

                  onChanged: (v) {

                    ref.read(outgoingFormProvider.notifier,
                    )
                        .setRemarks(
                      v,
                    );
                  },
                ),
              ),

              /// PURPOSE
              _modernCard(
                title:
                "Purpose & Charges",

                child: Column(
                  children: [

                    AppDropdown<String>(
                      value:
                      selectedPurpose,

                      label: "Select Purpose",
                      prefixIcon: Icons.sell_outlined,
                      searchHint: "Search purpose...",

                      items: purposesList,
                      itemLabel: (p) => p,

                      onChanged: (v) {

                        if (v == null) {
                          return;
                        }

                        setState(() {
                          selectedPurpose =
                              v;
                        });
                      },
                    ),

                    const SizedBox(
                        height: 14),

                    TextField(
                      controller:
                      purposeAmountCtrl,

                      keyboardType:
                      TextInputType
                          .number,

                      decoration:
                      _inputDecoration(
                        "Enter Amount",
                      ),
                    ),

                    const SizedBox(
                        height: 14),

                    SizedBox(
                      width:
                      double.infinity,

                      height: 52,

                      child:
                      ElevatedButton
                          .icon(
                        style:
                        _buttonStyle(),

                        onPressed: () {

                          FocusScope.of(
                            context,
                          ).unfocus();

                          final amount =
                          double.tryParse(
                            purposeAmountCtrl
                                .text
                                .trim(),
                          );

                          if (amount ==
                              null ||
                              amount <=
                                  0) {

                            ScaffoldMessenger.of(
                                context)
                                .showSnackBar(
                              const SnackBar(
                                content:
                                Text(
                                  "Enter valid amount",
                                ),
                              ),
                            );

                            return;
                          }

                          ref
                              .read(
                            outgoingFormProvider
                                .notifier,
                          )
                              .addPurpose(
                            selectedPurpose,
                            amount,
                          );

                          purposeAmountCtrl
                              .clear();

                          setState(() {});
                        },

                        icon: const Icon(
                          Icons
                              .add_rounded,
                        ),

                        label: const Text(
                          "Add Purpose",
                        ),
                      ),
                    ),

                    if (form.purposes
                        .isNotEmpty)
                      Padding(
                        padding:
                        const EdgeInsets
                            .only(
                          top: 18,
                        ),

                        child: Column(
                          children:
                          form
                              .purposes
                              .asMap()
                              .entries
                              .map(
                                (e) {

                              return Container(
                                margin:
                                const EdgeInsets
                                    .only(
                                  bottom:
                                  10,
                                ),

                                padding:
                                const EdgeInsets
                                    .all(
                                  14,
                                ),

                                decoration:
                                BoxDecoration(
                                  color:
                                  Colors
                                      .teal
                                      .shade50,

                                  borderRadius:
                                  BorderRadius
                                      .circular(
                                    16,
                                  ),
                                ),

                                child: Row(
                                  children: [

                                    Expanded(
                                      child:
                                      Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,

                                        children: [

                                          Text(
                                            e.value.purpose,

                                            style:
                                            const TextStyle(
                                              fontWeight:
                                              FontWeight.w700,
                                            ),
                                          ),

                                          const SizedBox(
                                              height:
                                              4),

                                          Text(
                                            "₹${e.value.amount}",
                                          ),
                                        ],
                                      ),
                                    ),

                                    IconButton(
                                      onPressed:
                                          () {

                                        ref
                                            .read(
                                          outgoingFormProvider.notifier,
                                        )
                                            .removePurpose(
                                          e.key,
                                        );

                                        setState(
                                                () {});
                                      },

                                      icon:
                                      const Icon(
                                        Icons
                                            .delete_outline,
                                        color:
                                        Colors.red,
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

              /// WAREHOUSE
              _modernCard(
                title: "Warehouse",

                child:
                AppDropdown<Warehouse>(
                  value:
                  form.warehouse,

                  label: "Select Warehouse",
                  prefixIcon: Icons.warehouse_outlined,
                  searchHint: "Search warehouse...",

                  items: warehouses,
                  itemLabel: (w) => w.name,

                  onChanged: (w) {

                    if (w == null) {
                      return;
                    }

                    setState(() {

                      selectedProduct =
                      null;

                      qtyCtrl.text =
                      "1";
                    });

                    ref
                        .read(
                      outgoingFormProvider
                          .notifier,
                    )
                        .setWarehouse(
                      w,
                    );

                    ref
                        .read(
                      productProvider
                          .notifier,
                    )
                        .loadProducts(
                      w.id,
                    );
                  },
                ),
              ),

              /// PRODUCTS
              if (products.isNotEmpty)
                _modernCard(
                  title: "Products",

                  child: Column(
                    children: [

                      AppDropdown<Product>(
                        value:
                        selectedProduct,

                        label: "Select Product",
                        prefixIcon: Icons.inventory_2_outlined,
                        searchHint: "Search product...",

                        items: products,
                        itemLabel: (p) =>
                            "${p.name} (Stock: ${p.totalNo})",

                        onChanged: (p) {

                          if (p == null) {
                            return;
                          }

                          setState(() {
                            selectedProduct =
                                p;
                          });
                        },
                      ),

                      const SizedBox(
                          height: 14),

                      TextField(
                        controller:
                        qtyCtrl,

                        keyboardType:
                        TextInputType
                            .number,

                        decoration:
                        _inputDecoration(
                          "Quantity",
                        ),
                      ),

                      const SizedBox(
                          height: 14),

                      SizedBox(
                        width:
                        double.infinity,

                        height: 52,

                        child:
                        ElevatedButton
                            .icon(
                          style:
                          _buttonStyle(),

                          onPressed:
                              () {

                            if (selectedProduct ==
                                null) {
                              return;
                            }

                            final qty =
                                int.tryParse(
                                  qtyCtrl
                                      .text,
                                ) ??
                                    0;

                            if (qty <=
                                0) {
                              return;
                            }

                            ref
                                .read(
                              outgoingFormProvider
                                  .notifier,
                            )
                                .addItem(
                              selectedProduct!,
                              qty,
                            );

                            setState(() {

                              selectedProduct =
                              null;

                              qtyCtrl
                                  .text =
                              "1";
                            });
                          },

                          icon:
                          const Icon(
                            Icons
                                .add_shopping_cart_rounded,
                          ),

                          label:
                          const Text(
                            "Add Product",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

              /// ADDED PRODUCTS
              if (form.items.isNotEmpty)
                Column(
                  children:
                  form.items
                      .asMap()
                      .entries
                      .map(
                        (e) {

                      return Container(
                        margin:
                        const EdgeInsets
                            .only(
                          bottom: 12,
                        ),

                        padding:
                        const EdgeInsets
                            .all(14),

                        decoration:
                        BoxDecoration(
                          color:
                          Colors.white,

                          borderRadius:
                          BorderRadius
                              .circular(
                            18,
                          ),

                          boxShadow: [
                            BoxShadow(
                              color: Colors
                                  .black
                                  .withOpacity(
                                0.03,
                              ),

                              blurRadius:
                              10,

                              offset:
                              const Offset(
                                0,
                                4,
                              ),
                            ),
                          ],
                        ),

                        child: Row(
                          children: [

                            Expanded(
                              child:
                              Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [

                                  Text(
                                    e.value
                                        .product
                                        .name,

                                    style:
                                    const TextStyle(
                                      fontWeight:
                                      FontWeight.w700,
                                    ),
                                  ),

                                  const SizedBox(
                                      height:
                                      4),

                                  Text(
                                    "Qty: ${e.value.quantity}",
                                  ),
                                ],
                              ),
                            ),

                            IconButton(
                              onPressed:
                                  () {

                                ref
                                    .read(
                                  outgoingFormProvider.notifier,
                                )
                                    .removeItem(
                                  e.key,
                                );
                              },

                              icon:
                              const Icon(
                                Icons
                                    .delete_outline,
                                color:
                                Colors.red,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ).toList(),
                ),
            ],
          ),
        ),
      ),

      bottomNavigationBar:
      SafeArea(
        child: Padding(
          padding:
          const EdgeInsets
              .all(16),

          child: SizedBox(
            height: 56,

            child:
            ElevatedButton(
              style:
              _buttonStyle(),

              onPressed:
              (form.items
                  .isEmpty ||
                  form.isLoading)
                  ? null
                  : () async {

                await submitOutgoing(
                  ref,
                );

                if (mounted) {

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                      const TransportLetterScreen(
                        isIncoming:
                        false,
                      ),
                    ),
                  );
                }
              },

              child: form
                  .isLoading
                  ? const CircularProgressIndicator(
                color:
                Colors
                    .white,
              )
                  : const Text(
                "Submit & Generate PDF",

                style:
                TextStyle(
                  fontSize:
                  15,

                  fontWeight:
                  FontWeight
                      .w700,
                ),
              ),
            ),
          ),
        ),
      ),
    ));
  }

  Widget _modernCard({
    required String title,
    required Widget child,
  }) {

    return Container(
      width: double.infinity,

      margin:
      const EdgeInsets.only(
        bottom: 16,
      ),

      padding:
      const EdgeInsets.all(
        16,
      ),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius:
        BorderRadius.circular(
          20,
        ),

        boxShadow: [
          BoxShadow(
            color: Colors.black
                .withOpacity(
              0.03,
            ),

            blurRadius: 10,

            offset:
            const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Text(
            title,

            style:
            const TextStyle(
              fontSize: 15,

              fontWeight:
              FontWeight.w700,
            ),
          ),

          const SizedBox(
              height: 14),

          child,
        ],
      ),
    );
  }

  InputDecoration
  _dropdownDecoration(
      String hint,
      ) {

    return InputDecoration(
      hintText: hint,

      filled: true,

      fillColor:
      Colors.grey.shade50,

      contentPadding:
      const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),

      border:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          18,
        ),

        borderSide:
        BorderSide.none,
      ),

      enabledBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          18,
        ),

        borderSide:
        BorderSide(
          color:
          Colors.grey.shade300,
        ),
      ),

      focusedBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          18,
        ),

        borderSide:
        const BorderSide(
          color: Colors.teal,
          width: 1.5,
        ),
      ),
    );
  }

  InputDecoration
  _inputDecoration(
      String hint,
      ) {

    return InputDecoration(
      hintText: hint,

      filled: true,

      fillColor:
      Colors.grey.shade50,

      contentPadding:
      const EdgeInsets.symmetric(
        horizontal: 18,
        vertical: 18,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18,),

        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18,),

        borderSide:
        BorderSide(
          color: Colors.grey.shade300,
        ),
      ),

      focusedBorder:
      OutlineInputBorder(
        borderRadius:
        BorderRadius.circular(
          18,
        ),

        borderSide:
        const BorderSide(
          color: Colors.teal,
          width: 1.5,
        ),
      ),
    );
  }

  ButtonStyle _buttonStyle() {

    return ElevatedButton.styleFrom(
      backgroundColor:
      Colors.teal,

      foregroundColor: Colors.white,

      elevation: 0,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(
          16,
        ),
      ),
    );
  }
}

