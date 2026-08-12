// ─── lib/shared/widgets/labour_form_sheet.dart ───

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sem_group_new/features/auth/model/labour_model.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class LabourFormSheet extends StatefulWidget {
  final Labour? labour;
  final Future<void> Function(String name, String phone, String address, String labourType,)
  onSubmit;

  const LabourFormSheet({
    super.key,
    this.labour,
    required this.onSubmit,

  });

  @override
  State<LabourFormSheet> createState() => _LabourFormSheetState();
}

class _LabourFormSheetState extends State<LabourFormSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _nameCtrl;
  late final TextEditingController _phoneCtrl;
  late final TextEditingController _addressCtrl;
  late final TextEditingController _labourTypeCtrl;
  bool _loading = false;

  bool get _isEdit => widget.labour != null;
  Color get _accent => AppColors.primary;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.labour?.name ?? '');
    _phoneCtrl =
        TextEditingController(text: widget.labour?.phoneNumber ?? '');
    _addressCtrl =
        TextEditingController(text: widget.labour?.address ?? '');
    _labourTypeCtrl = TextEditingController(
      text: widget.labour?.labourType ?? '',
    );
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    _addressCtrl.dispose();
    _labourTypeCtrl.dispose();
    super.dispose();
  }


  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _loading = true);

    try {
      debugPrint("1️⃣ BEFORE onSubmit");

      await widget.onSubmit(
        _nameCtrl.text.trim(),
        _phoneCtrl.text.trim(),
        _addressCtrl.text.trim(),
        _labourTypeCtrl.text.trim(),
      );

      debugPrint("2️⃣ AFTER onSubmit");

      if (!mounted) {
        debugPrint("❌ FORM NOT MOUNTED");
        return;
      }

      debugPrint("3️⃣ BEFORE POP");

      Navigator.of(context).pop();

      debugPrint("4️⃣ AFTER POP");
    } catch (e) {
      debugPrint("❌ SUBMIT ERROR => $e");

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(e.toString())),
      );
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  // Future<void> _submit() async {
  //   if (!_formKey.currentState!.validate()) return;
  //   setState(() => _loading = true);
  //   try {
  //     await widget.onSubmit(
  //       _nameCtrl.text.trim(),
  //       _phoneCtrl.text.trim(),
  //       _addressCtrl.text.trim(),
  //       _labourTypeCtrl.text.trim(),
  //     );
  //     if (mounted) {
  //       Navigator.pop(context);
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           behavior: SnackBarBehavior.floating,
  //           backgroundColor:
  //           _isEdit ? const Color(0xFF0891B2) : const Color(0xFF059669),
  //           shape: RoundedRectangleBorder(
  //               borderRadius: BorderRadius.circular(12)),
  //           margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
  //           content: Row(
  //             children: [
  //               const Icon(Icons.check_circle_rounded,
  //                   color: Colors.white, size: 18),
  //               const SizedBox(width: 8),
  //               Text(
  //                 _isEdit
  //                     ? 'Labour updated successfully'
  //                     : 'Labour added successfully',
  //                 style: const TextStyle(
  //                     color: Colors.white, fontWeight: FontWeight.w600),
  //               ),
  //             ],
  //           ),
  //         ),
  //       );
  //     }
  //   } catch (e) {
  //     if (mounted) {
  //       ScaffoldMessenger.of(context).showSnackBar(
  //         SnackBar(
  //           behavior: SnackBarBehavior.floating,
  //           backgroundColor: AppColors.error,
  //           shape: RoundedRectangleBorder(
  //               borderRadius: BorderRadius.circular(12)),
  //           margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
  //           content: Row(
  //             children: [
  //               const Icon(Icons.error_outline_rounded,
  //                   color: Colors.white, size: 18),
  //               const SizedBox(width: 8),
  //               Expanded(
  //                 child: Text(e.toString(),
  //                     style: const TextStyle(
  //                         color: Colors.white, fontWeight: FontWeight.w600),
  //                     overflow: TextOverflow.ellipsis),
  //               ),
  //             ],
  //           ),
  //         ),
  //       );
  //     }
  //   } finally {
  //     if (mounted) setState(() => _loading = false);
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final bottomPad = MediaQuery.of(context).viewInsets.bottom +
        MediaQuery.of(context).padding.bottom;
    final screenH = MediaQuery.of(context).size.height;

    return Container(
      constraints: BoxConstraints(
        maxHeight: screenH * 0.78,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                  color: Colors.grey[300],
                  borderRadius: BorderRadius.circular(2)),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(12)),
                  child: Icon(
                    _isEdit ? Icons.edit_rounded : Icons.person_add_rounded,
                    color: _accent,
                    size: 22,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _isEdit ? 'Edit Labour' : 'Add Labour',
                        style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            color: AppColors.textPrimary),
                      ),
                      Text(
                        _isEdit
                            ? "Update ${widget.labour!.name}'s details"
                            : 'Register a new worker',
                        style: const TextStyle(
                            fontSize: 12, color: AppColors.textSecondary),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close_rounded),
                  color: AppColors.textSecondary,
                ),
              ],
            ),
          ),

          const SizedBox(height: 4),
          const Divider(height: 1, color: AppColors.border),

          // Form fields
          Expanded(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                physics:
                const BouncingScrollPhysics(),
                padding: EdgeInsets.fromLTRB(20, 20, 20, bottomPad + 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _Label(text: 'Full Name'),
                    const SizedBox(height: 6),
                    _Field(
                      controller: _nameCtrl,
                      hint: 'e.g. Ravi Kumar',
                      icon: Icons.person_outline_rounded,
                      accent: _accent,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Name is required'
                          : null,
                    ),
                    const SizedBox(height: 14),
                    _Label(text: 'Phone Number'),
                    const SizedBox(height: 6),
                    _Field(
                      controller: _phoneCtrl,
                      hint: 'e.g. 9876543210',
                      icon: Icons.phone_outlined,
                      accent: _accent,
                      keyboardType: TextInputType.phone,
                      inputFormatters: [
                        FilteringTextInputFormatter.digitsOnly,
                        LengthLimitingTextInputFormatter(10),
                      ],
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Phone number is required';
                        }
                        if (v.trim().length < 10) {
                          return 'Enter a valid 10-digit number';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 14),
                    _Label(text: 'Address'),
                    const SizedBox(height: 6),
                    _Field(
                      controller: _addressCtrl,
                      hint: 'e.g. 12 Main Street, Ludhiana',
                      icon: Icons.location_on_outlined,
                      accent: _accent,
                      maxLines: 2,
                      validator: (v) => (v == null || v.trim().isEmpty)
                          ? 'Address is required'
                          : null,
                    ),

                    const SizedBox(height: 14),

                    const _Label(text: 'Labour Type'),

                    const SizedBox(height: 6),

                    _Field(
                      controller: _labourTypeCtrl,
                      hint: 'e.g. Loading, Carpenter, Electrician',
                      icon: Icons.work_outline_rounded,
                      accent: _accent,
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) {
                          return 'Labour type is required';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 8),

                    const SizedBox(height: 8),
                  ],
                ),
              ),
            ),
          ),

          // Submit button
          Container(
            padding: EdgeInsets.fromLTRB(
              20,
              12,
              20,
              MediaQuery.of(context).padding.bottom +
                  bottomPad +
                  16,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              border:
              Border(top: BorderSide(color: Colors.grey.shade100)),
            ),
            child: SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton(
                onPressed: _loading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _accent,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: _accent.withOpacity(0.6),

                  shadowColor:
                  _accent.withOpacity(0.25),

                  elevation: 2,


                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),

                ),
                child: _loading
                    ? const SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(
                      strokeWidth: 2.5, color: Colors.white),
                )
                    : Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      _isEdit
                          ? Icons.save_rounded
                          : Icons.person_add_rounded,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      _isEdit ? 'Save Changes' : 'Add Labour',
                      style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w700),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  final String text;
  const _Label({required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(text,
        style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: AppColors.textSecondary));
  }
}

