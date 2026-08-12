import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/category_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/category_viemodel.dart';
import 'package:sem_group_new/shared/widgets/category_formsheet.dart';
import 'package:sem_group_new/shared/widgets/delete_confirm_dialogbox.dart';

class CategoryTile extends ConsumerWidget {
 // final Map category;
  final Category category;

  const CategoryTile({super.key, required this.category});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              category.category,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          /// EDIT
          IconButton(
            icon: const Icon(Icons.edit, color: Colors.blue),
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (_) => CategoryFormSheet(
                  categoryId: category.id,
                  initialValue: category.category,
                ),
              );
            },
          ),

          /// DELETE
          IconButton(
            icon: const Icon(Icons.delete, color: Colors.red),
            onPressed: () async {
              final confirm =
              await showDeleteConfirmDialog(context);
              if (confirm) {
                ref
                    .read(categoryProvider.notifier)
                    .deleteCategory(category.id);
              }
            },
          ),
        ],
      ),
    );
  }
}
