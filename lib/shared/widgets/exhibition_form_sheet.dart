import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/exhibition_viewmodel.dart';
import 'package:sem_group_new/shared/widgets/location_picker_widget.dart';
import 'package:sem_group_new/utils/app_toast.dart';

class ExhibitionFormSheet extends ConsumerStatefulWidget {
  final Exhibition? exhibition;

  const ExhibitionFormSheet({super.key, this.exhibition});

  @override
  ConsumerState<ExhibitionFormSheet> createState() =>
      _ExhibitionFormSheetState();
}

class _ExhibitionFormSheetState
    extends ConsumerState<ExhibitionFormSheet> {

  late Map<String, TextEditingController> ctrls;
  bool isSubmitting = false;

  String? country;
  String? stateName;
  String? city;

  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();

    ctrls = {
      'name': TextEditingController(text: widget.exhibition?.name ?? ''),
      'venue': TextEditingController(text: widget.exhibition?.venue ?? ''),
      'organiser':
      TextEditingController(text: widget.exhibition?.organiser ?? ''),
      'email': TextEditingController(text: widget.exhibition?.email ?? ''),
      'phone': TextEditingController(text: widget.exhibition?.phone ?? ''),
      'startDate': TextEditingController(
        text: widget.exhibition != null
            ? widget.exhibition!.startDate
            .toIso8601String()
            .split('T')
            .first
            : '',
      ),

      'endDate': TextEditingController(
        text: widget.exhibition != null
            ? widget.exhibition!.endDate
            .toIso8601String()
            .split('T')
            .first
            : '',
      ),
      'zipCode':
      TextEditingController(text: widget.exhibition?.zipCode ?? ''),
      'remarks':
      TextEditingController(text: widget.exhibition?.remarks ?? ''),
    };


    if (widget.exhibition != null) {
      country = widget.exhibition!.country;
      stateName = widget.exhibition!.state;
      city = widget.exhibition!.city;
    }

  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.exhibition != null;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 18,
          right: 18,
          top: 18,
          bottom:
          MediaQuery.of(context).viewInsets.bottom +
              MediaQuery.of(context).padding.bottom +
              24,
        ),
        child: Form(
          key: _formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              /// TOP HANDLE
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
                      borderRadius:
                      BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.event_available_rounded,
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
                              ? "Update Exhibition"
                              : "Create Exhibition",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                          ),
                        ),

                        const SizedBox(height: 4),

                        Text(
                          "Fill exhibition information",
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
                    icon: const Icon(
                      Icons.close_rounded,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [

                      _modernField(
                        ctrls['name']!,
                        "Exhibition Name",
                        Icons.campaign_rounded,
                      ),

                      _modernField(
                        ctrls['venue']!,
                        "Venue",
                        Icons.location_on_outlined,
                      ),

                      _modernField(
                        ctrls['organiser']!,
                        "Organiser",
                        Icons.business_center_outlined,
                        validator: (_) => null,
                      ),

                      _modernField(
                        ctrls['email']!,
                        "Email Address",
                        Icons.email_outlined,
                        keyboard:
                        TextInputType.emailAddress,
                        validator: (v) {

                          if (v == null || v.trim().isEmpty) {
                            return null;
                          }

                          final regex = RegExp(
                              r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

                          if (!regex.hasMatch(v.trim())) {
                            return "Enter valid email";
                          }

                          return null;
                        },
                      ),

                      _modernField(
                        ctrls['phone']!,
                        "Phone Number",
                        Icons.phone_outlined,
                        keyboard: TextInputType.phone,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        validator: (v) {

                          if (v == null || v.trim().isEmpty) {
                            return null;
                          }

                          if (v.trim().length < 10) {
                            return "Enter valid phone number";
                          }

                          return null;
                        },
                      ),

                      Row(
                        children: [

                          Expanded(
                            child: _dateField(
                              ctrls['startDate']!,
                              "Start Date",
                              "startDate",
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: _dateField(
                              ctrls['endDate']!,
                              "End Date",
                              "endDate",
                            ),
                          ),
                        ],
                      ),

                      _modernField(
                        ctrls['zipCode']!,
                        "Zip Code",
                        Icons.pin_drop_outlined,
                        validator: (_) => null,
                      ),

                      _modernField(
                        ctrls['remarks']!,
                        "Remarks",
                        Icons.notes_rounded,
                        maxLines: 3,
                        validator: (_) => null,
                      ),

                      const SizedBox(height: 18),

                      StyledLocationPicker(
                        initialCountry: country,
                        initialState: stateName,
                        initialCity: city,

                        onSelected: (c, s, ci) {
                          country = c.name;
                          stateName = s.name;
                          city = ci.name;
                        },
                      ),

                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ),

              /// BUTTON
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
                            ? "Update Exhibition"
                            : "Create Exhibition",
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
    );
  }



  Widget _modernField(
      TextEditingController controller,
      String label,
      IconData icon, {
        TextInputType keyboard =
            TextInputType.text,
        int maxLines = 1,
        String? Function(String?)? validator,
        List<TextInputFormatter>? inputFormatters,
      }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14,top: 20),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        maxLines: maxLines,
        inputFormatters: inputFormatters,
        validator: validator ??
                (v) {
              if (v == null || v.isEmpty) {
                return "$label is required";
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


  Widget _dateField(
      TextEditingController controller,
      String label,
      String field,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        readOnly: true,
        validator: (v) {
          if (v == null || v.isEmpty) {
            return "$label required";
          }
          return null;
        },
        onTap: () => _pickDate(
          controller,
          field,
        ),
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(
            Icons.calendar_month_rounded,
            color: Colors.teal,
          ),
          suffixIcon: const Icon(
            Icons.keyboard_arrow_down_rounded,
          ),
          filled: true,
          fillColor: Colors.grey.shade50,
          border: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(16),
          ),
        ),
      ),
    );
  }



  // @override
  // Widget build(BuildContext context) {
  //   final isEdit = widget.exhibition != null;
  //
  //   return Padding(
  //     padding: EdgeInsets.only(
  //       left: 16,
  //       right: 16,
  //       top: 16,
  //       bottom: MediaQuery.of(context).viewInsets.bottom,
  //     ),
  //     child: ListView(
  //       shrinkWrap: true,
  //       children: [
  //
  //         Text(isEdit ? "Edit Exhibition" : "Add Exhibition",
  //             style: const TextStyle(
  //                 fontSize: 20, fontWeight: FontWeight.w600)),
  //
  //         const SizedBox(height: 16),
  //
  //         ...ctrls.entries.map((e) {
  //           if (e.key == "startDate" || e.key == "endDate") {
  //             return Padding(
  //               padding: const EdgeInsets.only(bottom: 12),
  //               child: TextField(
  //                 controller: e.value,
  //                 readOnly: true,
  //                 onTap: () => _pickDate(e.value),
  //                 decoration: InputDecoration(
  //                   labelText: e.key,
  //                   border: const OutlineInputBorder(),
  //                   suffixIcon:
  //                   const Icon(Icons.calendar_today),
  //                 ),
  //               ),
  //             );
  //           }
  //
  //           return Padding(
  //             padding: const EdgeInsets.only(bottom: 12),
  //             child: TextField(
  //               controller: e.value,
  //               decoration: InputDecoration(
  //                 labelText: e.key,
  //                 border: const OutlineInputBorder(),
  //               ),
  //             ),
  //           );
  //         }),
  //
  //         const SizedBox(height: 16),
  //
  //         /// 🌍 Styled Location Picker
  //         StyledLocationPicker(
  //           onSelected: (c, s, ci) {
  //             country = c.name;
  //             stateName = s.name;
  //             city = ci.name;
  //           },
  //         ),
  //
  //         const SizedBox(height: 20),
  //
  //         SizedBox(
  //           height: 48,
  //           child: ElevatedButton(
  //             onPressed: isSubmitting ? null : _submit,
  //             child: isSubmitting
  //                 ? const SizedBox(
  //               width: 20,
  //               height: 20,
  //               child: CircularProgressIndicator(
  //                 strokeWidth: 2,
  //                 color: Colors.white,
  //               ),
  //             )
  //                 : Text(isEdit ? "Update" : "Create"),
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  Future<void> _pickDate(
      TextEditingController controller,
      String field,
      ) async {

    DateTime firstDate = DateTime(2000);

    // If selecting End Date, restrict it to Start Date or later
    if (field == "endDate" &&
        ctrls['startDate']!.text.isNotEmpty) {

      firstDate = DateTime.parse(
        ctrls['startDate']!.text,
      );
    }

    final picked = await showDatePicker(
      context: context,
      initialDate: firstDate.isAfter(DateTime.now())
          ? firstDate
          : DateTime.now(),
      firstDate: firstDate,
      lastDate: DateTime(2100),
    );

    if (picked != null) {

      // Extra safety check
      if (field == "endDate" &&
          ctrls['startDate']!.text.isNotEmpty) {

        final start = DateTime.parse(
          ctrls['startDate']!.text,
        );

        if (picked.isBefore(start)) {

          AppToast.error(
            "End date cannot be before Start date",
          );

          return;
        }
      }

      controller.text =
          picked.toIso8601String().split('T').first;
    }
  }

  // Future<void> _submit() async {
  //
  //   if (!_formKey.currentState!.validate()) {
  //     return;
  //   }
  //
  //   setState(() => isSubmitting = true);
  //
  //   final body = {
  //     for (var e in ctrls.entries) e.key: e.value.text,
  //     "country": country,
  //     "state": stateName,
  //     "city": city,
  //   };
  //
  //   try {
  //     if (widget.exhibition != null) {
  //       await ref
  //           .read(exhibitionProvider.notifier)
  //           .update(widget.exhibition!.id, body);
  //     } else {
  //       await ref.read(exhibitionProvider.notifier).add(body);
  //     }
  //
  //     if (mounted) Navigator.pop(context);
  //   } finally {
  //     if (mounted) setState(() => isSubmitting = false);
  //   }
  // }

  Future<void> _submit() async {

    if (!_formKey.currentState!.validate()) {
      return;
    }

    /// LOCATION VALIDATION
    if (country == null ||
        stateName == null ||
        city == null) {

      AppToast.error(
        "Please select country, state and city",
      );
      return;
    }

    setState(() => isSubmitting = true);

    final body = {
      for (var e in ctrls.entries)
        e.key: e.value.text,

      "country": country,
      "state": stateName,
      "city": city,
    };

    try {

      if (widget.exhibition != null) {

        await ref
            .read(exhibitionProvider.notifier)
            .update(
          widget.exhibition!.id,
          body,
        );

      } else {

        await ref
            .read(exhibitionProvider.notifier)
            .add(body);
      }

      if (mounted) Navigator.pop(context);

    } finally {

      if (mounted) {
        setState(() => isSubmitting = false);
      }
    }
  }


}

