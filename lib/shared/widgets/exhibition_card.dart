import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/exhibition_model.dart';
import 'package:sem_group_new/features/auth/view/exhibition_detail_screen.dart';
import 'package:sem_group_new/features/auth/viewmodel/exhibition_viewmodel.dart';
import 'package:sem_group_new/shared/widgets/exhibition_form_sheet.dart';

class ExhibitionCard extends ConsumerWidget {
  final Exhibition exhibition;
  const ExhibitionCard({required this.exhibition, super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ListTile(
        title: Text(
          exhibition.name,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(exhibition.city),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) =>
                  ExhibitionDetailScreen(id: exhibition.id),
            ),
          );
        },
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [

            /// ✏️ EDIT
            IconButton(
              icon: const Icon(Icons.edit, color: Colors.blue),
              onPressed: () {
                showModalBottomSheet(
                  context: context,
                  isScrollControlled: true,
                  builder: (_) =>
                      ExhibitionFormSheet(exhibition: exhibition),
                );
              },
            ),

            /// 🗑 DELETE
            IconButton(
              icon: const Icon(Icons.delete, color: Colors.red),
              onPressed: () async {
                final ok = await showDialog<bool>(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text("Delete Exhibition"),
                    content: const Text(
                        "Are you sure you want to delete this exhibition?"),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(context, false),
                        child: const Text("Cancel"),
                      ),
                      ElevatedButton(
                        onPressed: () =>
                            Navigator.pop(context, true),
                        child: const Text("Delete"),
                      ),
                    ],
                  ),
                );

                if (ok == true) {
                  ref.read(exhibitionProvider.notifier).delete(exhibition.id);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
