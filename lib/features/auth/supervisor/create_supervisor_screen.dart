// // ─── lib/features/auth/supervisor/create_supervisor_screen.dart ───
//
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/supervisor/supervisor_viewmodal.dart';
// import 'package:sem_group_new/theme/app_colors.dart';
//
// class CreateSupervisorScreen extends ConsumerStatefulWidget {
//   const CreateSupervisorScreen({super.key});
//
//   @override
//   ConsumerState<CreateSupervisorScreen> createState() =>
//       _CreateSupervisorScreenState();
// }
//
// class _CreateSupervisorScreenState
//     extends ConsumerState<CreateSupervisorScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _nameCtrl = TextEditingController();
//   final _phoneCtrl = TextEditingController();
//   final _addressCtrl = TextEditingController();
//   final _emailCtrl = TextEditingController();
//
//   // Track which field is focused for animated decoration
//   final _nameFocus = FocusNode();
//   final _phoneFocus = FocusNode();
//   final _addressFocus = FocusNode();
//   final _emailFocus = FocusNode();
//
//   @override
//   void dispose() {
//     _nameCtrl.dispose();
//     _phoneCtrl.dispose();
//     _addressCtrl.dispose();
//     _emailCtrl.dispose();
//     _nameFocus.dispose();
//     _phoneFocus.dispose();
//     _addressFocus.dispose();
//     _emailFocus.dispose();
//     super.dispose();
//   }
//
//   Future<void> _submit() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     final success = await ref.read(supervisorCreateProvider.notifier).create(
//       name: _nameCtrl.text.trim(),
//       phone: _phoneCtrl.text.trim(),
//       address: _addressCtrl.text.trim(),
//       email: _emailCtrl.text.trim(),
//     );
//
//     if (success && mounted) {
//       ref.read(supervisorCreateProvider.notifier).reset();
//       Navigator.pop(context);
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     final state = ref.watch(supervisorCreateProvider);
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: CustomScrollView(
//         slivers: [
//           // ── APP BAR ───────────────────────────────────────────────
//           SliverAppBar(
//             expandedHeight: 140,
//             pinned: true,
//             backgroundColor: AppColors.primary,
//             foregroundColor: Colors.white,
//             elevation: 0,
//             leading: IconButton(
//               icon: const Icon(Icons.arrow_back_ios_rounded,
//                   color: Colors.white, size: 20),
//               onPressed: () => Navigator.pop(context),
//             ),
//             flexibleSpace: FlexibleSpaceBar(
//               titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
//               title: const Text(
//                 "Add Supervisor",
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 20,
//                   fontWeight: FontWeight.w800,
//                   letterSpacing: 0.2,
//                 ),
//               ),
//               background: Stack(
//                 fit: StackFit.expand,
//                 children: [
//                   Container(
//                     decoration: const BoxDecoration(
//                       gradient: LinearGradient(
//                         begin: Alignment.topLeft,
//                         end: Alignment.bottomRight,
//                         colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
//                       ),
//                     ),
//                   ),
//                   // Decorative elements
//                   Positioned(
//                     right: -20,
//                     top: -30,
//                     child: Container(
//                       width: 180,
//                       height: 180,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white.withOpacity(0.05),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     right: 50,
//                     top: 20,
//                     child: Container(
//                       width: 80,
//                       height: 80,
//                       decoration: BoxDecoration(
//                         shape: BoxShape.circle,
//                         color: Colors.white.withOpacity(0.05),
//                       ),
//                     ),
//                   ),
//                   Positioned(
//                     right: 16,
//                     bottom: 12,
//                     child: Icon(
//                       Icons.person_add_rounded,
//                       size: 60,
//                       color: Colors.white.withOpacity(0.10),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           // ── FORM ──────────────────────────────────────────────────
//           SliverToBoxAdapter(
//             child: Padding(
//               padding: const EdgeInsets.fromLTRB(16, 24, 16, 100),
//               child: Form(
//                 key: _formKey,
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // ── Profile preview card ──────────────────────
//                     _ProfilePreviewCard(
//                       name: _nameCtrl.text,
//                       email: _emailCtrl.text,
//                     ),
//
//                     const SizedBox(height: 24),
//
//                     // ── Section: Personal Info ────────────────────
//                     _SectionHeader(
//                       icon: Icons.person_outline_rounded,
//                       title: "Personal Information",
//                     ),
//                     const SizedBox(height: 12),
//
//                     // Name
//                     _StyledField(
//                       controller: _nameCtrl,
//                       focusNode: _nameFocus,
//                       label: "Full Name",
//                       hint: "e.g. Ramesh Kumar",
//                       icon: Icons.badge_outlined,
//                       keyboardType: TextInputType.name,
//                       textCapitalization: TextCapitalization.words,
//                       onChanged: (_) => setState(() {}),
//                       validator: (v) {
//                         if (v == null || v.trim().isEmpty) {
//                           return "Name is required";
//                         }
//                         if (v.trim().length < 2) {
//                           return "Name too short";
//                         }
//                         return null;
//                       },
//                     ),
//
//                     const SizedBox(height: 14),
//
//                     // Phone
//                     _StyledField(
//                       controller: _phoneCtrl,
//                       focusNode: _phoneFocus,
//                       label: "Phone Number",
//                       hint: "e.g. 9876543210",
//                       icon: Icons.phone_outlined,
//                       keyboardType: TextInputType.phone,
//                       inputFormatters: [
//                         FilteringTextInputFormatter.digitsOnly,
//                         LengthLimitingTextInputFormatter(10),
//                       ],
//
//                       validator: (v) {
//
//                         if (v == null || v.trim().isEmpty) {
//                           return "Phone number is required";
//                         }
//
//                         final phone = v.trim();
//
//                         if (!RegExp(r'^[0-9]{10}$')
//                             .hasMatch(phone)) {
//
//                           return "Enter valid 10 digit phone number";
//                         }
//
//                         return null;
//                       },
//                     ),
//
//                     const SizedBox(height: 24),
//
//                     // ── Section: Contact Details ──────────────────
//                     _SectionHeader(
//                       icon: Icons.contact_mail_outlined,
//                       title: "Contact Details",
//                     ),
//                     const SizedBox(height: 12),
//
//                     // Email
//                     _StyledField(
//                       controller: _emailCtrl,
//                       focusNode: _emailFocus,
//                       label: "Email Address",
//                       hint: "e.g. john@example.com",
//                       icon: Icons.email_outlined,
//                       keyboardType: TextInputType.emailAddress,
//                       onChanged: (_) => setState(() {}),
//                       validator: (v) {
//                         if (v == null || v.trim().isEmpty) {
//                           return "Email is required";
//                         }
//                         if (!RegExp(r'^[\w-.]+@([\w-]+\.)+[\w]{2,4}$')
//                             .hasMatch(v.trim())) {
//                           return "Enter a valid email";
//                         }
//                         return null;
//                       },
//                     ),
//
//                     const SizedBox(height: 14),
//
//                     // Address
//                     _StyledField(
//                       controller: _addressCtrl,
//                       focusNode: _addressFocus,
//                       label: "Address",
//                       hint: "City, State, Country",
//                       icon: Icons.location_on_outlined,
//                       keyboardType: TextInputType.streetAddress,
//                       maxLines: 2,
//                       validator: (v) {
//                         if (v == null || v.trim().isEmpty) {
//                           return "Address is required";
//                         }
//                         return null;
//                       },
//                     ),
//
//                     const SizedBox(height: 24),
//
//                     // ── Error banner ──────────────────────────────
//                     if (state.error != null)
//                       _ErrorBanner(error: state.error!),
//
//                     if (state.error != null) const SizedBox(height: 16),
//
//                     // ── Submit button ─────────────────────────────
//                     _SubmitButton(
//                       isLoading: state.isLoading,
//                       onPressed: _submit,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  PROFILE PREVIEW CARD
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _ProfilePreviewCard extends StatelessWidget {
//   final String name;
//   final String email;
//
//   const _ProfilePreviewCard({required this.name, required this.email});
//
//   String _initials() {
//     final trimmed = name.trim();
//     if (trimmed.isEmpty) return "?";
//     final parts = trimmed.split(' ');
//     if (parts.length >= 2) {
//       return '${parts[0][0]}${parts[1][0]}'.toUpperCase();
//     }
//     return trimmed[0].toUpperCase();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(20),
//       decoration: BoxDecoration(
//         gradient: LinearGradient(
//           colors: [
//             AppColors.primary.withOpacity(0.08),
//             AppColors.secondary.withOpacity(0.05),
//           ],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(20),
//         border: Border.all(color: AppColors.border, width: 1),
//       ),
//       child: Row(
//         children: [
//           // Avatar
//           Container(
//             width: 64,
//             height: 64,
//             decoration: BoxDecoration(
//               gradient: const LinearGradient(
//                 colors: [Color(0xFF0D9488), Color(0xFF5EEAD4)],
//                 begin: Alignment.topLeft,
//                 end: Alignment.bottomRight,
//               ),
//               borderRadius: BorderRadius.circular(18),
//               boxShadow: [
//                 BoxShadow(
//                   color: AppColors.primary.withOpacity(0.3),
//                   blurRadius: 12,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Center(
//               child: Text(
//                 _initials(),
//                 style: const TextStyle(
//                   color: Colors.white,
//                   fontSize: 24,
//                   fontWeight: FontWeight.w800,
//                 ),
//               ),
//             ),
//           ),
//
//           const SizedBox(width: 16),
//
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(
//                   name.isEmpty ? "Supervisor Name" : name,
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.w700,
//                     color: name.isEmpty
//                         ? AppColors.textSecondary
//                         : AppColors.textPrimary,
//                   ),
//                 ),
//                 const SizedBox(height: 4),
//                 Text(
//                   email.isEmpty ? "email@example.com" : email,
//                   style: TextStyle(
//                     fontSize: 12,
//                     color: email.isEmpty
//                         ? AppColors.textSecondary.withOpacity(0.6)
//                         : AppColors.textSecondary,
//                   ),
//                 ),
//                 const SizedBox(height: 8),
//                 Container(
//                   padding: const EdgeInsets.symmetric(
//                       horizontal: 8, vertical: 3),
//                   decoration: BoxDecoration(
//                     color: AppColors.primary.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(6),
//                   ),
//                   child: const Text(
//                     "New Supervisor",
//                     style: TextStyle(
//                       fontSize: 10,
//                       fontWeight: FontWeight.w600,
//                       color: AppColors.primary,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  SECTION HEADER
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _SectionHeader extends StatelessWidget {
//   final IconData icon;
//   final String title;
//
//   const _SectionHeader({required this.icon, required this.title});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Container(
//           padding: const EdgeInsets.all(6),
//           decoration: BoxDecoration(
//             color: AppColors.primary.withOpacity(0.1),
//             borderRadius: BorderRadius.circular(8),
//           ),
//           child: Icon(icon, size: 16, color: AppColors.primary),
//         ),
//         const SizedBox(width: 10),
//         Text(
//           title,
//           style: const TextStyle(
//             fontSize: 13,
//             fontWeight: FontWeight.w700,
//             color: AppColors.textPrimary,
//             letterSpacing: 0.3,
//           ),
//         ),
//         const SizedBox(width: 10),
//         Expanded(
//           child: Container(
//             height: 1,
//             decoration: BoxDecoration(
//               gradient: LinearGradient(
//                 colors: [
//                   AppColors.border,
//                   AppColors.border.withOpacity(0),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  STYLED FIELD
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _StyledField extends StatefulWidget {
//   final TextEditingController controller;
//   final FocusNode focusNode;
//   final String label;
//   final String hint;
//   final IconData icon;
//   final TextInputType keyboardType;
//   final TextCapitalization textCapitalization;
//   final String? Function(String?)? validator;
//   final void Function(String)? onChanged;
//   final int maxLines;
//   final List<TextInputFormatter> inputFormatters;
//
//   const _StyledField({
//     required this.controller,
//     required this.focusNode,
//     required this.label,
//     required this.hint,
//     required this.icon,
//     this.keyboardType = TextInputType.text,
//     this.textCapitalization = TextCapitalization.none,
//     this.validator,
//     this.onChanged,
//     this.maxLines = 1,
//     this.inputFormatters = const [],
//   });
//
//   @override
//   State<_StyledField> createState() => _StyledFieldState();
// }
//
// class _StyledFieldState extends State<_StyledField> {
//   bool _isFocused = false;
//
//   @override
//   void initState() {
//     super.initState();
//     widget.focusNode.addListener(() {
//       setState(() => _isFocused = widget.focusNode.hasFocus);
//     });
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return AnimatedContainer(
//       duration: const Duration(milliseconds: 200),
//       decoration: BoxDecoration(
//         color: AppColors.surface,
//         borderRadius: BorderRadius.circular(14),
//         border: Border.all(
//           color: _isFocused ? AppColors.primary : AppColors.border,
//           width: _isFocused ? 1.5 : 1,
//         ),
//         boxShadow: _isFocused
//             ? [
//           BoxShadow(
//             color: AppColors.primary.withOpacity(0.08),
//             blurRadius: 10,
//             offset: const Offset(0, 3),
//           ),
//         ]
//             : [
//           BoxShadow(
//             color: Colors.black.withOpacity(0.03),
//             blurRadius: 4,
//             offset: const Offset(0, 2),
//           ),
//         ],
//       ),
//       child: TextFormField(
//         controller: widget.controller,
//         focusNode: widget.focusNode,
//         keyboardType: widget.keyboardType,
//         textCapitalization: widget.textCapitalization,
//         maxLines: widget.maxLines,
//         validator: widget.validator,
//         onChanged: widget.onChanged,
//         inputFormatters: widget.inputFormatters,
//         style: const TextStyle(
//           fontSize: 14,
//           color: AppColors.textPrimary,
//           fontWeight: FontWeight.w500,
//         ),
//         decoration: InputDecoration(
//           labelText: widget.label,
//           hintText: widget.hint,
//           labelStyle: TextStyle(
//             color:
//             _isFocused ? AppColors.primary : AppColors.textSecondary,
//             fontSize: 13,
//             fontWeight: FontWeight.w500,
//           ),
//           hintStyle: TextStyle(
//             color: AppColors.textSecondary.withOpacity(0.5),
//             fontSize: 13,
//           ),
//           prefixIcon: Padding(
//             padding: EdgeInsets.only(
//                 bottom: widget.maxLines > 1 ? 28 : 0),
//             child: Icon(
//               widget.icon,
//               size: 20,
//               color: _isFocused
//                   ? AppColors.primary
//                   : AppColors.textSecondary,
//             ),
//           ),
//           border: InputBorder.none,
//           contentPadding: const EdgeInsets.symmetric(
//               horizontal: 16, vertical: 14),
//           errorStyle: const TextStyle(
//               color: AppColors.error, fontSize: 11),
//         ),
//       ),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  ERROR BANNER
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _ErrorBanner extends StatelessWidget {
//   final String error;
//   const _ErrorBanner({required this.error});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: AppColors.error.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: AppColors.error.withOpacity(0.25)),
//       ),
//       child: Row(
//         children: [
//           const Icon(Icons.error_outline_rounded,
//               color: AppColors.error, size: 18),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Text(
//               error,
//               style: const TextStyle(
//                   color: AppColors.error, fontSize: 13),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  SUBMIT BUTTON
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _SubmitButton extends StatelessWidget {
//   final bool isLoading;
//   final VoidCallback onPressed;
//
//   const _SubmitButton({
//     required this.isLoading,
//     required this.onPressed,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return SizedBox(
//       width: double.infinity,
//       height: 54,
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: AppColors.primary,
//           foregroundColor: Colors.white,
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(16),
//           ),
//           elevation: 4,
//           shadowColor: AppColors.primary.withOpacity(0.4),
//         ),
//         onPressed: isLoading ? null : onPressed,
//         child: isLoading
//             ? const SizedBox(
//           width: 22,
//           height: 22,
//           child: CircularProgressIndicator(
//             color: Colors.white,
//             strokeWidth: 2.5,
//           ),
//         )
//             : Row(
//           mainAxisAlignment: MainAxisAlignment.center,
//           children: const [
//             Icon(Icons.check_circle_outline_rounded, size: 20),
//             SizedBox(width: 8),
//             Text(
//               "Create Supervisor",
//               style: TextStyle(
//                 fontSize: 16,
//                 fontWeight: FontWeight.w700,
//                 letterSpacing: 0.3,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }