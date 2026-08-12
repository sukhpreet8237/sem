// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/viewmodel/category_viemodel.dart';
//
// class CategoryFormSheet extends ConsumerWidget {
//   final String? categoryId;
//   final String? initialValue;
//
//   CategoryFormSheet({this.categoryId, this.initialValue});
//
//   final controller = TextEditingController();
//
//   @override
//   Widget build(BuildContext context, WidgetRef ref) {
//     controller.text = initialValue ?? '';
//
//     return Padding(
//       padding: EdgeInsets.only(
//         left: 16,
//         right: 16,
//         top: 16,
//         bottom: MediaQuery.of(context).viewInsets.bottom + 16,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Text(
//             "Category",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//
//           const SizedBox(height: 16),
//
//           TextField(
//             controller: controller,
//             decoration: InputDecoration(
//               hintText: "Category name",
//               filled: true,
//               fillColor: Colors.grey.shade100,
//               border: OutlineInputBorder(
//                 borderRadius: BorderRadius.circular(14),
//                 borderSide: BorderSide.none,
//               ),
//             ),
//           ),
//
//           const SizedBox(height: 24),
//
//           SizedBox(
//             width: double.infinity,
//             height: 48,
//             child: ElevatedButton(
//               onPressed: () async {
//                 if (categoryId == null) {
//                   await ref
//                       .read(categoryProvider.notifier)
//                       .addCategory(controller.text);
//                 } else {
//                   await ref
//                       .read(categoryProvider.notifier)
//                       .updateCategory(categoryId!, controller.text);
//                 }
//                 Navigator.pop(context);
//               },
//               child: Text(
//                 categoryId == null ? "Add Category" : "Update Category",
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/viewmodel/category_viemodel.dart';

class CategoryFormSheet extends ConsumerStatefulWidget {
  final String? categoryId;
  final String? initialValue;

  const CategoryFormSheet({
    super.key,
    this.categoryId,
    this.initialValue,
  });

  @override
  ConsumerState<CategoryFormSheet> createState() =>
      _CategoryFormSheetState();
}

class _CategoryFormSheetState
    extends ConsumerState<CategoryFormSheet> {
  late TextEditingController controller;

  @override
  void initState() {
    super.initState();
    controller =
        TextEditingController(text: widget.initialValue ?? '');
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(categoryProvider);

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
         // bottom: MediaQuery.of(context).viewInsets.bottom + 16,
          bottom: MediaQuery.of(context).viewInsets.bottom +
              MediaQuery.of(context).padding.bottom +
              20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.categoryId == null
                  ? "Add Category"
                  : "Update Category",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
      
            const SizedBox(height: 16),
      
            TextField(
              controller: controller,
              decoration: InputDecoration(
                hintText: "Category name",
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
      
            const SizedBox(height: 24),
      
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: state.isSubmitting
                    ? null
                    : () async {
                  if (widget.categoryId == null) {
                    await ref
                        .read(categoryProvider.notifier)
                        .addCategory(controller.text);
                  } else {
                    await ref
                        .read(categoryProvider.notifier)
                        .updateCategory(
                      widget.categoryId!,
                      controller.text,
                    );
                  }
      
                  if (context.mounted) {
                    Navigator.pop(context);
                  }
                },
                child: state.isSubmitting
                    ? const SizedBox(
                  height: 18,
                  width: 18,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Colors.white,
                  ),
                )
                    : Text(
                  widget.categoryId == null
                      ? "Add Category"
                      : "Update Category",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}