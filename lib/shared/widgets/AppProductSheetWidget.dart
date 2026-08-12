
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/auth/model/product_model.dart';
import '../../features/auth/viewmodel/category_viemodel.dart';
import '../../features/auth/viewmodel/product_viewmodel.dart';

class AddProductSheet extends ConsumerStatefulWidget {

  final String warehouseId;

  final Product? product;

  const AddProductSheet({
    super.key,
    required this.warehouseId,
    this.product,
  });

  @override
  ConsumerState<AddProductSheet> createState() =>
      _AddProductSheetState();
}

class _AddProductSheetState
    extends ConsumerState<AddProductSheet> {
  final _formKey = GlobalKey<FormState>();

  final nameCtrl = TextEditingController();
  final qtyCtrl = TextEditingController();

  bool get isEdit => widget.product != null;

  bool loading = false;

  String unit = "pcs";
  String? selectedCategoryId;

  final units = [
    "pcs",
    "kg",
    "litre",
    "meter",
    "box",
    "packet",
    "dozen",
    "sqft.",
    "sqmtr.",
    "set",
    "roll",
    "pair",
    "other",
  ];

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {

      final state = ref.read(categoryProvider);

      if (state.categories.isEmpty) {

        await ref
            .read(categoryProvider.notifier)
            .loadCategories();

      }

      if (isEdit) {

        nameCtrl.text = widget.product!.name;

        qtyCtrl.text =
            widget.product!.noOfItem.toString();

        unit = widget.product!.unit;

        selectedCategoryId =
            widget.product!.category;

        setState(() {});
      }

    });
  }
  Future<void> _submit() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (selectedCategoryId == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please select category",
          ),
        ),
      );

      return;
    }

    setState(() {
      loading = true;
    });

    bool success = false;

    try {

      if (isEdit) {

        success = await ref
            .read(productProvider.notifier)
            .updateProduct(

          warehouseId: widget.warehouseId,

          productId: widget.product!.id,

          name: nameCtrl.text.trim(),

          noOfItem:
          int.parse(qtyCtrl.text.trim()),

          category: selectedCategoryId!,

          unit: unit,
        );

      } else {

        await ref
            .read(productProvider.notifier)
            .addProductAndAttach(

          warehouseId: widget.warehouseId,

          productBody: {

            "name": nameCtrl.text.trim(),

            "no_of_item":
            qtyCtrl.text.trim(),

            "category":
            selectedCategoryId,

            "unit": unit,

            "warehouse":
            widget.warehouseId,

          },
        );

        success = true;
      }

    } catch (e) {

      success = false;

    }

    if (mounted) {

      setState(() {
        loading = false;
      });

    }

    if (!mounted) return;

    if (success) {

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(

          content: Text(

            isEdit
                ? "Product updated successfully"

                : "Product added successfully",

          ),

        ),

      );

    } else {

      ScaffoldMessenger.of(context).showSnackBar(

        SnackBar(

          content: Text(

            isEdit

                ? "Failed to update product"

                : "Failed to add product",

          ),

        ),

      );

    }

  }

  @override
  void dispose() {
    nameCtrl.dispose();
    qtyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final categoryState = ref.watch(categoryProvider);

    return SafeArea(
      child: Container(
        color: Colors.grey.shade100,
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom:
            MediaQuery
                .of(context)
                .viewInsets
                .bottom +
                MediaQuery
                    .of(context)
                    .padding
                    .bottom +
                20,
          ),
          child: Form(
            key: _formKey,
            child: ListView(
              shrinkWrap: true,
              physics:
              const BouncingScrollPhysics(),
              children: [
                Center(
                  child: Container(
                    width: 50,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius:
                      BorderRadius.circular(20),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                Text(
                  isEdit
                      ? "Update Product"
                      : "Add Product",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 24),

                _field(
                  nameCtrl,
                  "Product Name",
                ),

                _field(
                  qtyCtrl,
                  "Quantity",
                  isNumber: true,
                ),

                const SizedBox(height: 4),

                categoryState.loading
                    ? const Padding(
                  padding:
                  EdgeInsets.all(24),
                  child: Center(
                    child:
                    CircularProgressIndicator(),
                  ),
                )
                    : _buildSelector(
                  title: "Category",
                  value: selectedCategoryId == null
                      ? "Select Category"
                      :categoryState.categories
                      .firstWhere(
                        (e) => e.id == selectedCategoryId,
                  ).category,
                  icon: Icons
                      .category_outlined,
                  onTap:
                  _showCategorySheet,
                ),

                _buildSelector(
                  title: "Unit",
                  value: unit,
                  icon: Icons.straighten,
                  onTap: _showUnitSheet,
                ),

                const SizedBox(height: 24),

                SizedBox(
                  height: 56,
                  child: FilledButton.icon(
                    icon: const Icon(
                      Icons.save_outlined,
                    ),
                    label: Text(
                      isEdit
                          ? "Update Product"
                          : "Save Product",
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                    style:
                    FilledButton.styleFrom(
                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(
                          18,
                        ),
                      ),
                    ),
                    // onPressed: () {
                    //   if (!_formKey
                    //       .currentState!
                    //       .validate()) {
                    //     return;
                    //   }
                    //
                    //   if (selectedCategoryId ==
                    //       null) {
                    //     ScaffoldMessenger.of(
                    //       context,
                    //     ).showSnackBar(
                    //       const SnackBar(
                    //         content: Text(
                    //           "Please select category",
                    //         ),
                    //       ),
                    //     );
                    //     return;
                    //   }
                    //
                    //   final notifier = ref.read(
                    //     productProvider
                    //         .notifier,
                    //   );
                    //
                    //   Navigator.pop(context);
                    //
                    //   notifier
                    //       .addProductAndAttach(
                    //     warehouseId:
                    //     widget.warehouseId,
                    //     productBody: {
                    //       "name": nameCtrl.text
                    //           .trim(),
                    //       "no_of_item":
                    //       qtyCtrl.text
                    //           .trim(),
                    //       "category":
                    //       selectedCategoryId,
                    //       "unit": unit,
                    //       "warehouse": widget
                    //           .warehouseId,
                    //     },
                    //   );
                    // },

                    onPressed: loading ? null : _submit,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }



  Future<void> _showCategorySheet() async {
    final searchCtrl = TextEditingController();

    final categoryState = ref.read(categoryProvider);

    final selected =
    await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final filtered = categoryState.categories.where((e) {
              return e.category
                  .toLowerCase()
                  .contains(searchCtrl.text.toLowerCase());
            }).toList();

            return SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 12),

                  Container(
                    width: 50,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius:
                      BorderRadius.circular(20),
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    "Select Category",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Padding(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    child: TextField(
                      controller: searchCtrl,
                      decoration: InputDecoration(
                        hintText:
                        "Search category...",
                        prefixIcon:
                        const Icon(Icons.search),
                        filled: true,
                        fillColor:
                        Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                              16),
                          borderSide:
                          BorderSide.none,
                        ),
                      ),
                      onChanged: (_) {
                        setModalState(() {});
                      },
                    ),
                  ),

                  const SizedBox(height: 12),

                  Expanded(
                    child: ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (_, index) {
                        final cat =
                        filtered[index];

                        final isSelected = selectedCategoryId == cat.id;
                        return ListTile(
                          leading: const Icon(
                            Icons.category_outlined,
                            color: Colors.teal,
                          ),
                          title: Text(cat.category),
                          trailing: isSelected
                              ? const Icon(
                            Icons.check_circle,
                            color: Colors.teal,
                          )
                              : null,
                          onTap: () {
                            Navigator.pop(
                              context,
                              cat.id,
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (selected != null) {
      setState(() {
        selectedCategoryId = selected;
      });
    }
  }


  Future<void> _showUnitSheet() async {
    final searchCtrl = TextEditingController();

    final selected =
    await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final filtered = units.where((u) {
              return u
                  .toLowerCase()
                  .contains(
                searchCtrl.text.toLowerCase(),
              );
            }).toList();

            return SafeArea(
              child: Column(
                children: [
                  const SizedBox(height: 12),

                  Container(
                    width: 50,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade300,
                      borderRadius:
                      BorderRadius.circular(20),
                    ),
                  ),

                  const SizedBox(height: 16),

                  const Text(
                    "Select Unit",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                    ),
                  ),

                  const SizedBox(height: 16),

                  Padding(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),
                    child: TextField(
                      controller: searchCtrl,
                      decoration: InputDecoration(
                        hintText: "Search unit...",
                        prefixIcon:
                        const Icon(Icons.search),
                        filled: true,
                        fillColor:
                        Colors.grey.shade100,
                        border: OutlineInputBorder(
                          borderRadius:
                          BorderRadius.circular(
                              16),
                          borderSide:
                          BorderSide.none,
                        ),
                      ),
                      onChanged: (_) {
                        setModalState(() {});
                      },
                    ),
                  ),

                  const SizedBox(height: 12),

                  Expanded(
                    child: ListView.builder(
                      itemCount: filtered.length,
                      itemBuilder: (_, index) {
                        final item =
                        filtered[index];

                        return ListTile(
                          leading: const Icon(
                            Icons.straighten,
                            color: Colors.teal,
                          ),
                          title: Text(item),
                          onTap: () {
                            Navigator.pop(
                              context,
                              item,
                            );
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );

    if (selected != null) {
      setState(() {
        unit = selected;
      });
    }
  }
  Widget _buildSelector({
    required String title,
    required String value,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 14,
      ),
      child: InkWell(
        borderRadius:
        BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding:
          const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
            BorderRadius.circular(18),
            border: Border.all(
              color: Colors.grey.shade200,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black
                    .withOpacity(.03),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: Colors.teal,
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors
                            .grey.shade600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      value,
                      style:
                      const TextStyle(
                        fontWeight:
                        FontWeight.w600,
                        fontSize: 15,
                      ),
                    ),
                  ],
                ),
              ),

              const Icon(
                Icons
                    .keyboard_arrow_down_rounded,
              ),
            ],
          ),
        ),
      ),
    );
  }


  Widget _field(
      TextEditingController controller,
      String label, {
        bool isNumber = false,
      }) {
    return Padding(
      padding:
      const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber
            ? TextInputType.number
            : TextInputType.text,
        validator: (v) {

          if (!isEdit &&
              (v == null || v.trim().isEmpty)) {
            return "Required";
          }

          return null;
        },
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: Colors.white,

          prefixIcon: Icon(
            isNumber
                ? Icons.numbers_rounded
                : Icons.inventory_2_outlined,
            color: Colors.teal,
          ),

          border: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(18),
            borderSide: BorderSide.none,
          ),

          enabledBorder:
          OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(18),
            borderSide: BorderSide(
              color: Colors.grey.shade200,
            ),
          ),

          focusedBorder:
          OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(18),
            borderSide:
            const BorderSide(
              color: Colors.teal,
              width: 1.2,
            ),
          ),
        ),
      ),
    );
  }}












//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
//
// import '../../features/auth/viewmodel/category_viemodel.dart';
// import '../../features/auth/viewmodel/product_viewmodel.dart';
//
// class AddProductSheet extends ConsumerStatefulWidget {
//   final String warehouseId;
//
//   const AddProductSheet({
//     super.key,
//     required this.warehouseId,
//   });
//
//   @override
//   ConsumerState<AddProductSheet> createState() =>
//       _AddProductSheetState();
// }
//
// class _AddProductSheetState
//     extends ConsumerState<AddProductSheet> {
//   final _formKey = GlobalKey<FormState>();
//
//   final nameCtrl = TextEditingController();
//   final qtyCtrl = TextEditingController();
//
//   String unit = "pcs";
//   String? selectedCategoryId;
//
//   final units = [
//     "pcs",
//     "kg",
//     "litre",
//     "meter",
//     "box",
//     "packet",
//     "dozen",
//     "sqft.",
//     "sqmtr.",
//     "set",
//     "roll",
//     "pair",
//     "other",
//   ];
//
//   @override
//   void initState() {
//     super.initState();
//
//     Future.microtask(() {
//       final state = ref.read(categoryProvider);
//
//       if (state.categories.isEmpty) {
//         ref
//             .read(categoryProvider.notifier)
//             .loadCategories();
//       }
//     });
//   }
//
//   @override
//   void dispose() {
//     nameCtrl.dispose();
//     qtyCtrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final categoryState = ref.watch(categoryProvider);
//
//     return SafeArea(
//       child: Container(
//         color: Colors.grey.shade100,
//         child: Padding(
//           padding: EdgeInsets.only(
//             left: 20,
//             right: 20,
//             top: 20,
//             bottom:
//             MediaQuery
//                 .of(context)
//                 .viewInsets
//                 .bottom +
//                 MediaQuery
//                     .of(context)
//                     .padding
//                     .bottom +
//                 20,
//           ),
//           child: Form(
//             key: _formKey,
//             child: ListView(
//               shrinkWrap: true,
//               physics:
//               const BouncingScrollPhysics(),
//               children: [
//                 Center(
//                   child: Container(
//                     width: 50,
//                     height: 5,
//                     decoration: BoxDecoration(
//                       color: Colors.grey.shade300,
//                       borderRadius:
//                       BorderRadius.circular(20),
//                     ),
//                   ),
//                 ),
//
//                 const SizedBox(height: 20),
//
//                 const Text(
//                   "Add Product",
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     fontSize: 22,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//
//                 const SizedBox(height: 24),
//
//                 _field(
//                   nameCtrl,
//                   "Product Name",
//                 ),
//
//                 _field(
//                   qtyCtrl,
//                   "Quantity",
//                   isNumber: true,
//                 ),
//
//                 const SizedBox(height: 4),
//
//                 categoryState.loading
//                     ? const Padding(
//                   padding:
//                   EdgeInsets.all(24),
//                   child: Center(
//                     child:
//                     CircularProgressIndicator(),
//                   ),
//                 )
//                     : _buildSelector(
//                   title: "Category",
//                   value:
//                   selectedCategoryId ==
//                       null
//                       ? "Select Category"
//                       : categoryState
//                       .categories
//                       .firstWhere(
//                         (e) =>
//                     e['_id'] ==
//                         selectedCategoryId,
//                   )[
//                   'category'],
//                   icon: Icons
//                       .category_outlined,
//                   onTap:
//                   _showCategorySheet,
//                 ),
//
//                 _buildSelector(
//                   title: "Unit",
//                   value: unit,
//                   icon: Icons.straighten,
//                   onTap: _showUnitSheet,
//                 ),
//
//                 const SizedBox(height: 24),
//
//                 SizedBox(
//                   height: 56,
//                   child: FilledButton.icon(
//                     icon: const Icon(
//                       Icons.save_outlined,
//                     ),
//                     label: const Text(
//                       "Save Product",
//                       style: TextStyle(
//                         fontWeight:
//                         FontWeight.w600,
//                         fontSize: 15,
//                       ),
//                     ),
//                     style:
//                     FilledButton.styleFrom(
//                       shape:
//                       RoundedRectangleBorder(
//                         borderRadius:
//                         BorderRadius.circular(
//                           18,
//                         ),
//                       ),
//                     ),
//                     onPressed: () {
//                       if (!_formKey
//                           .currentState!
//                           .validate()) {
//                         return;
//                       }
//
//                       if (selectedCategoryId ==
//                           null) {
//                         ScaffoldMessenger.of(
//                           context,
//                         ).showSnackBar(
//                           const SnackBar(
//                             content: Text(
//                               "Please select category",
//                             ),
//                           ),
//                         );
//                         return;
//                       }
//
//                       final notifier = ref.read(
//                         productProvider
//                             .notifier,
//                       );
//
//                       Navigator.pop(context);
//
//                       notifier
//                           .addProductAndAttach(
//                         warehouseId:
//                         widget.warehouseId,
//                         productBody: {
//                           "name": nameCtrl.text
//                               .trim(),
//                           "no_of_item":
//                           qtyCtrl.text
//                               .trim(),
//                           "category":
//                           selectedCategoryId,
//                           "unit": unit,
//                           "warehouse": widget
//                               .warehouseId,
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//
//
// Future<void> _showCategorySheet() async {
//   final searchCtrl = TextEditingController();
//
//   final categoryState = ref.read(categoryProvider);
//
//   final selected =
//   await showModalBottomSheet<String>(
//     context: context,
//     isScrollControlled: true,
//     backgroundColor: Colors.white,
//     shape: const RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(
//         top: Radius.circular(28),
//       ),
//     ),
//     builder: (context) {
//       return StatefulBuilder(
//         builder: (context, setModalState) {
//           final filtered =
//           categoryState.categories.where((e) {
//             return e['category']
//                 .toString()
//                 .toLowerCase()
//                 .contains(
//               searchCtrl.text.toLowerCase(),
//             );
//           }).toList();
//
//           return SafeArea(
//             child: Column(
//               children: [
//                 const SizedBox(height: 12),
//
//                 Container(
//                   width: 50,
//                   height: 5,
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade300,
//                     borderRadius:
//                     BorderRadius.circular(20),
//                   ),
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 const Text(
//                   "Select Category",
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 Padding(
//                   padding:
//                   const EdgeInsets.symmetric(
//                     horizontal: 16,
//                   ),
//                   child: TextField(
//                     controller: searchCtrl,
//                     decoration: InputDecoration(
//                       hintText:
//                       "Search category...",
//                       prefixIcon:
//                       const Icon(Icons.search),
//                       filled: true,
//                       fillColor:
//                       Colors.grey.shade100,
//                       border: OutlineInputBorder(
//                         borderRadius:
//                         BorderRadius.circular(
//                             16),
//                         borderSide:
//                         BorderSide.none,
//                       ),
//                     ),
//                     onChanged: (_) {
//                       setModalState(() {});
//                     },
//                   ),
//                 ),
//
//                 const SizedBox(height: 12),
//
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: filtered.length,
//                     itemBuilder: (_, index) {
//                       final cat =
//                       filtered[index];
//
//                       final isSelected =
//                           selectedCategoryId ==
//                               cat['_id'];
//
//                       return ListTile(
//                         leading: const Icon(
//                           Icons.category_outlined,
//                           color: Colors.teal,
//                         ),
//                         title: Text(
//                           cat['category'],
//                         ),
//                         trailing: isSelected
//                             ? const Icon(
//                           Icons.check_circle,
//                           color: Colors.teal,
//                         )
//                             : null,
//                         onTap: () {
//                           Navigator.pop(
//                             context,
//                             cat['_id'],
//                           );
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       );
//     },
//   );
//
//   if (selected != null) {
//     setState(() {
//       selectedCategoryId = selected;
//     });
//   }
// }
//
//
// Future<void> _showUnitSheet() async {
//   final searchCtrl = TextEditingController();
//
//   final selected =
//   await showModalBottomSheet<String>(
//     context: context,
//     isScrollControlled: true,
//     backgroundColor: Colors.white,
//     shape: const RoundedRectangleBorder(
//       borderRadius: BorderRadius.vertical(
//         top: Radius.circular(28),
//       ),
//     ),
//     builder: (context) {
//       return StatefulBuilder(
//         builder: (context, setModalState) {
//           final filtered = units.where((u) {
//             return u
//                 .toLowerCase()
//                 .contains(
//               searchCtrl.text.toLowerCase(),
//             );
//           }).toList();
//
//           return SafeArea(
//             child: Column(
//               children: [
//                 const SizedBox(height: 12),
//
//                 Container(
//                   width: 50,
//                   height: 5,
//                   decoration: BoxDecoration(
//                     color: Colors.grey.shade300,
//                     borderRadius:
//                     BorderRadius.circular(20),
//                   ),
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 const Text(
//                   "Select Unit",
//                   style: TextStyle(
//                     fontSize: 18,
//                     fontWeight: FontWeight.w700,
//                   ),
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 Padding(
//                   padding:
//                   const EdgeInsets.symmetric(
//                     horizontal: 16,
//                   ),
//                   child: TextField(
//                     controller: searchCtrl,
//                     decoration: InputDecoration(
//                       hintText: "Search unit...",
//                       prefixIcon:
//                       const Icon(Icons.search),
//                       filled: true,
//                       fillColor:
//                       Colors.grey.shade100,
//                       border: OutlineInputBorder(
//                         borderRadius:
//                         BorderRadius.circular(
//                             16),
//                         borderSide:
//                         BorderSide.none,
//                       ),
//                     ),
//                     onChanged: (_) {
//                       setModalState(() {});
//                     },
//                   ),
//                 ),
//
//                 const SizedBox(height: 12),
//
//                 Expanded(
//                   child: ListView.builder(
//                     itemCount: filtered.length,
//                     itemBuilder: (_, index) {
//                       final item =
//                       filtered[index];
//
//                       return ListTile(
//                         leading: const Icon(
//                           Icons.straighten,
//                           color: Colors.teal,
//                         ),
//                         title: Text(item),
//                         onTap: () {
//                           Navigator.pop(
//                             context,
//                             item,
//                           );
//                         },
//                       );
//                     },
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       );
//     },
//   );
//
//   if (selected != null) {
//     setState(() {
//       unit = selected;
//     });
//   }
// }
//   Widget _buildSelector({
//     required String title,
//     required String value,
//     required IconData icon,
//     required VoidCallback onTap,
//   }) {
//     return Padding(
//       padding: const EdgeInsets.only(
//         bottom: 14,
//       ),
//       child: InkWell(
//         borderRadius:
//         BorderRadius.circular(18),
//         onTap: onTap,
//         child: Container(
//           padding:
//           const EdgeInsets.symmetric(
//             horizontal: 16,
//             vertical: 8,
//           ),
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius:
//             BorderRadius.circular(18),
//             border: Border.all(
//               color: Colors.grey.shade200,
//             ),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.black
//                     .withOpacity(.03),
//                 blurRadius: 10,
//                 offset: const Offset(0, 4),
//               ),
//             ],
//           ),
//           child: Row(
//             children: [
//               Icon(
//                 icon,
//                 color: Colors.teal,
//               ),
//
//               const SizedBox(width: 12),
//
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment:
//                   CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       title,
//                       style: TextStyle(
//                         fontSize: 12,
//                         color: Colors
//                             .grey.shade600,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       value,
//                       style:
//                       const TextStyle(
//                         fontWeight:
//                         FontWeight.w600,
//                         fontSize: 15,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//
//               const Icon(
//                 Icons
//                     .keyboard_arrow_down_rounded,
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//
//   Widget _field(
//       TextEditingController controller,
//       String label, {
//         bool isNumber = false,
//       }) {
//     return Padding(
//       padding:
//       const EdgeInsets.only(bottom: 14),
//       child: TextFormField(
//         controller: controller,
//         keyboardType: isNumber
//             ? TextInputType.number
//             : TextInputType.text,
//         validator: (v) =>
//         v == null || v
//             .trim()
//             .isEmpty
//             ? "Required"
//             : null,
//         decoration: InputDecoration(
//           labelText: label,
//           filled: true,
//           fillColor: Colors.white,
//
//           prefixIcon: Icon(
//             isNumber
//                 ? Icons.numbers_rounded
//                 : Icons.inventory_2_outlined,
//             color: Colors.teal,
//           ),
//
//           border: OutlineInputBorder(
//             borderRadius:
//             BorderRadius.circular(18),
//             borderSide: BorderSide.none,
//           ),
//
//           enabledBorder:
//           OutlineInputBorder(
//             borderRadius:
//             BorderRadius.circular(18),
//             borderSide: BorderSide(
//               color: Colors.grey.shade200,
//             ),
//           ),
//
//           focusedBorder:
//           OutlineInputBorder(
//             borderRadius:
//             BorderRadius.circular(18),
//             borderSide:
//             const BorderSide(
//               color: Colors.teal,
//               width: 1.2,
//             ),
//           ),
//         ),
//       ),
//     );
//   }}