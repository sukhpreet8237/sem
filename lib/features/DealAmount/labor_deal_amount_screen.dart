// // ─── lib/features/DealAmount/labour_deal_amount_screen.dart ───
// //
// // Usage: push this screen passing the labour object.
// // It fetches all deal amounts for that labour and lets you create/edit them.
//
// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:intl/intl.dart';
// import 'package:sem_group_new/features/DealAmount/deal_amount_model.dart';
//
// import 'package:sem_group_new/features/auth/model/labour_model.dart';
// import 'package:sem_group_new/theme/app_colors.dart';
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  MAIN SCREEN
// // ══════════════════════════════════════════════════════════════════════════════
//
// class LabourDealAmountScreen extends ConsumerWidget {
//   final Labour labour;
//
//   const LabourDealAmountScreen({super.key, required this.labour});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(labourDealAmountProvider(labour.id));
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       body: CustomScrollView(
//         slivers: [
//           // ── APP BAR ──────────────────────────────────────────────
//           SliverAppBar(
//             expandedHeight: 155,
//             pinned: true,
//             backgroundColor: AppColors.primary,
//             foregroundColor: Colors.white,
//             elevation: 0,
//             leading: IconButton(
//               icon: const Icon(Icons.arrow_back_ios_rounded,
//                   color: Colors.white, size: 20),
//               onPressed: () => Navigator.pop(context),
//             ),
//             actions: [
//               IconButton(
//                 icon:
//                 const Icon(Icons.refresh_rounded, color: Colors.white),
//                 onPressed: () => ref
//                     .read(labourDealAmountProvider(labour.id).notifier)
//                     .fetch(),
//               ),
//             ],
//             flexibleSpace: FlexibleSpaceBar(
//               titlePadding: const EdgeInsets.only(left: 20, bottom: 14),
//               title: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(labour.name,
//                       style: const TextStyle(
//                           color: Colors.white,
//                           fontSize: 17,
//                           fontWeight: FontWeight.w800)),
//                   Text("Deal Amounts",
//                       style: TextStyle(
//                           color: Colors.white.withOpacity(0.75),
//                           fontSize: 11)),
//                 ],
//               ),
//               background: _AppBarBg(labour: labour),
//             ),
//           ),
//
//           // ── CONTENT ──────────────────────────────────────────────
//           state.when(
//             loading: () => const SliverFillRemaining(
//               child: _Loader(),
//             ),
//             error: (e, _) => SliverFillRemaining(
//               child: _ErrorView(
//                 message: e.toString(),
//                 onRetry: () => ref
//                     .read(labourDealAmountProvider(labour.id).notifier)
//                     .fetch(),
//               ),
//             ),
//             data: (records) {
//               if (records.isEmpty) {
//                 return SliverFillRemaining(
//                   child: _EmptyView(
//                     onAdd: () => _openCreateSheet(context, ref),
//                   ),
//                 );
//               }
//
//               // Summary card
//               final grandTotal =
//               records.fold(0, (s, r) => s + r.totalAmount);
//
//               return SliverToBoxAdapter(
//                 child: Padding(
//                   padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
//                   child: Column(
//                     children: [
//                       // Total summary
//                       _TotalCard(
//                           count: records.length,
//                           total: grandTotal),
//                       const SizedBox(height: 16),
//
//                       // Section header
//                       _SectionHeader(
//                         title: "DEAL RECORDS",
//                         trailing: TextButton.icon(
//                           onPressed: () =>
//                               _openCreateSheet(context, ref),
//                           icon: const Icon(Icons.add_rounded, size: 16),
//                           label: const Text("Add New"),
//                           style: TextButton.styleFrom(
//                             foregroundColor: AppColors.primary,
//                             textStyle: const TextStyle(
//                                 fontSize: 12,
//                                 fontWeight: FontWeight.w700),
//                           ),
//                         ),
//                       ),
//                       const SizedBox(height: 10),
//
//                       // Record cards
//                       ...records.asMap().entries.map(
//                             (e) => _DealRecordCard(
//                           record: e.value,
//                           index: e.key,
//                           onEdit: () => _openEditSheet(
//                               context, ref, e.value),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: () => _openCreateSheet(context, ref),
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         icon: const Icon(Icons.add_rounded),
//         label: const Text("Add Deal Amount",
//             style: TextStyle(fontWeight: FontWeight.w700)),
//       ),
//     );
//   }
//
//   void _openCreateSheet(BuildContext context, WidgetRef ref) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) => _DealAmountFormSheet(
//         labour: labour,
//         existing: null,
//         onSuccess: (record) => ref
//             .read(labourDealAmountProvider(labour.id).notifier)
//             .addRecord(record),
//       ),
//     );
//   }
//
//   void _openEditSheet(
//       BuildContext context, WidgetRef ref, DealAmountRecord record) {
//     showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) => _DealAmountFormSheet(
//         labour: labour,
//         existing: record,
//         onSuccess: (updated) => ref
//             .read(labourDealAmountProvider(labour.id).notifier)
//             .updateRecord(updated),
//       ),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  CREATE / EDIT FORM SHEET
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _DealAmountFormSheet extends ConsumerStatefulWidget {
//   final Labour labour;
//   final DealAmountRecord? existing;
//   final void Function(DealAmountRecord) onSuccess;
//
//   const _DealAmountFormSheet({
//     required this.labour,
//     required this.existing,
//     required this.onSuccess,
//   });
//
//   @override
//   ConsumerState<_DealAmountFormSheet> createState() =>
//       _DealAmountFormSheetState();
// }
//
// class _PurposeRow {
//   String purpose;
//   final TextEditingController amountCtrl;
//
//   _PurposeRow({required this.purpose})
//       : amountCtrl = TextEditingController();
//
//   _PurposeRow.prefilled({required this.purpose, required int amount})
//       : amountCtrl = TextEditingController(text: amount.toString());
//
//   void dispose() => amountCtrl.dispose();
// }
//
// class _DealAmountFormSheetState
//     extends ConsumerState<_DealAmountFormSheet> {
//   final _formKey = GlobalKey<FormState>();
//   final _remarksCtrl = TextEditingController();
//   final _vehicleCtrl = TextEditingController();
//   final _scrollCtrl = ScrollController();
//   final List<_PurposeRow> _rows = [];
//
//   // Exhibition selection — user picks from labour's exhibitions
//   String? _selectedExhibitionId;
//   String _selectedExhibitionName = '';
//
//   bool get _isEdit => widget.existing != null;
//
//   @override
//   void initState() {
//     super.initState();
//
//     if (_isEdit) {
//       // Pre-fill from existing record
//       _selectedExhibitionId = widget.existing!.exhibitionId;
//       _selectedExhibitionName = widget.existing!.exhibitionName;
//       _remarksCtrl.text = widget.existing!.remarks;
//       for (final p in widget.existing!.purposes) {
//         _rows.add(_PurposeRow.prefilled(
//             purpose: p.purpose, amount: p.amount));
//       }
//     } else {
//       // Default: first exhibition of the labour, one empty row
//       if (widget.labour.exhibitions.isNotEmpty) {
//         _selectedExhibitionId = widget.labour.exhibitions.first.id;
//         _selectedExhibitionName = widget.labour.exhibitions.first.name;
//       }
//       _addRow();
//     }
//   }
//
//   @override
//   void dispose() {
//     _remarksCtrl.dispose();
//     _vehicleCtrl.dispose();
//     _scrollCtrl.dispose();
//     for (final r in _rows) r.dispose();
//     super.dispose();
//   }
//
//   void _addRow() {
//     setState(() => _rows.add(_PurposeRow(purpose: kDealAmountPurposes.first)));
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (_scrollCtrl.hasClients) {
//         _scrollCtrl.animateTo(
//           _scrollCtrl.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }
//
//   void _removeRow(int i) {
//     if (_rows.length == 1) return;
//     setState(() {
//       _rows[i].dispose();
//       _rows.removeAt(i);
//     });
//   }
//
//   Future<void> _submit() async {
//     if (!(_formKey.currentState?.validate() ?? false)) return;
//     if (_selectedExhibitionId == null) {
//       _snack("Please select an exhibition", isError: true);
//       return;
//     }
//
//     final entries = _rows
//         .map((r) => DealAmountEntry(
//       purpose: r.purpose,
//       amount: int.tryParse(r.amountCtrl.text.trim()) ?? 0,
//     ))
//         .toList();
//
//     bool success;
//     if (_isEdit) {
//       success = await ref.read(updateDealAmountProvider.notifier).update(
//         dealAmountId: widget.existing!.id,
//         exhibitionId: _selectedExhibitionId!,
//         labourId: widget.labour.id,
//         purposes: entries,
//         remarks: _remarksCtrl.text.trim(),
//         vehicleNo: _vehicleCtrl.text.trim().isEmpty
//             ? null
//             : _vehicleCtrl.text.trim(),
//       );
//       if (!mounted) return;
//       if (success) {
//         widget.onSuccess(ref.read(updateDealAmountProvider).result!);
//         ref.read(updateDealAmountProvider.notifier).reset();
//       }
//     } else {
//       success = await ref.read(createDealAmountProvider.notifier).create(
//         exhibitionId: _selectedExhibitionId!,
//         labourId: widget.labour.id,
//         purposes: entries,
//         remarks: _remarksCtrl.text.trim(),
//         vehicleNo: _vehicleCtrl.text.trim().isEmpty
//             ? null
//             : _vehicleCtrl.text.trim(),
//       );
//       if (!mounted) return;
//       if (success) {
//         widget.onSuccess(ref.read(createDealAmountProvider).result!);
//         ref.read(createDealAmountProvider.notifier).reset();
//       }
//     }
//
//     if (!mounted) return;
//     if (success) {
//       Navigator.pop(context);
//       _snack(_isEdit
//           ? "Deal amount updated successfully"
//           : "Deal amount created successfully");
//     }
//   }
//
//   void _snack(String msg, {bool isError = false}) {
//     ScaffoldMessenger.of(context).showSnackBar(SnackBar(
//       behavior: SnackBarBehavior.floating,
//       backgroundColor: isError ? AppColors.error : const Color(0xFF059669),
//       shape:
//       RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//       margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//       content: Row(children: [
//         Icon(
//             isError
//                 ? Icons.error_outline_rounded
//                 : Icons.check_circle_rounded,
//             color: Colors.white,
//             size: 18),
//         const SizedBox(width: 10),
//         Expanded(
//             child: Text(msg,
//                 style: const TextStyle(
//                     color: Colors.white, fontWeight: FontWeight.w600))),
//       ]),
//     ));
//   }
//
//   int get _liveTotal =>
//       _rows.fold(0, (s, r) => s + (int.tryParse(r.amountCtrl.text) ?? 0));
//
//   @override
//   Widget build(BuildContext context) {
//     final createState = ref.watch(createDealAmountProvider);
//     final updateState = ref.watch(updateDealAmountProvider);
//     final isLoading =
//         createState.isLoading || updateState.isLoading;
//     final isError = createState.isError || updateState.isError;
//     final errorMsg =
//         createState.errorMessage ?? updateState.errorMessage ?? '';
//     final isNetwork =
//         createState.isNetworkError || updateState.isNetworkError;
//
//     final pad = MediaQuery.of(context).viewInsets.bottom;
//     final height = MediaQuery.of(context).size.height;
//
//     return Container(
//       constraints: BoxConstraints(maxHeight: height * 0.92),
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // Handle
//           Center(
//             child: Container(
//               margin: const EdgeInsets.symmetric(vertical: 12),
//               width: 40, height: 4,
//               decoration: BoxDecoration(
//                   color: Colors.grey[300],
//                   borderRadius: BorderRadius.circular(2)),
//             ),
//           ),
//
//           // Header
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: Row(children: [
//               Container(
//                 padding: const EdgeInsets.all(10),
//                 decoration: BoxDecoration(
//                     color: AppColors.primary.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12)),
//                 child: Icon(
//                   _isEdit ? Icons.edit_rounded : Icons.add_circle_rounded,
//                   color: AppColors.primary, size: 22,
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(_isEdit ? "Edit Deal Amount" : "New Deal Amount",
//                         style: const TextStyle(
//                             fontSize: 18,
//                             fontWeight: FontWeight.w800,
//                             color: AppColors.textPrimary)),
//                     Text(widget.labour.name,
//                         style: const TextStyle(
//                             fontSize: 12,
//                             color: AppColors.textSecondary)),
//                   ],
//                 ),
//               ),
//               IconButton(
//                 onPressed: () => Navigator.pop(context),
//                 icon: const Icon(Icons.close_rounded),
//                 color: AppColors.textSecondary,
//               ),
//             ]),
//           ),
//
//           const SizedBox(height: 8),
//
//           // Scrollable body
//           Expanded(
//             child: Form(
//               key: _formKey,
//               child: SingleChildScrollView(
//                 controller: _scrollCtrl,
//                 padding: EdgeInsets.fromLTRB(20, 8, 20, pad + 8),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Error banner
//                     if (isError) ...[
//                       _ErrorBanner(
//                           message: errorMsg,
//                           isNetwork: isNetwork,
//                           onRetry: _submit),
//                       const SizedBox(height: 12),
//                     ],
//
//                     // Exhibition picker
//                     if (!_isEdit) ...[
//                       _Label("Exhibition"),
//                       const SizedBox(height: 8),
//                       _ExhibitionPicker(
//                         exhibitions: widget.labour.exhibitions,
//                         selectedId: _selectedExhibitionId,
//                         onChanged: (ex) => setState(() {
//                           _selectedExhibitionId = ex.id;
//                           _selectedExhibitionName = ex.name;
//                         }),
//                       ),
//                       const SizedBox(height: 16),
//                     ] else ...[
//                       // Show exhibition as read-only in edit mode
//                       Container(
//                         padding: const EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: AppColors.primary.withOpacity(0.05),
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(
//                               color: AppColors.primary.withOpacity(0.2)),
//                         ),
//                         child: Row(children: [
//                           const Icon(Icons.store_rounded,
//                               color: AppColors.primary, size: 18),
//                           const SizedBox(width: 10),
//                           Expanded(
//                             child: Text(_selectedExhibitionName,
//                                 style: const TextStyle(
//                                     fontSize: 14,
//                                     fontWeight: FontWeight.w600,
//                                     color: AppColors.textPrimary)),
//                           ),
//                         ]),
//                       ),
//                       const SizedBox(height: 16),
//                     ],
//
//                     // Purpose rows
//                     _Label("Purposes & Amounts"),
//                     const SizedBox(height: 8),
//
//                     ...List.generate(_rows.length, (i) => Padding(
//                       padding: const EdgeInsets.only(bottom: 10),
//                       child: _PurposeRowWidget(
//                         key: ValueKey(i),
//                         row: _rows[i],
//                         index: i,
//                         total: _rows.length,
//                         onRemove: () => _removeRow(i),
//                         onPurposeChanged: (v) =>
//                             setState(() => _rows[i].purpose = v),
//                         onAmountChanged: () => setState(() {}),
//                       ),
//                     )),
//
//                     // Add another
//                     GestureDetector(
//                       onTap: _addRow,
//                       child: Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.symmetric(vertical: 12),
//                         decoration: BoxDecoration(
//                           border: Border.all(
//                               color: AppColors.primary.withOpacity(0.4)),
//                           borderRadius: BorderRadius.circular(12),
//                           color: AppColors.primary.withOpacity(0.04),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Icon(Icons.add_circle_outline_rounded,
//                                 color: AppColors.primary, size: 18),
//                             const SizedBox(width: 8),
//                             Text("Add Another Purpose",
//                                 style: TextStyle(
//                                     color: AppColors.primary,
//                                     fontWeight: FontWeight.w600,
//                                     fontSize: 13)),
//                           ],
//                         ),
//                       ),
//                     ),
//
//                     // Live total
//                     if (_liveTotal > 0) ...[
//                       const SizedBox(height: 10),
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 14, vertical: 10),
//                         decoration: BoxDecoration(
//                           color: AppColors.primary.withOpacity(0.07),
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Row(children: [
//                           Icon(Icons.calculate_rounded,
//                               color: AppColors.primary, size: 16),
//                           const SizedBox(width: 8),
//                           Text(
//                             "${_rows.length} purpose${_rows.length > 1 ? 's' : ''}  •  Total: ₹${_fmt(_liveTotal)}",
//                             style: TextStyle(
//                                 color: AppColors.primary,
//                                 fontWeight: FontWeight.w700,
//                                 fontSize: 13),
//                           ),
//                         ]),
//                       ),
//                     ],
//
//                     const SizedBox(height: 16),
//
//                     // Remarks
//                     _Label("Remarks (Optional)"),
//                     const SizedBox(height: 8),
//                     TextFormField(
//                       controller: _remarksCtrl,
//                       maxLines: 2,
//                       textCapitalization: TextCapitalization.sentences,
//                       style: const TextStyle(
//                           fontSize: 14, color: AppColors.textPrimary),
//                       decoration: _fieldDecor(
//                           hint: "e.g. Labour payment for setup",
//                           icon: Icons.notes_rounded,
//                           multiline: true),
//                     ),
//
//                     const SizedBox(height: 8),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//
//           // Submit button
//           Container(
//             padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + pad),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               border: Border(
//                   top: BorderSide(color: Colors.grey.shade100)),
//             ),
//             child: SizedBox(
//               width: double.infinity,
//               height: 52,
//               child: ElevatedButton(
//                 onPressed: isLoading ? null : _submit,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: AppColors.primary,
//                   foregroundColor: Colors.white,
//                   disabledBackgroundColor:
//                   AppColors.primary.withOpacity(0.6),
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16)),
//                   elevation: 0,
//                 ),
//                 child: isLoading
//                     ? const SizedBox(
//                     width: 22, height: 22,
//                     child: CircularProgressIndicator(
//                         strokeWidth: 2.5, color: Colors.white))
//                     : Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     Icon(
//                       _isEdit
//                           ? Icons.save_rounded
//                           : Icons.cloud_upload_rounded,
//                       size: 20,
//                     ),
//                     const SizedBox(width: 8),
//                     Text(
//                       _isEdit ? "Update Deal Amount" : "Create Deal Amount",
//                       style: const TextStyle(
//                           fontSize: 15,
//                           fontWeight: FontWeight.w700),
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
// //  DEAL RECORD CARD
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _DealRecordCard extends StatelessWidget {
//   final DealAmountRecord record;
//   final int index;
//   final VoidCallback onEdit;
//
//   const _DealRecordCard({
//     required this.record,
//     required this.index,
//     required this.onEdit,
//   });
//
//   static const _accents = [
//     Color(0xFF0D9488), Color(0xFF0891B2), Color(0xFF7C3AED),
//     Color(0xFFDB2777), Color(0xFFD97706), Color(0xFF059669),
//   ];
//
//   Color get _accent => _accents[index % _accents.length];
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(18),
//         border: Border.all(color: AppColors.border),
//         boxShadow: [
//           BoxShadow(
//               color: _accent.withOpacity(0.07),
//               blurRadius: 12, offset: const Offset(0, 3)),
//         ],
//       ),
//       child: ClipRRect(
//         borderRadius: BorderRadius.circular(18),
//         child: Column(children: [
//           // Header
//           Container(
//             padding: const EdgeInsets.all(14),
//             decoration: BoxDecoration(color: _accent.withOpacity(0.05)),
//             child: Row(children: [
//               Container(
//                 padding: const EdgeInsets.all(9),
//                 decoration: BoxDecoration(
//                     color: _accent.withOpacity(0.12),
//                     borderRadius: BorderRadius.circular(11)),
//                 child: Icon(Icons.store_rounded, color: _accent, size: 18),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(record.exhibitionName,
//                         style: const TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w700,
//                             color: AppColors.textPrimary)),
//                     Text(
//                       DateFormat('dd MMM yyyy')
//                           .format(record.updatedAt.toLocal()),
//                       style: const TextStyle(
//                           fontSize: 11, color: AppColors.textSecondary),
//                     ),
//                   ],
//                 ),
//               ),
//               // Total amount
//               Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
//                 Text("₹${_fmt(record.totalAmount)}",
//                     style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w800,
//                         color: _accent)),
//                 Text("total",
//                     style: TextStyle(
//                         fontSize: 9,
//                         color: _accent.withOpacity(0.7))),
//               ]),
//               const SizedBox(width: 8),
//               GestureDetector(
//                 onTap: onEdit,
//                 child: Container(
//                   padding: const EdgeInsets.all(7),
//                   decoration: BoxDecoration(
//                       color: _accent.withOpacity(0.1),
//                       borderRadius: BorderRadius.circular(9)),
//                   child: Icon(Icons.edit_rounded, color: _accent, size: 16),
//                 ),
//               ),
//             ]),
//           ),
//
//           // Purpose breakdown
//           Padding(
//             padding: const EdgeInsets.all(14),
//             child: Column(children: [
//               ...record.purposes.asMap().entries.map((e) {
//                 final p = e.value;
//                 final emoji = kPurposeIcons[p.purpose] ?? '💼';
//                 final label = kPurposeLabels[p.purpose] ?? p.purpose;
//                 return Padding(
//                   padding: const EdgeInsets.only(bottom: 8),
//                   child: Row(children: [
//                     Container(
//                       width: 32, height: 32,
//                       decoration: BoxDecoration(
//                           color: _accent.withOpacity(0.08),
//                           borderRadius: BorderRadius.circular(9)),
//                       child: Center(
//                           child: Text(emoji,
//                               style: const TextStyle(fontSize: 15))),
//                     ),
//                     const SizedBox(width: 10),
//                     Expanded(
//                         child: Text(label,
//                             style: const TextStyle(
//                                 fontSize: 13,
//                                 fontWeight: FontWeight.w500,
//                                 color: AppColors.textPrimary))),
//                     Text("₹${_fmt(p.amount)}",
//                         style: TextStyle(
//                             fontSize: 14,
//                             fontWeight: FontWeight.w800,
//                             color: _accent)),
//                   ]),
//                 );
//               }),
//
//               // Remarks
//               if (record.remarks.isNotEmpty) ...[
//                 const Divider(height: 12, color: AppColors.border),
//                 Row(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Icon(Icons.notes_rounded,
//                         size: 13, color: AppColors.textSecondary),
//                     const SizedBox(width: 6),
//                     Expanded(
//                         child: Text(record.remarks,
//                             style: const TextStyle(
//                                 fontSize: 12,
//                                 color: AppColors.textSecondary))),
//                   ],
//                 ),
//               ],
//             ]),
//           ),
//         ]),
//       ),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  PURPOSE ROW WIDGET
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _PurposeRowWidget extends StatelessWidget {
//   final _PurposeRow row;
//   final int index, total;
//   final VoidCallback onRemove;
//   final void Function(String) onPurposeChanged;
//   final VoidCallback onAmountChanged;
//
//   const _PurposeRowWidget({
//     super.key,
//     required this.row, required this.index, required this.total,
//     required this.onRemove, required this.onPurposeChanged,
//     required this.onAmountChanged,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.grey.shade50,
//         borderRadius: BorderRadius.circular(16),
//         border: Border.all(color: Colors.grey.shade200),
//       ),
//       child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         Row(children: [
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//             decoration: BoxDecoration(
//                 color: AppColors.primary.withOpacity(0.1),
//                 borderRadius: BorderRadius.circular(8)),
//             child: Text("Entry ${index + 1}",
//                 style: TextStyle(
//                     fontSize: 11,
//                     fontWeight: FontWeight.w700,
//                     color: AppColors.primary)),
//           ),
//           const Spacer(),
//           if (total > 1)
//             GestureDetector(
//               onTap: onRemove,
//               child: Container(
//                 padding: const EdgeInsets.all(4),
//                 decoration: BoxDecoration(
//                     color: AppColors.error.withOpacity(0.08),
//                     borderRadius: BorderRadius.circular(8)),
//                 child: Icon(Icons.delete_outline_rounded,
//                     color: AppColors.error, size: 18),
//               ),
//             ),
//         ]),
//         const SizedBox(height: 12),
//
//         // Purpose dropdown
//         const _Label("Purpose"),
//         const SizedBox(height: 6),
//         DropdownButtonFormField<String>(
//           value: row.purpose,
//           isExpanded: true,
//           decoration: _dropDecor(),
//           items: kDealAmountPurposes.map((p) => DropdownMenuItem(
//             value: p,
//             child: Row(children: [
//               Text(kPurposeIcons[p] ?? '💼',
//                   style: const TextStyle(fontSize: 15)),
//               const SizedBox(width: 8),
//               Text(kPurposeLabels[p] ?? p,
//                   style: const TextStyle(
//                       fontSize: 13, fontWeight: FontWeight.w500)),
//             ]),
//           )).toList(),
//           onChanged: (v) => onPurposeChanged(v ?? row.purpose),
//         ),
//
//         const SizedBox(height: 12),
//
//         // Amount
//         const _Label("Amount (₹)"),
//         const SizedBox(height: 6),
//         TextFormField(
//           controller: row.amountCtrl,
//           keyboardType: TextInputType.number,
//           onChanged: (_) => onAmountChanged(),
//           style: const TextStyle(
//               fontSize: 15,
//               fontWeight: FontWeight.w700,
//               color: AppColors.textPrimary),
//           decoration: _fieldDecor(hint: "Enter amount",
//               icon: Icons.currency_rupee_rounded),
//           validator: (v) {
//             if (v == null || v.trim().isEmpty) return "Required";
//             if ((int.tryParse(v.trim()) ?? 0) <= 0) return "Must be > 0";
//             return null;
//           },
//         ),
//       ]),
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  EXHIBITION PICKER
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _ExhibitionPicker extends StatelessWidget {
//   final List<LabourExhibition> exhibitions;
//   final String? selectedId;
//   final void Function(LabourExhibition) onChanged;
//
//   const _ExhibitionPicker({
//     required this.exhibitions,
//     required this.selectedId,
//     required this.onChanged,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     if (exhibitions.isEmpty) {
//       return Container(
//         padding: const EdgeInsets.all(14),
//         decoration: BoxDecoration(
//           color: AppColors.error.withOpacity(0.06),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: AppColors.error.withOpacity(0.2)),
//         ),
//         child: const Text("No exhibitions assigned to this labour",
//             style: TextStyle(fontSize: 13, color: AppColors.error)),
//       );
//     }
//
//     return DropdownButtonFormField<String>(
//       value: selectedId,
//       isExpanded: true,
//       decoration: _dropDecor(),
//       items: exhibitions.map((ex) => DropdownMenuItem(
//         value: ex.id,
//         child: Row(children: [
//           const Icon(Icons.store_rounded,
//               color: AppColors.primary, size: 16),
//           const SizedBox(width: 8),
//           Expanded(
//             child: Text(ex.name,
//                 style: const TextStyle(
//                     fontSize: 13, fontWeight: FontWeight.w600),
//                 overflow: TextOverflow.ellipsis),
//           ),
//         ]),
//       )).toList(),
//       onChanged: (id) {
//         if (id == null) return;
//         final ex = exhibitions.firstWhere((e) => e.id == id);
//         onChanged(ex);
//       },
//     );
//   }
// }
//
// // ══════════════════════════════════════════════════════════════════════════════
// //  SMALL COMPONENTS
// // ══════════════════════════════════════════════════════════════════════════════
//
// class _TotalCard extends StatelessWidget {
//   final int count, total;
//   const _TotalCard({required this.count, required this.total});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(18),
//       decoration: BoxDecoration(
//         gradient: const LinearGradient(
//           colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
//           begin: Alignment.topLeft,
//           end: Alignment.bottomRight,
//         ),
//         borderRadius: BorderRadius.circular(18),
//         boxShadow: [
//           BoxShadow(
//               color: AppColors.primary.withOpacity(0.25),
//               blurRadius: 14, offset: const Offset(0, 5)),
//         ],
//       ),
//       child: Row(children: [
//         Expanded(
//           child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//             const Text("Total Deal Amount",
//                 style: TextStyle(color: Colors.white70, fontSize: 12)),
//             const SizedBox(height: 4),
//             Text("₹${_fmt(total)}",
//                 style: const TextStyle(
//                     color: Colors.white,
//                     fontSize: 28,
//                     fontWeight: FontWeight.w900)),
//           ]),
//         ),
//         Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
//           const Icon(Icons.receipt_long_rounded,
//               color: Colors.white70, size: 18),
//           const SizedBox(height: 4),
//           Text("$count Record${count == 1 ? '' : 's'}",
//               style: const TextStyle(
//                   color: Colors.white, fontWeight: FontWeight.w700)),
//         ]),
//       ]),
//     );
//   }
// }
//
// class _SectionHeader extends StatelessWidget {
//   final String title;
//   final Widget? trailing;
//   const _SectionHeader({required this.title, this.trailing});
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(children: [
//       Container(
//           width: 3, height: 14,
//           decoration: BoxDecoration(
//               color: AppColors.primary,
//               borderRadius: BorderRadius.circular(4))),
//       const SizedBox(width: 8),
//       Text(title,
//           style: const TextStyle(
//               fontSize: 11,
//               fontWeight: FontWeight.w700,
//               color: AppColors.textSecondary,
//               letterSpacing: 1.2)),
//       if (trailing != null) ...[const Spacer(), trailing!],
//     ]);
//   }
// }
//
// class _AppBarBg extends StatelessWidget {
//   final Labour labour;
//   const _AppBarBg({required this.labour});
//
//   @override
//   Widget build(BuildContext context) {
//     return Stack(fit: StackFit.expand, children: [
//       Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [Color(0xFF0D9488), Color(0xFF0F766E)],
//           ),
//         ),
//       ),
//       Positioned(
//         right: -30, top: -20,
//         child: Container(
//           width: 160, height: 160,
//           decoration: BoxDecoration(
//               shape: BoxShape.circle,
//               color: Colors.white.withOpacity(0.06)),
//         ),
//       ),
//       Positioned(
//         right: 16, bottom: 10,
//         child: Icon(Icons.currency_rupee_rounded,
//             size: 64, color: Colors.white.withOpacity(0.09)),
//       ),
//     ]);
//   }
// }
//
// class _Label extends StatelessWidget {
//   final String text;
//   const _Label(this.text);
//   @override
//   Widget build(BuildContext context) => Text(text,
//       style: const TextStyle(
//           fontSize: 12,
//           fontWeight: FontWeight.w600,
//           color: AppColors.textSecondary));
// }
//
// class _ErrorBanner extends StatelessWidget {
//   final String message;
//   final bool isNetwork;
//   final VoidCallback onRetry;
//   const _ErrorBanner(
//       {required this.message, required this.isNetwork, required this.onRetry});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: AppColors.error.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: AppColors.error.withOpacity(0.3)),
//       ),
//       child: Row(children: [
//         Icon(isNetwork ? Icons.wifi_off_rounded : Icons.error_outline_rounded,
//             color: AppColors.error, size: 18),
//         const SizedBox(width: 8),
//         Expanded(
//             child: Text(message,
//                 style: const TextStyle(
//                     fontSize: 12,
//                     color: AppColors.error,
//                     fontWeight: FontWeight.w500))),
//         TextButton(
//           onPressed: onRetry,
//           style: TextButton.styleFrom(
//               foregroundColor: AppColors.error,
//               padding: const EdgeInsets.symmetric(horizontal: 6),
//               minimumSize: Size.zero,
//               tapTargetSize: MaterialTapTargetSize.shrinkWrap),
//           child: const Text("Retry",
//               style:
//               TextStyle(fontSize: 11, fontWeight: FontWeight.w700)),
//         ),
//       ]),
//     );
//   }
// }
//
// class _Loader extends StatelessWidget {
//   const _Loader();
//   @override
//   Widget build(BuildContext context) {
//     return const Center(
//       child: Column(mainAxisSize: MainAxisSize.min, children: [
//         SizedBox(
//             width: 36, height: 36,
//             child: CircularProgressIndicator(
//                 color: AppColors.primary, strokeWidth: 3)),
//         SizedBox(height: 14),
//         Text("Loading deal amounts...",
//             style: TextStyle(
//                 color: AppColors.textSecondary, fontSize: 13)),
//       ]),
//     );
//   }
// }
//
// class _ErrorView extends StatelessWidget {
//   final String message;
//   final VoidCallback onRetry;
//   const _ErrorView({required this.message, required this.onRetry});
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Padding(
//         padding: const EdgeInsets.all(32),
//         child: Column(mainAxisSize: MainAxisSize.min, children: [
//           Container(
//             padding: const EdgeInsets.all(20),
//             decoration: BoxDecoration(
//                 color: AppColors.error.withOpacity(0.08),
//                 shape: BoxShape.circle),
//             child: const Icon(Icons.wifi_off_rounded,
//                 size: 40, color: AppColors.error),
//           ),
//           const SizedBox(height: 16),
//           const Text("Failed to load",
//               style: TextStyle(
//                   fontSize: 16,
//                   fontWeight: FontWeight.w700,
//                   color: AppColors.textPrimary)),
//           const SizedBox(height: 6),
//           Text(message,
//               style: const TextStyle(
//                   fontSize: 12, color: AppColors.textSecondary),
//               textAlign: TextAlign.center),
//           const SizedBox(height: 20),
//           ElevatedButton.icon(
//             onPressed: onRetry,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: AppColors.primary,
//               foregroundColor: Colors.white,
//               shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12)),
//             ),
//             icon: const Icon(Icons.refresh_rounded, size: 18),
//             label: const Text("Try Again",
//                 style: TextStyle(fontWeight: FontWeight.w600)),
//           ),
//         ]),
//       ),
//     );
//   }
// }
//
// class _EmptyView extends StatelessWidget {
//   final VoidCallback onAdd;
//   const _EmptyView({required this.onAdd});
//
//   @override
//   Widget build(BuildContext context) {
//     return Center(
//       child: Column(mainAxisSize: MainAxisSize.min, children: [
//         Container(
//           padding: const EdgeInsets.all(24),
//           decoration: BoxDecoration(
//               color: AppColors.primary.withOpacity(0.07),
//               shape: BoxShape.circle),
//           child: const Icon(Icons.currency_rupee_rounded,
//               size: 52, color: AppColors.primary),
//         ),
//         const SizedBox(height: 20),
//         const Text("No Deal Amounts",
//             style: TextStyle(
//                 fontSize: 17,
//                 fontWeight: FontWeight.w700,
//                 color: AppColors.textPrimary)),
//         const SizedBox(height: 6),
//         const Text("Tap below to add the first deal amount",
//             style: TextStyle(
//                 fontSize: 13, color: AppColors.textSecondary)),
//         const SizedBox(height: 20),
//         ElevatedButton.icon(
//           onPressed: onAdd,
//           style: ElevatedButton.styleFrom(
//             backgroundColor: AppColors.primary,
//             foregroundColor: Colors.white,
//             shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(12)),
//           ),
//           icon: const Icon(Icons.add_rounded, size: 18),
//           label: const Text("Add Deal Amount",
//               style: TextStyle(fontWeight: FontWeight.w700)),
//         ),
//       ]),
//     );
//   }
// }
//
// // ── Helpers ──────────────────────────────────────────────────────────────────
//
// String _fmt(int v) => NumberFormat('#,##,###').format(v);
//
// InputDecoration _fieldDecor({
//   required String hint,
//   required IconData icon,
//   bool multiline = false,
// }) =>
//     InputDecoration(
//       hintText: hint,
//       hintStyle: TextStyle(
//           color: AppColors.textSecondary.withOpacity(0.45),
//           fontWeight: FontWeight.w400, fontSize: 13),
//       prefixIcon: multiline
//           ? null
//           : Padding(
//         padding: const EdgeInsets.only(left: 14, right: 10),
//         child: Icon(icon, color: AppColors.primary, size: 18),
//       ),
//       prefixIconConstraints: const BoxConstraints(minWidth: 0),
//       filled: true,
//       fillColor: Colors.white,
//       border: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: AppColors.border)),
//       enabledBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: BorderSide(color: AppColors.border)),
//       focusedBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: AppColors.primary, width: 2)),
//       errorBorder: OutlineInputBorder(
//           borderRadius: BorderRadius.circular(12),
//           borderSide: const BorderSide(color: AppColors.error, width: 1.5)),
//       contentPadding:
//       const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
//     );
//
// InputDecoration _dropDecor() => InputDecoration(
//   filled: true,
//   fillColor: Colors.white,
//   contentPadding:
//   const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//   border: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(12),
//       borderSide: BorderSide(color: AppColors.border)),
//   enabledBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(12),
//       borderSide: BorderSide(color: AppColors.border)),
//   focusedBorder: OutlineInputBorder(
//       borderRadius: BorderRadius.circular(12),
//       borderSide: const BorderSide(color: AppColors.primary, width: 2)),
// );