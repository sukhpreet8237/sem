// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:sem_group_new/features/auth/viewmodel/design_viewmodel.dart';
//
// class AddDesignSheet extends ConsumerStatefulWidget {
//   final String clientId;
//   const AddDesignSheet({super.key, required this.clientId});
//
//   @override
//   ConsumerState<AddDesignSheet> createState() => _AddDesignSheetState();
// }
//
// class _AddDesignSheetState extends ConsumerState<AddDesignSheet> {
//   final optionController = TextEditingController();
//   final remarksController = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(
//         bottom: MediaQuery.of(context).viewInsets.bottom,
//         left: 16,
//         right: 16,
//         top: 24,
//       ),
//       child: Column(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           const Text(
//             "Add Design",
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           const SizedBox(height: 16),
//
//           TextField(
//             controller: optionController,
//             keyboardType: TextInputType.number,
//             decoration: const InputDecoration(labelText: "Option No"),
//           ),
//           const SizedBox(height: 12),
//
//           TextField(
//             controller: remarksController,
//             decoration: const InputDecoration(labelText: "Remarks"),
//           ),
//           const SizedBox(height: 20),
//
//           ElevatedButton(
//             onPressed: () async {
//               await ref
//                   .read(clientDesignProvider(transportdocuments.clientId).notifier)
//                   .add(
//                 int.parse(optionController.text),
//                 remarksController.text,
//               );
//
//               Navigator.pop(context);
//             },
//             child: const Text("Add"),
//           ),
//           const SizedBox(height: 12),
//         ],
//       ),
//     );
//   }
// }


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:sem_group_new/features/auth/model/design_model.dart';
import 'package:sem_group_new/features/auth/viewmodel/design_viewmodel.dart';

class AddEditDesignSheet extends ConsumerStatefulWidget {
  final String clientId;
  final Design? design; // null = ADD, not null = EDIT

  const AddEditDesignSheet({
    super.key,
    required this.clientId,
    this.design,
  });

  @override
  ConsumerState<AddEditDesignSheet> createState() =>
      _AddEditDesignSheetState();
}

class _AddEditDesignSheetState
    extends ConsumerState<AddEditDesignSheet> {
  late TextEditingController optionController;
  late TextEditingController remarksController;

  @override
  void initState() {
    super.initState();
    optionController = TextEditingController(
        text: widget.design?.optionNo.toString() ?? '');
    remarksController =
        TextEditingController(text: widget.design?.remarks ?? '');
  }

  @override
  Widget build(BuildContext context) {
    final isEdit = widget.design != null;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom +
            MediaQuery.of(context).padding.bottom,
        left: 16,
        right: 16,
        top: 24,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            isEdit ? "Edit Design" : "Add Design",
            style: const TextStyle(
                fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),

          TextField(
            controller: optionController,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Option No",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),

          TextField(
            controller: remarksController,
            decoration: const InputDecoration(
              labelText: "Remarks",
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () async {
                final notifier = ref.read(
                    clientDesignProvider(widget.clientId).notifier);

                if (isEdit) {
                  await notifier.update(
                    widget.design!.id,
                    int.parse(optionController.text),
                    remarksController.text,
                  );
                } else {
                  await notifier.add(
                    int.parse(optionController.text),
                    remarksController.text,
                  );
                }

                Navigator.pop(context);
              },
              child: Text(isEdit ? "Update" : "Add"),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }
}

