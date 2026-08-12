//
// // ─── lib/features/DealAmount/add_deal_amount_sheet.dart ───
//
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/DealAmount/deal_amount_model.dart';
// import 'package:sem_group_new/features/DealAmount/deal_amount_provider.dart';
// import 'package:sem_group_new/theme/app_colors.dart';
//
// import 'deal_amount_repository.dart';
//
// class AddDealAmountSheet extends ConsumerStatefulWidget {
//   final String exhibitionId;
//   final String exhibitionName;
//  // final String labourId;
//   final String personId;
//   final bool isSupervisor;
//   final void Function(List<DealAmount> updatedList)? onSuccess;
//
//   const AddDealAmountSheet({
//     super.key,
//     required this.exhibitionId,
//     required this.exhibitionName,
//     required this.personId,
//     required this.isSupervisor,
//     this.onSuccess,
//   });
//
//   // const AddDealAmountSheet({
//   //   super.key,
//   //   required this.exhibitionId,
//   //   required this.exhibitionName,
//   //   required this.labourId,
//   //   this.onSuccess,
//   // });
//
//   // static Future<void> show(
//   //     BuildContext context, {
//   //       required String exhibitionId,
//   //       required String exhibitionName,
//   //       required String labourId,
//   //       void Function(List<DealAmount>)? onSuccess,
//   //     })
//
//
//   static Future<void> show(
//       BuildContext context, {
//         required String exhibitionId,
//         required String exhibitionName,
//         required String personId,
//         required bool isSupervisor,
//         void Function(List<DealAmount>)? onSuccess,
//       })
//   {
//     return showModalBottomSheet(
//       context: context,
//       isScrollControlled: true,
//       backgroundColor: Colors.transparent,
//       // builder: (_) => AddDealAmountSheet(
//       //   exhibitionId: exhibitionId,
//       //   exhibitionName: exhibitionName,
//       //   labourId: labourId,
//       //   onSuccess: onSuccess,
//       // ),
//
//
//         builder: (_) => AddDealAmountSheet(
//           exhibitionId: exhibitionId,
//           exhibitionName: exhibitionName,
//           personId: personId,
//           isSupervisor: isSupervisor,
//           onSuccess: onSuccess,
//         )
//     );
//   }
//
//   @override
//   ConsumerState<AddDealAmountSheet> createState() => _AddDealAmountSheetState();
// }
//
// class _EntryRow {
//   String purpose;
//   final TextEditingController amountController;
//
//   _EntryRow({required this.purpose})
//       : amountController = TextEditingController();
//
//   void dispose() => amountController.dispose();
// }
//
// class _AddDealAmountSheetState extends ConsumerState<AddDealAmountSheet> {
//   final _formKey = GlobalKey<FormState>();
//   final List<_EntryRow> _rows = [];
//   final ScrollController _scrollController = ScrollController();
//
//   @override
//   void initState() {
//     super.initState();
//     _addRow();
//   }
//
//   @override
//   void dispose() {
//     for (final r in _rows) r.dispose();
//     _scrollController.dispose();
//     super.dispose();
//   }
//
//   void _addRow() {
//     setState(() {
//       _rows.add(_EntryRow(purpose: kDealAmountPurposes.first));
//     });
//     // Scroll to bottom after adding
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (_scrollController.hasClients) {
//         _scrollController.animateTo(
//           _scrollController.position.maxScrollExtent,
//           duration: const Duration(milliseconds: 300),
//           curve: Curves.easeOut,
//         );
//       }
//     });
//   }
//
//   void _removeRow(int index) {
//     if (_rows.length == 1) return;
//     setState(() {
//       _rows[index].dispose();
//       _rows.removeAt(index);
//     });
//   }
//
//   Future<void> _submit() async {
//     if (!_formKey.currentState!.validate()) return;
//
//     final entries = _rows
//         .map((r) => DealAmountEntry(
//       purpose: r.purpose,
//       amount: int.tryParse(r.amountController.text.trim()) ?? 0,
//     ))
//         .toList();
//
//
//     final success = await ref
//         .read(dealAmountProvider(widget.exhibitionId).notifier)
//         .addDealAmounts(
//       exhibitionId: widget.exhibitionId,
//       personId: widget.personId,
//       isSupervisor: widget.isSupervisor,
//       entries: entries,
//       remarks: 'Deal Amount',
//     );
//     // final success = await ref
//     //     .read(dealAmountProvider(widget.exhibitionId).notifier)
//     //     .addDealAmounts(
//     //   exhibitionId: widget.exhibitionId,
//     //   labourId: widget.labourId,
//     //   entries: entries,
//     //   remarks: 'Labour payment',
//     // );
//
//     if (!mounted) return;
//
//     if (success) {
//       final updatedList =
//           ref.read(dealAmountProvider(widget.exhibitionId)).dealAmounts;
//       widget.onSuccess?.call(updatedList);
//       Navigator.pop(context);
//       _showSuccessSnack(entries.length);
//     }
//   }
//
//   void _showSuccessSnack(int count) {
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         behavior: SnackBarBehavior.floating,
//         backgroundColor: const Color(0xFF059669),
//         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
//         margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
//         content: Row(
//           children: [
//             const Icon(Icons.check_circle_rounded, color: Colors.white, size: 20),
//             const SizedBox(width: 10),
//             Text(
//               '$count deal amount${count > 1 ? 's' : ''} added successfully',
//               style: const TextStyle(
//                   color: Colors.white, fontWeight: FontWeight.w600),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   int get _totalAmount => _rows.fold(
//       0, (sum, r) => sum + (int.tryParse(r.amountController.text) ?? 0));
//
//   @override
//   Widget build(BuildContext context) {
//     final state = ref.watch(dealAmountProvider(widget.exhibitionId));
//     final bottomPad = MediaQuery.of(context).viewInsets.bottom;
//     final screenHeight = MediaQuery.of(context).size.height;
//
//     return Container(
//       // ✅ Max height so it never overflows screen
//       constraints: BoxConstraints(maxHeight: screenHeight * 0.88),
//       decoration: const BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
//       ),
//       // ✅ Use Column with Expanded so submit button stays pinned at bottom
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // ── Handle ────────────────────────────────────────────
//           Center(
//             child: Container(
//               margin: const EdgeInsets.symmetric(vertical: 12),
//               width: 40,
//               height: 4,
//               decoration: BoxDecoration(
//                 color: Colors.grey[300],
//                 borderRadius: BorderRadius.circular(2),
//               ),
//             ),
//           ),
//
//           // ── Header ────────────────────────────────────────────
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 20),
//             child: Row(
//               children: [
//                 Container(
//                   padding: const EdgeInsets.all(10),
//                   decoration: BoxDecoration(
//                     color: AppColors.primary.withOpacity(0.1),
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: const Icon(Icons.currency_rupee_rounded,
//                       color: AppColors.primary, size: 22),
//                 ),
//                 const SizedBox(width: 12),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       const Text("Expense Amount",
//                           style: TextStyle(
//                               fontSize: 18,
//                               fontWeight: FontWeight.w800,
//                               color: AppColors.textPrimary)),
//                       Text(widget.exhibitionName,
//                           style: const TextStyle(
//                               fontSize: 12,
//                               color: AppColors.textSecondary),
//                           overflow: TextOverflow.ellipsis),
//                     ],
//                   ),
//                 ),
//                 IconButton(
//                   onPressed: () => Navigator.pop(context),
//                   icon: const Icon(Icons.close_rounded),
//                   color: AppColors.textSecondary,
//                 ),
//               ],
//             ),
//           ),
//
//           const SizedBox(height: 8),
//
//           // ── Scrollable content area ────────────────────────────
//           // ✅ Expanded + SingleChildScrollView = full scroll, no overflow
//           Expanded(
//             child: Form(
//               key: _formKey,
//               child: SingleChildScrollView(
//                 controller: _scrollController,
//                 padding: EdgeInsets.fromLTRB(20, 8, 20, bottomPad + 8),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Error Banner
//                     if (state.isError) ...[
//                       _ErrorBanner(
//                         message: state.errorMessage ?? 'Something went wrong',
//                         isNetwork:
//                         state.errorType == DealAmountErrorType.network,
//                         isTimeout:
//                         state.errorType == DealAmountErrorType.timeout,
//                         onRetry: _submit,
//                       ),
//                       const SizedBox(height: 12),
//                     ],
//
//                     // ✅ Entry rows — each fully tappable, no clipping
//                     ...List.generate(_rows.length, (index) {
//                       return Padding(
//                         padding: const EdgeInsets.only(bottom: 6),
//                         child: _DealEntryRow(
//                           key: ValueKey(index),
//                           row: _rows[index],
//                           index: index,
//                           total: _rows.length,
//                           onRemove: () => _removeRow(index),
//                           onPurposeChanged: (v) =>
//                               setState(() => _rows[index].purpose = v),
//                           // ✅ Rebuild total on amount change
//                           onAmountChanged: () => setState(() {}),
//                         ),
//                       );
//                     }),
//
//                     // Add Another Entry button
//                     GestureDetector(
//                       onTap: _addRow,
//                       child: Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.symmetric(vertical: 13),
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
//                             Text('Add Another Entry',
//                                 style: TextStyle(
//                                     color: AppColors.primary,
//                                     fontWeight: FontWeight.w600,
//                                     fontSize: 13)),
//                           ],
//                         ),
//                       ),
//                     ),
//
//                     // Summary chip
//                     if (_rows.length > 1) ...[
//                       const SizedBox(height: 12),
//                       Container(
//                         width: double.infinity,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 14, vertical: 10),
//                         decoration: BoxDecoration(
//                           color: AppColors.primary.withOpacity(0.08),
//                           borderRadius: BorderRadius.circular(10),
//                         ),
//                         child: Row(
//                           children: [
//                             Icon(Icons.receipt_long_rounded,
//                                 color: AppColors.primary, size: 16),
//                             const SizedBox(width: 8),
//                             Text(
//                               '${_rows.length} entries  •  ₹$_totalAmount total',
//                               style: TextStyle(
//                                   color: AppColors.primary,
//                                   fontWeight: FontWeight.w600,
//                                   fontSize: 13),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//
//                  //   const SizedBox(height: 8),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//
//           // ── Submit button — pinned at bottom, never overlaps ──
//           Container(
//             padding: EdgeInsets.fromLTRB(20, 12, 20, 20 + bottomPad),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               border: Border(
//                   top: BorderSide(color: Colors.grey.shade100, width: 1)),
//             ),
//             child: SizedBox(
//               width: double.infinity,
//               height: 52,
//               child: ElevatedButton(
//                 onPressed: state.isLoading ? null : _submit,
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: AppColors.primary,
//                   foregroundColor: Colors.white,
//                   disabledBackgroundColor:
//                   AppColors.primary.withOpacity(0.6),
//                   shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16)),
//                   elevation: 0,
//                 ),
//                 child: state.isLoading
//                     ? const SizedBox(
//                   width: 22,
//                   height: 22,
//                   child: CircularProgressIndicator(
//                       strokeWidth: 2.5, color: Colors.white),
//                 )
//                     : Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     const Icon(Icons.cloud_upload_rounded, size: 20),
//                     const SizedBox(width: 8),
//                     Text(
//                       'Submit ${_rows.length} Entry${_rows.length > 1 ? 's' : ''}',
//                       style: const TextStyle(
//                           fontSize: 15, fontWeight: FontWeight.w700),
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
// // ── Single entry row ──────────────────────────────────────────────────────
//
// class _DealEntryRow extends StatelessWidget {
//   final _EntryRow row;
//   final int index;
//   final int total;
//   final VoidCallback onRemove;
//   final void Function(String) onPurposeChanged;
//   final VoidCallback onAmountChanged;
//
//   const _DealEntryRow({
//     super.key,
//     required this.row,
//     required this.index,
//     required this.total,
//     required this.onRemove,
//     required this.onPurposeChanged,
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
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           // Row header
//           Row(
//             children: [
//               Container(
//                 padding:
//                 const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//                 decoration: BoxDecoration(
//                   color: AppColors.primary.withOpacity(0.1),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Text('Entry ${index + 1}',
//                     style: TextStyle(
//                         fontSize: 11,
//                         fontWeight: FontWeight.w700,
//                         color: AppColors.primary)),
//               ),
//               const Spacer(),
//               if (total > 1)
//                 GestureDetector(
//                   onTap: onRemove,
//                   child: Container(
//                     padding: const EdgeInsets.all(4),
//                     decoration: BoxDecoration(
//                       color: AppColors.error.withOpacity(0.08),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Icon(Icons.delete_outline_rounded,
//                         color: AppColors.error, size: 18),
//                   ),
//                 ),
//             ],
//           ),
//
//           const SizedBox(height: 12),
//
//           // Purpose dropdown
//           const Text('Purpose',
//               style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.textSecondary)),
//           const SizedBox(height: 6),
//           DropdownButtonFormField<String>(
//             value: row.purpose,
//             isExpanded: true,
//             decoration: InputDecoration(
//               filled: true,
//               fillColor: Colors.white,
//               contentPadding:
//               const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
//               border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide(color: AppColors.border)),
//               enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide(color: AppColors.border)),
//               focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide:
//                   const BorderSide(color: AppColors.primary, width: 2)),
//             ),
//             items: kDealAmountPurposes.map((p) {
//               return DropdownMenuItem(
//                 value: p,
//                 child: Row(
//                   children: [
//                     Text(kPurposeIcons[p] ?? '💼',
//                         style: const TextStyle(fontSize: 16)),
//                     const SizedBox(width: 8),
//                     Text(kPurposeLabels[p] ?? p,
//                         style: const TextStyle(
//                             fontSize: 13, fontWeight: FontWeight.w500)),
//                   ],
//                 ),
//               );
//             }).toList(),
//             onChanged: (v) => onPurposeChanged(v ?? row.purpose),
//           ),
//
//           const SizedBox(height: 12),
//
//           // Amount field
//           const Text('Amount (₹)',
//               style: TextStyle(
//                   fontSize: 12,
//                   fontWeight: FontWeight.w600,
//                   color: AppColors.textSecondary)),
//           const SizedBox(height: 6),
//           TextFormField(
//             controller: row.amountController,
//             keyboardType: TextInputType.number,
//             inputFormatters: [FilteringTextInputFormatter.digitsOnly],
//             // ✅ Notify parent to rebuild total
//             onChanged: (_) => onAmountChanged(),
//             style: const TextStyle(
//                 fontSize: 15,
//                 fontWeight: FontWeight.w700,
//                 color: AppColors.textPrimary),
//             decoration: InputDecoration(
//               hintText: 'Enter amount',
//               hintStyle: TextStyle(
//                   color: AppColors.textSecondary.withOpacity(0.5),
//                   fontWeight: FontWeight.w400),
//               prefixIcon: const Padding(
//                 padding: EdgeInsets.only(left: 14, right: 8),
//                 child: Icon(Icons.currency_rupee_rounded,
//                     color: AppColors.primary, size: 18),
//               ),
//               prefixIconConstraints: const BoxConstraints(minWidth: 0),
//               filled: true,
//               fillColor: Colors.white,
//               border: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide(color: AppColors.border)),
//               enabledBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide: BorderSide(color: AppColors.border)),
//               focusedBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide:
//                   const BorderSide(color: AppColors.primary, width: 2)),
//               errorBorder: OutlineInputBorder(
//                   borderRadius: BorderRadius.circular(12),
//                   borderSide:
//                   const BorderSide(color: AppColors.error, width: 1.5)),
//               contentPadding:
//               const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
//             ),
//             validator: (v) {
//               if (v == null || v.trim().isEmpty) return 'Required';
//               final n = int.tryParse(v.trim());
//               if (n == null || n <= 0) return 'Must be > 0';
//               return null;
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// // ── Error Banner ──────────────────────────────────────────────────────────
//
// class _ErrorBanner extends StatelessWidget {
//   final String message;
//   final bool isNetwork;
//   final bool isTimeout;
//   final VoidCallback onRetry;
//
//   const _ErrorBanner({
//     required this.message,
//     required this.isNetwork,
//     required this.isTimeout,
//     required this.onRetry,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     final icon = isNetwork
//         ? Icons.wifi_off_rounded
//         : isTimeout
//         ? Icons.timer_off_rounded
//         : Icons.error_outline_rounded;
//
//     return Container(
//       padding: const EdgeInsets.all(12),
//       decoration: BoxDecoration(
//         color: AppColors.error.withOpacity(0.08),
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: AppColors.error.withOpacity(0.3)),
//       ),
//       child: Row(
//         children: [
//           Icon(icon, color: AppColors.error, size: 20),
//           const SizedBox(width: 10),
//           Expanded(
//             child: Text(message,
//                 style: const TextStyle(
//                     fontSize: 13,
//                     color: AppColors.error,
//                     fontWeight: FontWeight.w500)),
//           ),
//           TextButton(
//             onPressed: onRetry,
//             style: TextButton.styleFrom(
//               foregroundColor: AppColors.error,
//               padding: const EdgeInsets.symmetric(horizontal: 8),
//               minimumSize: Size.zero,
//               tapTargetSize: MaterialTapTargetSize.shrinkWrap,
//             ),
//             child: const Text("Retry",
//                 style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
//           ),
//         ],
//       ),
//     );
//   }
// }