class _Field extends StatelessWidget {
  final TextEditingController controller;
  final String hint;
  final IconData icon;
  final Color accent;
  final TextInputType keyboardType;
  final List<TextInputFormatter> inputFormatters;
  final String? Function(String?)? validator;
  final int maxLines;

  const _Field({
    required this.controller,
    required this.hint,
    required this.icon,
    required this.accent,
    this.keyboardType = TextInputType.text,
    this.inputFormatters = const [],
    this.validator,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      inputFormatters: inputFormatters,
      maxLines: maxLines,
      validator: validator,
      style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
            color: AppColors.textSecondary.withOpacity(0.5),
            fontWeight: FontWeight.w400,
            fontSize: 13),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 14, right: 10),
          child: Icon(icon, color: accent, size: 18),
        ),
        prefixIconConstraints: const BoxConstraints(minWidth: 0),
        filled: true,
        fillColor: Colors.grey.shade50,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.border)),
        enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColors.border)),
        focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: accent, width: 2)),
        errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:
            const BorderSide(color: AppColors.error, width: 1.5)),
        focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide:
            const BorderSide(color: AppColors.error, width: 2)),
        contentPadding:
        const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      ),
    );
  }
}









// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/labour_model.dart';
// import 'package:sem_group_new/features/auth/viewmodel/labour_viewmodel.dart';
// import 'package:sem_group_new/shared/widgets/labour_textfield.dart';
//
// class LabourFormSheet extends ConsumerStatefulWidget {
//   final Labour? labour;
//
//   const LabourFormSheet({super.key, this.labour});
//
//   @override
//   ConsumerState<LabourFormSheet> createState() =>
//       _LabourFormSheetState();
// }
//
// class _LabourFormSheetState
//     extends ConsumerState<LabourFormSheet> {
//   late TextEditingController nameCtrl;
//   late TextEditingController phoneCtrl;
//   late TextEditingController addressCtrl;
//
//   bool isSubmitting = false; // ✅ loading state
//
//   @override
//   void initState() {
//     super.initState();
//
//     nameCtrl =
//         TextEditingController(text: widget.labour?.name ?? '');
//     phoneCtrl =
//         TextEditingController(text: widget.labour?.phoneNumber ?? '');
//     addressCtrl =
//         TextEditingController(text: widget.labour?.address ?? '');
//   }
//
//   @override
//   void dispose() {
//     nameCtrl.dispose();
//     phoneCtrl.dispose();
//     addressCtrl.dispose();
//     super.dispose();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.fromLTRB(
//         16,
//         16,
//         16,
//         MediaQuery.of(context).viewInsets.bottom + 16,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             widget.labour == null
//                 ? "Add Labour"
//                 : "Edit Labour",
//             style: const TextStyle(
//               fontSize: 18,
//               fontWeight: FontWeight.bold,
//             ),
//           ),
//
//           const SizedBox(height: 16),
//
//           LabourTextField(controller: nameCtrl, label: "Name"),
//           const SizedBox(height: 12),
//
//           LabourTextField(
//               controller: phoneCtrl, label: "Phone Number"),
//           const SizedBox(height: 12),
//
//           LabourTextField(controller: addressCtrl, label: "Address"),
//           const SizedBox(height: 20),
//
//           SizedBox(
//             width: double.infinity,
//             height: 48,
//             child: ElevatedButton(
//               onPressed: isSubmitting
//                   ? null
//                   : () async {
//                 if (nameCtrl.text.trim().isEmpty ||
//                     phoneCtrl.text.trim().isEmpty ||
//                     addressCtrl.text.trim().isEmpty) {
//                   return;
//                 }
//
//                 setState(() {
//                   isSubmitting = true;
//                 });
//
//                 try {
//                   final notifier =
//                   ref.read(labourListProvider.notifier);
//
//                   if (widget.labour == null) {
//                     await notifier.addLabour(
//                       nameCtrl.text,
//                       phoneCtrl.text,
//                       addressCtrl.text,
//                     );
//                   } else {
//                     await notifier.updateLabour(
//                       widget.labour!.id,
//                       nameCtrl.text,
//                       phoneCtrl.text,
//                       addressCtrl.text,
//                     );
//                   }
//
//                   if (mounted) {
//                     Navigator.pop(context);
//                   }
//                 } catch (e) {
//                   debugPrint("Labour save error: $e");
//                 } finally {
//                   if (mounted) {
//                     setState(() {
//                       isSubmitting = false;
//                     });
//                   }
//                 }
//               },
//               child: isSubmitting
//                   ? const SizedBox(
//                 height: 18,
//                 width: 18,
//                 child: CircularProgressIndicator(
//                   strokeWidth: 2,
//                   color: Colors.white,
//                 ),
//               )
//                   : Text(
//                 widget.labour == null
//                     ? "Save"
//                     : "Update",
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }