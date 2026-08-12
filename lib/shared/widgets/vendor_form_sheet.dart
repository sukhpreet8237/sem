// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/vendor_model.dart';
// import 'package:sem_group_new/features/auth/viewmodel/vendor_viewmodel.dart';
//
// class VendorFormSheet extends ConsumerWidget {
//   final Vendor? vendor;
//   const VendorFormSheet({this.vendor, super.key});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final ctrls = {
//       'vendorName': TextEditingController(text: vendor?.vendorName),
//       'organizer': TextEditingController(text: vendor?.organizer),
//       'category': TextEditingController(text: vendor?.category),
//       'phoneNo': TextEditingController(text: vendor?.phoneNo),
//       'email': TextEditingController(text: vendor?.email),
//       'country': TextEditingController(text: vendor?.country),
//       'state': TextEditingController(text: vendor?.state),
//       'city': TextEditingController(text: vendor?.city),
//       'zipCode': TextEditingController(text: vendor?.zipCode),
//       'address': TextEditingController(text: vendor?.address),
//     };
//
//     return Padding(
//       padding: EdgeInsets.only(
//         left: 16,
//         right: 16,
//         top: 16,
//         bottom: MediaQuery.of(context).viewInsets.bottom,
//       ),
//       child: ListView(
//         shrinkWrap: true,
//         children: [
//           Text(vendor == null ? "Add Vendor" : "Edit Vendor",
//               style: const TextStyle(fontSize: 18)),
//           const SizedBox(height: 16),
//           ...ctrls.entries.map((e) =>
//               TextField(controller: e.value, decoration: InputDecoration(hintText: e.key))),
//           const SizedBox(height: 20),
//           ElevatedButton(
//             onPressed: () {
//               final body = {
//                 for (var e in ctrls.entries) e.key: e.value.text,
//               };
//
//               if (vendor == null) {
//                 ref.read(vendorProvider.notifier).addVendor(body);
//               } else {
//                 ref.read(vendorProvider.notifier)
//                     .updateVendor(vendor!.id, body);
//               }
//               Navigator.pop(context);
//             },
//             child: Text(vendor == null ? "Save" : "Update"),
//           ),
//         ],
//       ),
//     );
//   }
// }
//



import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/vendor_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/vendor_viewmodel.dart';
import 'package:sem_group_new/shared/widgets/app_dropdown.dart';
import 'package:sem_group_new/shared/widgets/location_picker_widget.dart';
import 'package:sem_group_new/utils/app_toast.dart';

class VendorFormSheet extends ConsumerStatefulWidget {
  final Vendor? vendor;

  const VendorFormSheet({super.key, this.vendor});

  @override
  ConsumerState<VendorFormSheet> createState() =>
      _VendorFormSheetState();
}