// ─── lib/features/DealAmount/add_deal_amount_sheet.dart ───

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/DealAmount/deal_amount_model.dart';
import 'package:sem_group_new/features/DealAmount/deal_amount_provider.dart';
import 'package:sem_group_new/shared/widgets/app_dropdown.dart';
import 'package:sem_group_new/theme/app_colors.dart';

import 'deal_amount_repository.dart';



class _DealEntryRow extends StatelessWidget {
  final _EntryRow row;
  final int index;
  final int total;
  final VoidCallback onRemove;
  final void Function(String) onPurposeChanged;
  final VoidCallback onAmountChanged;

  const _DealEntryRow({
    super.key,
    required this.row,
    required this.index,
    required this.total,
    required this.onRemove,
    required this.onPurposeChanged,
    required this.onAmountChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Row header
          Row(
            children: [
              Container(
                padding:
                const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text('Entry ${index + 1}',
                    style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary)),
              ),
              const Spacer(),
              if (total > 1)
                GestureDetector(
                  onTap: onRemove,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: AppColors.error.withOpacity(0.08),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.delete_outline_rounded,
                        color: AppColors.error, size: 18),
                  ),
                ),
            ],
          ),

          const SizedBox(height: 12),

          // Purpose dropdown
          const Text('Purpose',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary)),
          const SizedBox(height: 6),
          AppDropdown<String>(
            value: row.purpose,
            label: 'Purpose',
            searchHint: 'Search purpose...',
            items: kDealAmountPurposes,
            itemLabel: (p) => kPurposeLabels[p] ?? p,
            itemBuilder: (p) => Row(
              children: [
                Text(kPurposeIcons[p] ?? '💼',
                    style: const TextStyle(fontSize: 16)),
                const SizedBox(width: 8),
                Text(kPurposeLabels[p] ?? p,
                    style: const TextStyle(
                        fontSize: 13, fontWeight: FontWeight.w500)),
              ],
            ),
            onChanged: (v) => onPurposeChanged(v ?? row.purpose),
          ),

          const SizedBox(height: 12),

          // Amount field
          const Text('Amount (₹)',
              style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textSecondary)),
          const SizedBox(height: 6),
          TextFormField(
            controller: row.amountController,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            // ✅ Notify parent to rebuild total
            onChanged: (_) => onAmountChanged(),
            style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary),
            decoration: InputDecoration(
              hintText: 'Enter amount',
              hintStyle: TextStyle(
                  color: AppColors.textSecondary.withOpacity(0.5),
                  fontWeight: FontWeight.w400),
              prefixIcon: const Padding(
                padding: EdgeInsets.only(left: 14, right: 8),
                child: Icon(Icons.currency_rupee_rounded,
                    color: AppColors.primary, size: 18),
              ),
              prefixIconConstraints: const BoxConstraints(minWidth: 0),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.border)),
              enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide(color: AppColors.border)),
              focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                  const BorderSide(color: AppColors.primary, width: 2)),
              errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                  const BorderSide(color: AppColors.error, width: 1.5)),
              contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
            ),
            validator: (v) {
              if (v == null || v.trim().isEmpty) return 'Required';
              final n = int.tryParse(v.trim());
              if (n == null || n <= 0) return 'Must be > 0';
              return null;
            },
          ),
        ],
      ),
    );
  }
}

// ── Error Banner ──────────────────────────────────────────────────────────

class _ErrorBanner extends StatelessWidget {
  final String message;
  final bool isNetwork;
  final bool isTimeout;
  final VoidCallback onRetry;

  const _ErrorBanner({
    required this.message,
    required this.isNetwork,
    required this.isTimeout,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    final icon = isNetwork
        ? Icons.wifi_off_rounded
        : isTimeout
        ? Icons.timer_off_rounded
        : Icons.error_outline_rounded;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.error.withOpacity(0.08),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.error.withOpacity(0.3)),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.error, size: 20),
          const SizedBox(width: 10),
          Expanded(
            child: Text(message,
                style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.error,
                    fontWeight: FontWeight.w500)),
          ),
          TextButton(
            onPressed: onRetry,
            style: TextButton.styleFrom(
              foregroundColor: AppColors.error,
              padding: const EdgeInsets.symmetric(horizontal: 8),
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: const Text("Retry",
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 12)),
          ),
        ],
      ),
    );
  }
}

class _EntryRow {
  String purpose;
  final TextEditingController amountController;

  _EntryRow({required this.purpose})
      : amountController = TextEditingController();

  void dispose() => amountController.dispose();
}

class AddDealAmountSheet extends ConsumerStatefulWidget {
  final String exhibitionId;
  final String exhibitionName;
 // final String labourId;
  final String personId;
  final bool isSupervisor;
  final DealAmount? editingDeal;
  final void Function(List<DealAmount> updatedList)? onSuccess;

  const AddDealAmountSheet({
    super.key,
    required this.exhibitionId,
    required this.exhibitionName,
    required this.personId,
    required this.isSupervisor,
    this.editingDeal,
    this.onSuccess,
  });

  // const AddDealAmountSheet({
  //   super.key,
  //   required this.exhibitionId,
  //   required this.exhibitionName,
  //   required this.labourId,
  //   this.onSuccess,
  // });

  // static Future<void> show(
  //     BuildContext context, {
  //       required String exhibitionId,
  //       required String exhibitionName,
  //       required String labourId,
  //       void Function(List<DealAmount>)? onSuccess,
  //     })


  static Future<void> show(
      BuildContext context, {
        required String exhibitionId,
        required String exhibitionName,
        required String personId,
        required bool isSupervisor,
        DealAmount? editingDeal,
        void Function(List<DealAmount>)? onSuccess,
      })
  {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      // builder: (_) => AddDealAmountSheet(
      //   exhibitionId: exhibitionId,
      //   exhibitionName: exhibitionName,
      //   labourId: labourId,
      //   onSuccess: onSuccess,
      // ),


        builder: (_) => AddDealAmountSheet(
          exhibitionId: exhibitionId,
          exhibitionName: exhibitionName,
          personId: personId,
          isSupervisor: isSupervisor,
          editingDeal: editingDeal,
          onSuccess: onSuccess,
        )
    );
  }

  @override
  ConsumerState<AddDealAmountSheet> createState() => _AddDealAmountSheetState();
}



class _AddDealAmountSheetState extends ConsumerState<AddDealAmountSheet> {
  final _formKey = GlobalKey<FormState>();
  final List<_EntryRow> _rows = [];
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    if (widget.editingDeal == null) {
      _addRow();
    } else {
      for (final purpose in widget.editingDeal!.purposes) {
        final row = _EntryRow(
          purpose: purpose.purpose,
        );

        row.amountController.text = purpose.amount.toString();

        _rows.add(row);
      }
    }
  }

  @override
  void dispose() {
    for (final r in _rows)
      r.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _addRow() {
    setState(() {
      _rows.add(_EntryRow(purpose: kDealAmountPurposes.first));
    });
    // Scroll to bottom after adding
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _removeRow(int index) {
    if (_rows.length == 1) return;
    setState(() {
      _rows[index].dispose();
      _rows.removeAt(index);
    });
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final entries = _rows
        .map((r) =>
        DealAmountEntry(
          purpose: r.purpose,
          amount: int.tryParse(r.amountController.text.trim()) ?? 0,
        ))
        .toList();

    bool success;

    if (widget.editingDeal == null) {
      success = await ref
          .read(dealAmountProvider(widget.exhibitionId).notifier)
          .addDealAmounts(
        exhibitionId: widget.exhibitionId,
        personId: widget.personId,
        isSupervisor: widget.isSupervisor,
        entries: entries,
        remarks: 'Deal Amount',
      );
    } else {
      success = await ref
          .read(dealAmountProvider(widget.exhibitionId).notifier)
          .updateDealAmount(
        dealId: widget.editingDeal!.id,
        exhibitionId: widget.exhibitionId,
        personId: widget.personId,
        isSupervisor: widget.isSupervisor,
        entries: entries,
        remarks: 'Deal Amount',
      );
    }

  //  final success = await ref
  //       .read(dealAmountProvider(widget.exhibitionId).notifier)
  //       .addDealAmounts(
  //     exhibitionId: widget.exhibitionId,
  //     personId: widget.personId,
  //     isSupervisor: widget.isSupervisor,
  //     entries: entries,
  //     remarks: 'Deal Amount',
  //   );
    // final success = await ref
    //     .read(dealAmountProvider(widget.exhibitionId).notifier)
    //     .addDealAmounts(
    //   exhibitionId: widget.exhibitionId,
    //   labourId: widget.labourId,
    //   entries: entries,
    //   remarks: 'Labour payment',
    // );

    if (!mounted) return;

    if (success) {
      final updatedList =
          ref.read(dealAmountProvider(widget.exhibitionId)).dealAmounts;
      widget.onSuccess?.call(updatedList);
      Navigator.pop(context);
      _showSuccessSnack(entries.length);
    }
  }

  void _showSuccessSnack(int count) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        backgroundColor: const Color(0xFF059669),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        content: Row(
          children: [
            const Icon(
                Icons.check_circle_rounded, color: Colors.white, size: 20),
            const SizedBox(width: 10),
            Text(
              '$count deal amount${count > 1 ? 's' : ''} added successfully',
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }

  int get _totalAmount =>
      _rows.fold(
          0, (sum, r) => sum + (int.tryParse(r.amountController.text) ?? 0));

  @override
  Widget build(BuildContext context) {
    final state =
    ref.watch(dealAmountProvider(widget.exhibitionId));

    final keyboardHeight =
        MediaQuery
            .of(context)
            .viewInsets
            .bottom;

    final screenHeight =
        MediaQuery
            .of(context)
            .size
            .height;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      constraints: BoxConstraints(
        maxHeight: keyboardHeight > 0
            ? screenHeight * 0.92
            : screenHeight * 0.80,
      ),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(28),
        ),
      ),
      child: Column(
        children: [
          // Handle
          Center(
            child: Container(
              margin: const EdgeInsets.symmetric(
                vertical: 12,
              ),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius:
                BorderRadius.circular(20),
              ),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20,
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: AppColors.primary
                        .withOpacity(.1),
                    borderRadius:
                    BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.currency_rupee_rounded,
                    color: AppColors.primary,
                    size: 22,
                  ),
                ),

                const SizedBox(width: 12),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Expense Amount",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.w800,
                          color:
                          AppColors.textPrimary,
                        ),
                      ),
                      Text(
                        widget.exhibitionName,
                        maxLines: 1,
                        overflow:
                        TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 12,
                          color: AppColors
                              .textSecondary,
                        ),
                      ),
                    ],
                  ),
                ),

                IconButton(
                  onPressed: () =>
                      Navigator.pop(context),
                  icon: const Icon(
                    Icons.close_rounded,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 6),

          Flexible(
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                controller: _scrollController,
                keyboardDismissBehavior:
                ScrollViewKeyboardDismissBehavior
                    .onDrag,
                padding:
                const EdgeInsets.fromLTRB(
                  20,
                  14,
                  20,
                  12,
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    if (state.isError) ...[
                      _ErrorBanner(
                        message:
                        state.errorMessage ??
                            'Something went wrong',
                        isNetwork:
                        state.errorType ==
                            DealAmountErrorType.network,
                        isTimeout:
                        state.errorType ==
                            DealAmountErrorType.timeout,
                        onRetry: _submit,
                      ),
                      const SizedBox(height: 10),
                    ],

                    ...List.generate(_rows.length, (index) {
                      return Padding(
                        padding: const EdgeInsets.only(
                          bottom: 10,
                        ),
                        child: _DealEntryRow(
                          key: ValueKey(
                            '${index}_${_rows.length}',
                          ),
                          row: _rows[index],
                          index: index,
                          total: _rows.length,
                          onRemove: () =>
                              _removeRow(index),
                          onPurposeChanged: (v) {
                            setState(() {
                              _rows[index].purpose = v;
                            });
                          },
                          onAmountChanged: () {
                            setState(() {});
                          },
                        ),
                      );
                    }),

                    const SizedBox(height: 6),

                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton.icon(
                        onPressed: _addRow,
                        icon: const Icon(
                          Icons.add_rounded,
                          size: 18,
                        ),
                        label: const Text(
                          "Add Another Entry",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          foregroundColor:
                          AppColors.primary,
                          side: BorderSide(
                            color: AppColors.primary
                                .withOpacity(.35),
                          ),
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Container(
                      width: double.infinity,
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary
                            .withOpacity(.08),
                        borderRadius:
                        BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.receipt_long_rounded,
                            color: AppColors.primary,
                            size: 18,
                          ),

                          const SizedBox(width: 8),

                          Expanded(
                            child: Text(
                              "${_rows.length} Entries",
                              style: TextStyle(
                                color:
                                AppColors.primary,
                                fontWeight:
                                FontWeight.w600,
                              ),
                            ),
                          ),

                          Text(
                            "₹$_totalAmount",
                            style: TextStyle(
                              color:
                              AppColors.primary,
                              fontWeight:
                              FontWeight.w700,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),
          ),

          Container(
            padding: EdgeInsets.fromLTRB(
              20,
              12,
              20,
              MediaQuery.of(context).padding.bottom + 12,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border(
                top: BorderSide(
                  color: Colors.grey.shade200,
                ),
              ),
            ),
            child: SizedBox(
              width: double.infinity,
              height: 56,
              child: ElevatedButton(
                onPressed:
                state.isLoading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                  AppColors.primary,
                  foregroundColor:
                  Colors.white,
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(
                      16,
                    ),
                  ),
                ),
                child: state.isLoading
                    ? const SizedBox(
                  width: 22,
                  height: 22,
                  child:
                  CircularProgressIndicator(
                    color: Colors.white,
                    strokeWidth: 2,
                  ),
                )
                    : Text(
                  "Submit ${_rows.length} Entry${_rows.length > 1 ? 's' : ''}",
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight:
                    FontWeight.w700,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}


