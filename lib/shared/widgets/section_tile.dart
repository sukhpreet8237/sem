import 'package:flutter/material.dart';
import 'package:sem_group_new/theme/app_colors.dart';

class SectionTile extends StatelessWidget {
  final String title;

  const SectionTile(this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: AppColors.textPrimary,
      ),
    );
  }
}

// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import '../../../shared/widgets/custom_textfield.dart';
// import '../../../shared/widgets/custom_button.dart';
// import '../../../shared/widgets/warehouse_card.dart';
// import '../../../shared/widgets/section_title.dart';
// import '../viewmodel/warehouse_viewmodel.dart';
// import '../../../theme/app_colors.dart';
//
// class WarehouseScreen extends ConsumerWidget {
//   WarehouseScreen({super.key});
//
//   final warehouseNo = TextEditingController();
//   final name = TextEditingController();
//   final location = TextEditingController();
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     final state = ref.watch(warehouseProvider);
//
//     return Scaffold(
//       backgroundColor: AppColors.background,
//       appBar: AppBar(title: const Text("Stock / Warehouse")),
//       body: Padding(
//         padding: const EdgeInsets.all(16),
//         child: Column(
//           children: [
//             const SectionTitle("Add Warehouse"),
//             const SizedBox(height: 12),
//
//             CustomTextfield(label: "Warehouse No", controller: warehouseNo),
//             const SizedBox(height: 10),
//             CustomTextfield(label: "Name", controller: name),
//             const SizedBox(height: 10),
//             CustomTextfield(label: "Location", controller: location),
//             const SizedBox(height: 12),
//
//             CustomButton(
//               text: "Add Warehouse",
//               onPressed: () async {
//                 await ref.read(warehouseProvider.notifier).addWarehouse(
//                   warehouseNo: warehouseNo.text,
//                   name: name.text,
//                   location: location.text,
//                 );
//
//                 warehouseNo.clear();
//                 name.clear();
//                 location.clear();
//               },
//             ),
//
//             const SizedBox(height: 24),
//             const SectionTitle("Warehouse List"),
//             const SizedBox(height: 12),
//
//             Expanded(
//               child: state.when(
//                 loading: () =>
//                 const Center(child: CircularProgressIndicator()),
//                 error: (e, _) => Center(child: Text(e.toString())),
//                 data: (warehouses) => ListView.separated(
//                   itemCount: warehouses.length,
//                   separatorBuilder: (_, __) =>
//                   const SizedBox(height: 12),
//                   itemBuilder: (_, i) =>
//                       WarehouseCard(warehouse: warehouses[i]),
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
