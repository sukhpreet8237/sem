// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/model/labour_exhibition_model.dart';
// import 'package:sem_group_new/features/auth/model/labour_model.dart';
// import 'package:sem_group_new/features/auth/model/labour_stall_model.dart';
// import 'package:sem_group_new/features/auth/viewmodel/labour_viewmodel.dart';
//
// class LabourStallListScreen extends ConsumerStatefulWidget {
//   final Labour labour;
//   final LabourExhibitionModel labourExhibition;
//
//   const LabourStallListScreen({
//     super.key,
//     required this.labour,
//     required this.labourExhibition,
//   });
//
//   @override
//   ConsumerState<LabourStallListScreen> createState() => _LabourStallListScreenState();
// }
//
// class _LabourStallListScreenState extends ConsumerState<LabourStallListScreen> {
//
//   @override
//   void initState() {
//     super.initState();
//
//     Future.microtask(() {
//       _loadStalls();
//     });
//   }
//
//   Future<void> _loadStalls() async {
//     await ref.read(labourStallProvider.notifier).load(
//       widget.labour.id,
//
//       // IMPORTANT:
//       // actual exhibition id
//       widget.labourExhibition.exhibition.id,
//     );
//   }
//
//
//   Future<void> _openAddStall() async {
//     final result = await showModalBottomSheet<bool>(
//       context: context,
//       isScrollControlled: true,
//       useSafeArea: true,
//       backgroundColor: Colors.transparent,
//       builder: (_) => _AddStallSheet(
//         labourId: widget.labour.id,
//         exhibitionId: widget.labourExhibition.exhibition.id,
//       ),
//     );
//
//     if (result == true && mounted) {
//       await _loadStalls();
//     }
//   }
//
//
//   Future<void> _openEditStall(LabourStall stall,) async {
//
//     final result = await showModalBottomSheet<bool>(
//       context: context,
//       isScrollControlled: true,
//       useSafeArea: true,
//       backgroundColor: Colors.transparent,
//
//       builder: (_) => _AddStallSheet(
//         labourId: widget.labour.id,
//         exhibitionId: widget.labourExhibition.exhibition.id,
//
//         // This tells our sheet:
//         // "we are editing this stall"
//         stall: stall,
//       ),
//     );
//
//     if (result == true && mounted) {
//       await _loadStalls();
//     }
//   }
//
//   Future<void> _deleteStall(LabourStall stall) async {
//     final confirmed = await showDialog<bool>(
//       context: context,
//       builder: (dialogContext) {
//         return AlertDialog(
//           shape: RoundedRectangleBorder(
//             borderRadius: BorderRadius.circular(18),
//           ),
//
//           title: const Row(
//             children: [
//               Icon(
//                 Icons.warning_amber_rounded,
//                 color: Colors.red,
//               ),
//               SizedBox(width: 10),
//               Text("Delete Stall"),
//             ],
//           ),
//
//           content: Text(
//             'Are you sure you want to delete '
//                 '"${stall.stallName.isEmpty ? stall.stallNo : stall.stallName}"?\n\n'
//                 'This action cannot be undone.',
//           ),
//
//           actions: [
//             TextButton(
//               onPressed: () {Navigator.pop(dialogContext, false,);},
//               child: const Text("Cancel"),
//             ),
//
//             ElevatedButton.icon(
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: Colors.red,
//                 foregroundColor: Colors.white,
//               ),
//               onPressed: () {
//                 Navigator.pop(dialogContext, true,);
//               },
//               icon: const Icon(Icons.delete_outline_rounded,),
//               label: const Text("Delete"),
//             ),
//           ],
//         );
//       },
//     );
//
//     if (confirmed != true) return;
//
//     try {
//       debugPrint("========== DELETE STALL ==========");
//       debugPrint("LABOUR ID => ${widget.labour.id}");
//       debugPrint(
//         "EXHIBITION ID => "
//             "${widget.labourExhibition.exhibition.id}",
//       );
//       debugPrint("STALL ID => ${stall.id}");
//       debugPrint("==================================");
//
//       await ref.read(labourStallProvider.notifier).deleteStall(
//         labourId: widget.labour.id,
//         exhibitionId: widget.labourExhibition.exhibition.id,
//         stallId: stall.id,
//       );
//
//       if (!mounted) return;
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(content: Text("Stall deleted successfully",),),
//       );
//     } catch (e) {
//       if (!mounted) return;
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(content: Text(e.toString().replaceFirst("Exception: ", "",),),
//           backgroundColor: Colors.red,
//         ),
//       );
//     }
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     final stallState = ref.watch(labourStallProvider);
//
//     final exhibition = widget.labourExhibition.exhibition;
//
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Labour Stalls"),
//       ),
//
//       floatingActionButton: FloatingActionButton.extended(
//         onPressed: _openAddStall,
//         icon: const Icon(Icons.add_rounded),
//         label: const Text("Add Stall"),
//       ),
//
//       body: Column(
//         children: [
//
//           Container(
//             width: double.infinity,
//             margin: const EdgeInsets.fromLTRB(
//               16,
//               0,
//               16,
//               16,
//             ),
//             padding: const EdgeInsets.all(16),
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(16),
//               border: Border.all(
//                 color: Colors.grey.shade200,
//               ),
//               boxShadow: [
//                 BoxShadow(
//                   color: Colors.black.withOpacity(0.04),
//                   blurRadius: 10,
//                   offset: const Offset(0, 4),
//                 ),
//               ],
//             ),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 const Row(
//                   children: [
//                     Icon(
//                       Icons.account_balance_wallet_outlined,
//                       size: 20,
//                     ),
//                     SizedBox(width: 8),
//                     Text(
//                       "Exhibition Stall Summary",
//                       style: TextStyle(
//                         fontSize: 16,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                   ],
//                 ),
//
//                 const SizedBox(height: 16),
//
//                 _SummaryAmountRow(
//                   label: "Total Agreement",
//                   amount:
//                   widget.labourExhibition.totalAgreementAmount,
//                 ),
//
//                 const SizedBox(height: 10),
//
//                 _SummaryAmountRow(
//                   label: "Total Paid",
//                   amount:
//                   widget.labourExhibition.totalPaid,
//                 ),
//
//                 const Divider(height: 24),
//
//                 _SummaryAmountRow(
//                   label: "Total Remaining",
//                   amount:
//                   widget.labourExhibition.totalRemaining,
//                   bold: true,
//                 ),
//               ],
//             ),
//           ),
//
//           // ─────────────────────────────────────────
//           // Labour + Exhibition header
//           // ─────────────────────────────────────────
//
//           // Container(
//           //   width: double.infinity,
//           //   margin: const EdgeInsets.all(16),
//           //   padding: const EdgeInsets.all(16),
//           //   decoration: BoxDecoration(
//           //     color: Theme.of(context)
//           //         .colorScheme
//           //         .primary
//           //         .withOpacity(0.08),
//           //     borderRadius: BorderRadius.circular(16),
//           //   ),
//           //   child: Column(
//           //     crossAxisAlignment: CrossAxisAlignment.start,
//           //     children: [
//           //
//           //       Text(
//           //         widget.labour.name,
//           //         style: const TextStyle(
//           //           fontSize: 18,
//           //           fontWeight: FontWeight.bold,
//           //         ),
//           //       ),
//           //
//           //       const SizedBox(height: 6),
//           //
//           //       Text(
//           //         exhibition.name,
//           //         style: const TextStyle(
//           //           fontSize: 15,
//           //           fontWeight: FontWeight.w600,
//           //         ),
//           //       ),
//           //
//           //       if (exhibition.venue.isNotEmpty) ...[
//           //         const SizedBox(height: 4),
//           //         Text(exhibition.venue),
//           //       ],
//           //     ],
//           //   ),
//           // ),
//
//           // ─────────────────────────────────────────
//           // Stall list
//           // ─────────────────────────────────────────
//
//           Expanded(
//             child: stallState.when(
//
//               // LOADING
//               loading: () {
//                 return const Center(
//                   child: CircularProgressIndicator(),
//                 );
//               },
//
//               // ERROR
//               error: (error, stackTrace) {
//                 return Center(
//                   child: Padding(
//                     padding: const EdgeInsets.all(24),
//                     child: Column(
//                       mainAxisAlignment:
//                       MainAxisAlignment.center,
//                       children: [
//
//                         const Icon(
//                           Icons.error_outline,
//                           size: 45,
//                           color: Colors.red,
//                         ),
//
//                         const SizedBox(height: 12),
//
//                         Text(
//                           error.toString(),
//                           textAlign: TextAlign.center,
//                         ),
//
//                         const SizedBox(height: 16),
//
//                         ElevatedButton.icon(
//                           onPressed: _loadStalls,
//                           icon: const Icon(Icons.refresh),
//                           label: const Text("Retry"),
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//
//               // DATA
//               data: (stalls) {
//
//                 // EMPTY
//                 if (stalls.isEmpty) {
//                   return RefreshIndicator(
//                     onRefresh: _loadStalls,
//                     child: ListView(
//                       physics:
//                       const AlwaysScrollableScrollPhysics(),
//                       children: const [
//
//                         SizedBox(height: 120),
//
//                         Icon(
//                           Icons.store_mall_directory_outlined,
//                           size: 60,
//                           color: Colors.grey,
//                         ),
//
//                         SizedBox(height: 16),
//
//                         Center(
//                           child: Text(
//                             "No stalls found",
//                             style: TextStyle(
//                               fontSize: 17,
//                               fontWeight: FontWeight.w600,
//                             ),
//                           ),
//                         ),
//
//                         SizedBox(height: 6),
//
//                         Center(
//                           child: Text(
//                             "No stalls are assigned to this labour\nfor this exhibition.",
//                             textAlign: TextAlign.center,
//                             style: TextStyle(
//                               color: Colors.grey,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   );
//                 }
//
//                 // LIST
//                 return RefreshIndicator(
//                   onRefresh: _loadStalls,
//
//                   child: ListView.builder(
//                     physics:
//                     const AlwaysScrollableScrollPhysics(),
//
//                     padding: const EdgeInsets.fromLTRB(
//                       16,
//                       0,
//                       16,
//                       30,
//                     ),
//
//                     itemCount: stalls.length,
//
//                     itemBuilder: (context, index) {final stall = stalls[index];
//
//                       return Card(margin: const EdgeInsets.only(bottom: 12),
//
//
//
//                         child: Padding(padding: const EdgeInsets.all(16),
//
//                           child: Column(
//                             crossAxisAlignment:
//                             CrossAxisAlignment.start,
//                             children: [
//
//                               Row(
//                                 children: [
//
//                                   // Number
//                                   CircleAvatar(
//                                     child: Text(
//                                       "${index + 1}",
//                                     ),
//                                   ),
//
//                                   const SizedBox(width: 12),
//
//                                   // Stall name + number
//                                   Expanded(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                       CrossAxisAlignment.start,
//                                       children: [
//
//                                         Text(
//                                           stall.stallName.isEmpty
//                                               ? "Stall ${index + 1}"
//                                               : stall.stallName,
//                                           style: const TextStyle(
//                                             fontSize: 16,
//                                             fontWeight: FontWeight.bold,
//                                           ),
//                                         ),
//
//                                         if (stall.stallNo.isNotEmpty)
//                                           Text(
//                                             "Stall No: ${stall.stallNo}",
//                                           ),
//                                       ],
//                                     ),
//                                   ),
//
//                                   Row(
//                                     mainAxisSize: MainAxisSize.min,
//                                     children: [
//                                       // EDIT
//                                       IconButton(
//                                         onPressed: () {
//                                           _openEditStall(stall);
//                                         },
//                                         icon: const Icon(
//                                           Icons.edit_outlined,
//                                           color: Colors.blue,
//                                         ),
//                                         tooltip: "Edit Stall",
//                                       ),
//
//
//                                       // DELETE
//                                       IconButton(
//                                         onPressed: () {
//                                           _deleteStall(stall);
//                                         },
//                                         icon: const Icon(
//                                           Icons.delete_outline_rounded,
//                                           color: Colors.red,
//                                         ),
//                                         tooltip: "Delete Stall",
//                                       ),
//                                     ],
//                                   ),
//                                 ],
//                               ),
//
//                               if (stall.stallSize.isNotEmpty) ...[
//                                 const SizedBox(height: 12),
//
//                                 Text(
//                                   "Size: ${stall.stallSize}",
//                                 ),
//                               ],
//
//                               const Divider(height: 25),
//
//                               _AmountRow(
//                                 label: "Agreement Amount",
//                                 amount:
//                                 stall.agreementAmount,
//                               ),
//
//                               const SizedBox(height: 8),
//
//                               _AmountRow(
//                                 label: "Paid",
//                                 amount: stall.paidAmount,
//                               ),
//
//                               const SizedBox(height: 8),
//
//                               _AmountRow(
//                                 label: "Remaining",
//                                 amount:
//                                 stall.remainingAmount,
//                               ),
//                             ],
//                           ),
//                         ),
//                       );
//                     },
//                   ),
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class _AmountRow extends StatelessWidget {
//   final String label;
//   final int amount;
//
//   const _AmountRow({
//     required this.label,
//     required this.amount,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//
//         Expanded(
//           child: Text(
//             label,
//             style: const TextStyle(
//               color: Colors.grey,
//             ),
//           ),
//         ),
//
//         Text(
//           "₹$amount",
//           style: const TextStyle(
//             fontWeight: FontWeight.bold,
//           ),
//         ),
//       ],
//     );
//   }
// }
//
// class _AddStallSheet extends ConsumerStatefulWidget {
//   final String labourId;
//   final String exhibitionId;
//
//   // null = Add
//   // not null = Edit
//   final LabourStall? stall;
//
//   const _AddStallSheet({
//     required this.labourId,
//     required this.exhibitionId,
//     this.stall,
//   });
//
//   @override
//   ConsumerState<_AddStallSheet> createState() =>
//       _AddStallSheetState();
// }
//
// class _AddStallSheetState
//     extends ConsumerState<_AddStallSheet> {
//
//   final _formKey = GlobalKey<FormState>();
//
//   final _stallNoCtrl = TextEditingController();
//   final _stallNameCtrl = TextEditingController();
//   final _stallSizeCtrl = TextEditingController();
//   final _agreementCtrl = TextEditingController();
//
//   bool _saving = false;
//
//   bool get _isEditing => widget.stall != null;
//
//   @override
//   void initState() {
//     super.initState();
//
//     final stall = widget.stall;
//
//     if (stall != null) {
//       _stallNoCtrl.text = stall.stallNo;
//       _stallNameCtrl.text = stall.stallName;
//       _stallSizeCtrl.text = stall.stallSize;
//       _agreementCtrl.text = stall.agreementAmount.toString();
//     }
//   }
//
//
//   @override
//   void dispose() {
//     _stallNoCtrl.dispose();
//     _stallNameCtrl.dispose();
//     _stallSizeCtrl.dispose();
//     _agreementCtrl.dispose();
//     super.dispose();
//   }
//
//   Future<void> _submit() async {
//     FocusScope.of(context).unfocus();
//
//     if (!_formKey.currentState!.validate()) {
//       return;
//     }
//
//     final amount =
//     int.tryParse(_agreementCtrl.text.trim());
//
//     if (amount == null || amount <= 0) {
//       ScaffoldMessenger.of(context).showSnackBar(
//         const SnackBar(
//           content: Text(
//             "Enter a valid agreement amount",
//           ),
//         ),
//       );
//       return;
//     }
//
//     setState(() => _saving = true);
//
//     try {
//       await ref
//           .read(labourStallProvider.notifier)
//           .addStall(
//         labourId: widget.labourId,
//         exhibitionId: widget.exhibitionId,
//         stallNo: _stallNoCtrl.text.trim(),
//         stallName: _stallNameCtrl.text.trim(),
//         stallSize: _stallSizeCtrl.text.trim(),
//         agreementAmount: amount,
//       );
//
//       if (!mounted) return;
//
//       Navigator.pop(context, true);
//     } catch (e) {
//       if (!mounted) return;
//
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(
//             e.toString().replaceFirst(
//               "Exception: ",
//               "",
//             ),
//           ),
//         ),
//       );
//     } finally {
//       if (mounted) {
//         setState(() => _saving = false);
//       }
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//
//
//
//         Container(
//           decoration: const BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.vertical(
//               top: Radius.circular(24),
//             ),
//           ),
//
//           padding: EdgeInsets.fromLTRB(
//             20,
//             12,
//             20,
//             MediaQuery.of(context).viewInsets.bottom + 24,
//           ),
//
//           child: SingleChildScrollView(
//             child: Form(
//               key: _formKey,
//
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 crossAxisAlignment:
//                 CrossAxisAlignment.start,
//                 children: [
//
//                   Center(
//                     child: Container(
//                       width: 45,
//                       height: 5,
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade300,
//                         borderRadius:
//                         BorderRadius.circular(10),
//                       ),
//                     ),
//                   ),
//
//                   const SizedBox(height: 20),
//
//                   const Text(
//                     "Add Stall",
//                     style: TextStyle(
//                       fontSize: 22,
//                       fontWeight: FontWeight.w800,
//                     ),
//                   ),
//
//                   const SizedBox(height: 6),
//
//                   const Text(
//                     "Enter the stall details and labour agreement amount.",
//                     style: TextStyle(
//                       color: Colors.grey,
//                     ),
//                   ),
//
//                   const SizedBox(height: 24),
//
//                   TextFormField(
//                     controller: _stallNoCtrl,
//                     textInputAction:
//                     TextInputAction.next,
//                     decoration: const InputDecoration(
//                       labelText: "Stall No.",
//                       hintText: "A-102",
//                       prefixIcon:
//                       Icon(Icons.numbers_rounded),
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (value) {
//                       if (value == null ||
//                           value.trim().isEmpty) {
//                         return "Stall number is required";
//                       }
//
//                       return null;
//                     },
//                   ),
//
//                   const SizedBox(height: 16),
//
//                   TextFormField(
//                     controller: _stallNameCtrl,
//                     textInputAction:
//                     TextInputAction.next,
//                     decoration: const InputDecoration(
//                       labelText: "Stall Name",
//                       hintText:
//                       "Registration Counter",
//                       prefixIcon:
//                       Icon(Icons.store_outlined),
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (value) {
//                       if (value == null ||
//                           value.trim().isEmpty) {
//                         return "Stall name is required";
//                       }
//
//                       if (value.trim().length < 2) {
//                         return "Enter a valid stall name";
//                       }
//
//                       return null;
//                     },
//                   ),
//
//                   const SizedBox(height: 16),
//
//                   TextFormField(
//                     controller: _stallSizeCtrl,
//                     textInputAction:
//                     TextInputAction.next,
//                     decoration: const InputDecoration(
//                       labelText: "Stall Size",
//                       hintText: "12x12",
//                       prefixIcon:
//                       Icon(Icons.square_foot),
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (value) {
//                       if (value == null ||
//                           value.trim().isEmpty) {
//                         return "Stall size is required";
//                       }
//
//                       return null;
//                     },
//                   ),
//
//                   const SizedBox(height: 16),
//
//                   TextFormField(
//                     controller: _agreementCtrl,
//                     keyboardType:
//                     TextInputType.number,
//                     decoration: const InputDecoration(
//                       labelText:
//                       "Agreement Amount",
//                       hintText: "15000",
//                       prefixIcon:
//                       Icon(Icons.currency_rupee),
//                       border: OutlineInputBorder(),
//                     ),
//                     validator: (value) {
//                       if (value == null ||
//                           value.trim().isEmpty) {
//                         return "Agreement amount is required";
//                       }
//
//                       final amount =
//                       int.tryParse(value.trim());
//
//                       if (amount == null ||
//                           amount <= 0) {
//                         return "Enter a valid amount";
//                       }
//
//                       return null;
//                     },
//                   ),
//
//                   const SizedBox(height: 24),
//
//                   SizedBox(
//                     width: double.infinity,
//                     height: 52,
//                     child: ElevatedButton.icon(
//                       onPressed:
//                       _saving ? null : _submit,
//
//                       icon: _saving
//                           ? const SizedBox(
//                         width: 20,
//                         height: 20,
//                         child:
//                         CircularProgressIndicator(
//                           strokeWidth: 2,
//                           color: Colors.white,
//                         ),
//                       )
//                           : const Icon(
//                         Icons.add_rounded,
//                       ),
//
//                       label: Text(
//                         _saving
//                             ? "Adding..."
//                             : "Add Stall",
//                       ),
//                     ),
//                   ),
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
//
// class _SummaryAmountRow extends StatelessWidget {
//   final String label;
//   final int amount;
//   final bool bold;
//
//   const _SummaryAmountRow({
//     required this.label,
//     required this.amount,
//     this.bold = false,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Row(
//       children: [
//         Expanded(
//           child: Text(
//             label,
//             style: TextStyle(
//               fontSize: 14,
//               fontWeight:
//               bold ? FontWeight.w700 : FontWeight.w500,
//               color: Colors.grey.shade700,
//             ),
//           ),
//         ),
//
//         Text(
//           "₹$amount",
//           style: TextStyle(
//             fontSize: bold ? 17 : 15,
//             fontWeight:
//             bold ? FontWeight.w800 : FontWeight.w700,
//           ),
//         ),
//       ],
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/model/labour_stall_model.dart';

class LabourStallListScreen extends StatefulWidget {
  final String title;
  final List<LabourStall> stalls;


  final Future<void> Function(LabourStall) onEdit;
  final Future<void> Function(LabourStall) onDelete;

  const LabourStallListScreen({
    super.key,
    required this.title,
    required this.stalls,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  State<LabourStallListScreen> createState() =>
      _LabourStallListScreenState();
}

class _LabourStallListScreenState
    extends State<LabourStallListScreen> {

  late List<LabourStall> _stalls;
  bool _hasChanged = false;

  @override
  void initState() {
    super.initState();

    _stalls = List<LabourStall>.from(
      widget.stalls,
    );
  }

  Future<void> _delete(
      LabourStall stall,
      ) async {

    final confirmed =
    await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text(
            "Delete Stall",
          ),
          content: const Text(
            "Are you sure you want to delete this stall?",
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  false,
                );
              },
              child: const Text(
                "Cancel",
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                  true,
                );
              },
              child: const Text(
                "Delete",
              ),
            ),
          ],
        );
      },
    );

    if (confirmed != true) {
      return;
    }

    try {

      // DELETE FROM BACKEND
      await widget.onDelete(stall);

      if (!mounted) return;

      // DELETE FROM CURRENT SCREEN
      setState(() {
        _stalls.removeWhere(
              (item) => item.id == stall.id,
        );

        _hasChanged = true;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Stall deleted successfully",
          ),
        ),
      );

    } catch (e) {

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            "Unable to delete stall: $e",
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        Navigator.pop(
          context,
          _hasChanged,
        );
      },

      child: Scaffold(
        appBar: AppBar(
          title: Text(widget.title),
        ),

        body: _stalls.isEmpty
            ? Center(
          child: Text(
            "No ${widget.title} records found",
            style: const TextStyle(
              fontSize: 15,
              color: Colors.grey,
            ),
          ),
        )
            : ListView.separated(
          padding: EdgeInsets.fromLTRB(
            16,
            16,
            16,
            16 + MediaQuery.of(context).padding.bottom,
          ),

          itemCount: _stalls.length,

          separatorBuilder:
              (_, __) =>
          const SizedBox(
            height: 12,
          ),

          itemBuilder:
              (context, index) {

            final stall =
            _stalls[index];

            return Container(
              padding:
              const EdgeInsets.all(
                16,
              ),

              decoration:
              BoxDecoration(
                color: Colors.white,
                borderRadius:
                BorderRadius.circular(
                  14,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black
                        .withOpacity(
                      0.05,
                    ),
                    blurRadius: 8,
                    offset:
                    const Offset(
                      0,
                      3,
                    ),
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [

                  Row(
                    children: [

                      Expanded(
                        child: Text(
                          stall
                              .stallName
                              .isEmpty
                              ? "Stall ${stall.stallNo}"
                              : stall
                              .stallName,
                          style:
                          const TextStyle(
                            fontSize: 17,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),
                      ),

                      IconButton(
                        onPressed: () async {
                          try {
                            await widget.onEdit(stall);

                            if (!mounted) return;

                            Navigator.pop(
                              context,
                              true,
                            );
                          } catch (e) {
                            if (!mounted) return;

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "Unable to update stall: $e",
                                ),
                              ),
                            );
                          }
                        },
                        icon: const Icon(
                          Icons.edit_outlined,
                        ),
                      ),

                      IconButton(
                        onPressed: () async {
                          await _delete(stall);
                        },
                        icon: const Icon(
                          Icons.delete_outline,
                          color: Colors.red,
                        ),
                      ),
                    ],
                  ),

                  const Divider(),

                  _info(
                    "Stall No",
                    stall.stallNo,
                  ),

                  _info(
                    "Stall Size",
                    stall.stallSize,
                  ),

                  _info(
                    "Stall ID",
                    stall.id,
                  ),

                  _info(
                    "Person",
                    stall.personName,
                  ),

                  if (stall.stallType ==
                      "WAGES")
                    _info(
                      "Wage Days",
                      stall.wageDays
                          .toStringAsFixed(
                        0,
                      ),
                    ),

                  if (stall.stallType ==
                      "TENDER")
                    _info(
                      "PMS",
                      stall.pms
                          .toStringAsFixed(
                        0,
                      ),
                    ),

                  _info(
                    "Rate",
                    "₹${stall.rate.toStringAsFixed(0)}",
                  ),

                  _info(
                    "Agreement",
                    "₹${stall.agreementAmount.toStringAsFixed(0)}",
                  ),

                  _info(
                    "Paid",
                    "₹${stall.paidAmount.toStringAsFixed(0)}",
                  ),

                  _info(
                    "Remaining",
                    "₹${stall.remainingAmount.toStringAsFixed(0)}",
                  ),

                  if (stall
                      .remarks.isNotEmpty)
                    _info(
                      "Remarks",
                      stall.remarks,
                    ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _info(
      String title,
      String value,
      ) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(
        vertical: 5,
      ),
      child: Row(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight:
                FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}