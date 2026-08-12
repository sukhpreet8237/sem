// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../repository/design_repository.dart';
// import '../viewmodel/design_viewmodel.dart';
//
// class DesignDetailScreen extends ConsumerWidget {
//   final String designId;
//   const DesignDetailScreen({super.key, required this.designId});
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final design = ref.watch(designDetailProvider(designId));
//     final repo = DesignRepository();
//
//     return Scaffold(
//       appBar: AppBar(title: const Text("Design Detail")),
//       body: design.when(
//         loading: () => const Center(child: CircularProgressIndicator()),
//         error: (_, __) => const Center(child: Text("Error")),
//         data: (d) => Padding(
//           padding: const EdgeInsets.all(16),
//           child: Column(
//             children: [
//               _info("Option", d.optionNo.toString()),
//               _info("Remarks", d.remarks),
//               _info("Final", d.isFinal ? "Yes" : "No"),
//               const Spacer(),
//
//               ElevatedButton(
//                 onPressed: () async {
//                   await repo.markFinal(designId);
//                   ref.invalidate(designDetailProvider(designId));
//                 },
//                 child: const Text("Mark as Final"),
//               ),
//
//               TextButton(
//                 onPressed: () async {
//                   await repo.deleteDesign(designId);
//                   Navigator.pop(context);
//                 },
//                 child: const Text(
//                   "Delete Design",
//                   style: TextStyle(color: Colors.red),
//                 ),
//               ),
//
//               const Spacer(),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _info(String title, String value) {
//     return ListTile(
//       title: Text(title),
//       subtitle: Text(value),
//     );
//   }
// }



import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/shared/widgets/add_design_sheet.dart';
import '../viewmodel/design_viewmodel.dart';
import '../repository/design_repository.dart';
import '../model/design_model.dart';

class DesignDetailScreen extends ConsumerWidget {
  final String designId;
  const DesignDetailScreen({super.key, required this.designId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final designAsync = ref.watch(designDetailProvider(designId));
    final repo = DesignRepository();

    return Scaffold(
      appBar: AppBar(title: const Text("Design Detail")),
      body: designAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, __) =>
        const Center(child: Text("Error loading design")),
        data: (d) => Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              _card("Option No", d.optionNo.toString()),
              _card("Remarks", d.remarks),
              _card(
                "Final Status",
                d.isFinal ? "FINAL" : "NOT FINAL",
                color: d.isFinal ? Colors.green : Colors.orange,
              ),

              const Spacer(),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: () async {
                        await showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          builder: (_) => AddEditDesignSheet(
                            clientId: d.id,
                            design: d,
                          ),
                        );
                        ref.invalidate(
                            designDetailProvider(designId));
                      },
                      child: const Text("Edit"),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        await repo.markFinal(designId);
                        ref.invalidate(
                            designDetailProvider(designId));
                      },
                      child: const Text("Mark Final"),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                        onPressed: () async {
                              await repo.deleteDesign(designId);
                              Navigator.pop(context);
                            },
                      child: const Text("Delete Design"),
                    ),
                  ),
                ],
              ),
              Spacer()

              // TextButton(
              //   onPressed: () async {
              //     await repo.deleteDesign(designId);
              //     Navigator.pop(context);
              //   },
              //   child: const Text(
              //     "Delete Design",
              //     style: TextStyle(color: Colors.red),
              //   ),
              // ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _card(String title, String value,
      {Color color = Colors.black}) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title),
        subtitle: Text(
          value,
          style: TextStyle(
              fontWeight: FontWeight.bold, color: color),
        ),
      ),
    );
  }
}