// class _ExhibitionFormSheetState
//     extends ConsumerState<ExhibitionFormSheet> {
//
//   late Map<String, TextEditingController> ctrls;
//
//   @override
//   void initState() {
//     super.initState();
//
//     ctrls = {
//       'name': TextEditingController(text: widget.exhibition?.name ?? ''),
//       'venue': TextEditingController(text: widget.exhibition?.venue ?? ''),
//       'organiser':
//       TextEditingController(text: widget.exhibition?.organiser ?? ''),
//       'email': TextEditingController(text: widget.exhibition?.email ?? ''),
//       'phone': TextEditingController(text: widget.exhibition?.phone ?? ''),
//       'startDate': TextEditingController(
//         text: widget.exhibition?.startDate
//             .toIso8601String()
//             .split('T')
//             .first ??
//             '',
//       ),
//       'endDate': TextEditingController(
//         text: widget.exhibition?.endDate
//             .toIso8601String()
//             .split('T')
//             .first ??
//             '',
//       ),
//       'country': TextEditingController(text: widget.exhibition?.country ?? ''),
//       'state': TextEditingController(text: widget.exhibition?.state ?? ''),
//       'city': TextEditingController(text: widget.exhibition?.city ?? ''),
//       'zipCode': TextEditingController(text: widget.exhibition?.zipCode ?? ''),
//       'remarks': TextEditingController(text: widget.exhibition?.remarks ?? ''),
//     };
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final isEdit = widget.exhibition != null;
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
//           Text(
//             isEdit ? "Edit Exhibition" : "Add Exhibition",
//             style: const TextStyle(
//               fontSize: 20,
//               fontWeight: FontWeight.w600,
//             ),
//           ),
//           const SizedBox(height: 16),
//
//           ...ctrls.entries.map(
//                 (e) => Padding(
//               padding: const EdgeInsets.only(bottom: 12),
//               child: TextField(
//                 controller: e.value,
//                 decoration: InputDecoration(
//                   labelText: e.key,
//                   border: const OutlineInputBorder(),
//                 ),
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 20),
//
//           SizedBox(
//             height: 48,
//             child: ElevatedButton(
//               child: Text(isEdit ? "Update" : "Create"),
//               onPressed: () async {
//                 final body = {
//                   for (var e in ctrls.entries) e.key: e.value.text,
//                 };
//
//                 if (isEdit) {
//                   await ref
//                       .read(exhibitionProvider.notifier)
//                       .update(widget.exhibition!.id, body);
//                 } else {
//                   await ref
//                       .read(exhibitionProvider.notifier)
//                       .add(body);
//                 }
//
//                 Navigator.pop(context);
//               },
//             ),
//           ),
//           const SizedBox(height: 16),
//         ],
//       ),
//     );
//   }
// }