class _VendorFormSheetState
    extends ConsumerState<VendorFormSheet> {

  final _formKey = GlobalKey<FormState>();


  //vendorName, category, phoneNo, email, address

  late TextEditingController vendorNameCtrl;
  late TextEditingController organizerCtrl;
 // late TextEditingController categoryCtrl;
  late TextEditingController phoneCtrl;
  late TextEditingController emailCtrl;
  late TextEditingController zipCtrl;
  late TextEditingController addressCtrl;

  bool isSubmitting = false;

  String? country;
  String? stateName;
  String? city;

 // String selectedCategory = "Vendor";
  String selectedCategory = "Other";

  final categories = const [
    "Electronics",
    "Food",
    "Clothing",
    "Services",
    "Other",
    "Finance Vendor",
  ];

  @override
  void initState() {
    super.initState();

    vendorNameCtrl = TextEditingController(text: widget.vendor?.vendorName ?? '');
   // organizerCtrl = TextEditingController(text: widget.vendor?.organizer ?? '');
    // categoryCtrl =
    //     TextEditingController(
    //       text: widget.vendor?.category ?? '',
    //     );

    selectedCategory = widget.vendor?.category.isNotEmpty == true
        ? widget.vendor!.category
        : "Other";
    // categoryCtrl =
    //     TextEditingController(text: widget.vendor?.category ?? '');
    phoneCtrl =
        TextEditingController(text: widget.vendor?.phoneNo ?? '');
    emailCtrl =
        TextEditingController(text: widget.vendor?.email ?? '');
    // zipCtrl =
    //     TextEditingController(text: widget.vendor?.zipCode ?? '');
    addressCtrl =
        TextEditingController(text: widget.vendor?.address ?? '');

    // country = widget.vendor?.country;
    // stateName = widget.vendor?.state;
    // city = widget.vendor?.city;

    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //
    //   if (widget.vendor != null) {
    //
    //     country = widget.vendor!.country;
    //     stateName = widget.vendor!.state;
    //     city = widget.vendor!.city;
    //   }
    // });

  }

  @override
  void dispose() {
    vendorNameCtrl.dispose();
    organizerCtrl.dispose();
  //  categoryCtrl.dispose();
    phoneCtrl.dispose();
    emailCtrl.dispose();
   // zipCtrl.dispose();
    addressCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.vendor != null;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
        //  bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          bottom:
          MediaQuery.of(context).viewInsets.bottom +
              MediaQuery.of(context).padding.bottom +
              24,
        ),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              children: [

                /// HANDLE
                Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade300,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),

                const SizedBox(height: 18),

                /// HEADER
                Row(
                  children: [

                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.teal.shade50,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.storefront_rounded,
                        color: Colors.teal,
                      ),
                    ),

                    const SizedBox(width: 14),

                    Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [

                          Text(
                            isEdit
                                ? "Update Vendor"
                                : "Create Vendor",
                            style: const TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            "Fill vendor details",
                            style: TextStyle(
                              color: Colors.grey.shade600,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),

                    IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                _modernField(
                  "Vendor Name",
                  vendorNameCtrl,
                  Icons.business_rounded,
                ),
                //
                // _modernField(
                //   "Organizer",
                //   organizerCtrl,
                //   Icons.person_outline_rounded,
                // ),
                //
                // _modernField(
                //   "Category",
                //   categoryCtrl,
                //   Icons.category_outlined,
                // ),
                Padding(
                  padding: const EdgeInsets.only(
                    bottom: 14,
                  ),
                  child: AppDropdown<String>(
                    value: selectedCategory,
                    label: "Category",
                    prefixIcon: Icons.category_outlined,
                    searchHint: "Search category...",
                    items: categories,
                    itemLabel: (category) => category,

                    onChanged: (value) {
                      setState(() {
                        selectedCategory = value!;
                      });
                    },
                  ),
                ),

                _modernField(
                  "Phone Number",
                  phoneCtrl,
                  Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  inputFormatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    LengthLimitingTextInputFormatter(10),
                  ],

                  validator: (v) {

                    if (v == null || v.isEmpty) {
                      return "Phone number required";
                    }

                    if (!RegExp(r'^[0-9]{10}$')
                        .hasMatch(v)) {

                      return "Enter valid 10 digit phone";
                    }

                    return null;
                  },
                ),

                _modernField(
                  "Email Address",
                  emailCtrl,
                  Icons.email_outlined,
                  keyboardType:
                  TextInputType.emailAddress,

                  validator: (v) {

                    if (v == null || v.isEmpty) {
                      return "Email required";
                    }

                    final regex = RegExp(
                      r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$',
                    );

                    if (!regex.hasMatch(v)) {
                      return "Enter valid email";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 18),

                // StyledLocationPicker(
                //   initialCountry: country,
                //   initialState: stateName,
                //   initialCity: city,
                //
                //   onSelected: (c, s, ci) {
                //     country = c.name;
                //     stateName = s.name;
                //     city = ci.name;
                //   },
                // ),

                const SizedBox(height: 18),

                // _modernField(
                //   "Zip Code",
                //   zipCtrl,
                //   Icons.pin_drop_outlined,
                //   keyboardType: TextInputType.number,
                // ),

                _modernField(
                  "Address",
                  addressCtrl,
                  Icons.location_on_outlined,
                  //maxLines: 2,
                ),

                const SizedBox(height: 28),

                SizedBox(
                  width: double.infinity,
                  height: 56,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.teal,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(18),
                      ),
                    ),

                    onPressed:
                    isSubmitting ? null : _submit,

                    child: isSubmitting
                        ? const SizedBox(
                      width: 22,
                      height: 22,
                      child:
                      CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: Colors.white,
                      ),
                    )
                        : Row(
                      mainAxisAlignment:
                      MainAxisAlignment.center,
                      children: [

                        Icon(
                          isEdit
                              ? Icons.edit_rounded
                              : Icons.add_rounded,
                        ),

                        const SizedBox(width: 10),

                        Text(
                          isEdit
                              ? "Update Vendor"
                              : "Create Vendor",

                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight:
                            FontWeight.w700,
                          ),
                        ),
                      ],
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

  Widget _modernField(
      String label,
      TextEditingController controller,
      IconData icon, {
        TextInputType keyboardType =
            TextInputType.text,
        int maxLines = 1,
        String? Function(String?)? validator,
        List<TextInputFormatter>? inputFormatters,
      }) {

    return Padding(
      padding: const EdgeInsets.only(
        bottom: 14,
      ),

      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        inputFormatters: inputFormatters,

        validator: validator ??
                (v) {

              if (v == null ||
                  v.trim().isEmpty) {

                return "$label required";
              }

              return null;
            },

        decoration: InputDecoration(
          labelText: label,

          prefixIcon: Icon(
            icon,
            color: Colors.teal,
            size: 20,
          ),

          filled: true,
          fillColor: Colors.grey.shade50,

          contentPadding:
          const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 18,
          ),

          border: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(16),

            borderSide: BorderSide.none,
          ),

          enabledBorder: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(16),

            borderSide: BorderSide(
              color: Colors.grey.shade300,
            ),
          ),

          focusedBorder: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(16),

            borderSide: const BorderSide(
              color: Colors.teal,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    // final selectedCountry =
    //     country ?? widget.vendor?.country;
    //
    // final selectedState =
    //     stateName ?? widget.vendor?.state;
    //
    // final selectedCity =
    //     city ?? widget.vendor?.city;

    // if (selectedCountry == null ||
    //     selectedCountry.trim().isEmpty) {
    //
    //   AppToast.error("Please select country");
    //   return;
    // }
    //
    // if (selectedState == null ||
    //     selectedState.trim().isEmpty) {
    //
    //   AppToast.error("Please select state");
    //   return;
    // }
    //
    // if (selectedCity == null ||
    //     selectedCity.trim().isEmpty) {
    //
    //   AppToast.error("Please select city");
    //   return;
    // }

    setState(() => isSubmitting = true);

    try {
      final body = {
        "vendorName": vendorNameCtrl.text,
      //  "organizer": organizerCtrl.text,
      //  "category": categoryCtrl.text,
        "category": selectedCategory,
        "phoneNo": phoneCtrl.text,
        "email": emailCtrl.text,
        // "country": selectedCountry,
        // "state": selectedState,
        // "city": selectedCity,
       // "zipCode": zipCtrl.text,
      //  "address": addressCtrl.text,
      };

      if (widget.vendor == null) {
        await ref.read(vendorProvider.notifier).addVendor(body);
      } else {
        await ref
            .read(vendorProvider.notifier)
            .updateVendor(widget.vendor!.id, body);
      }

      if (mounted) Navigator.pop(context);
    } catch (e) {
      AppToast.error("Operation failed");
    } finally {
      if (mounted) setState(() => isSubmitting = false);
    }
  }
}