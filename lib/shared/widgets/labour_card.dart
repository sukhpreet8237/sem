import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/model/labour_model.dart';

class LabourCard extends StatelessWidget {
  final Labour labour;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const LabourCard({
    super.key,
    required this.labour,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      child: ListTile(
        title: Text(
          labour.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text("${labour.phoneNumber}\n${labour.address}"),
        isThreeLine: true,
        trailing: PopupMenuButton(
          itemBuilder: (_) => [
            PopupMenuItem(
              child: const Text("Edit"),
              onTap: onEdit,
            ),
            PopupMenuItem(
              child: const Text("Delete"),
              onTap: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}