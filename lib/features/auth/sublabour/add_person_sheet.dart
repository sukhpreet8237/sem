import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:sem_group_new/features/auth/sublabour/person_model.dart';
import 'person_repository.dart';

class AddPersonSheet extends StatefulWidget {

  final Person? editingPerson;
  final String token;

  const AddPersonSheet({
    super.key,
    this.editingPerson,
    required this.token,
  });

  @override
  State<AddPersonSheet> createState() => _AddPersonSheetState();
}

class _AddPersonSheetState extends State<AddPersonSheet> {


  @override
  void initState() {
    super.initState();

    if (widget.editingPerson != null) {
      nameController.text = widget.editingPerson!.name;
      phoneController.text = widget.editingPerson!.phone;
    }
  }

  final nameController = TextEditingController();

  final phoneController = TextEditingController();

  bool loading = false;

  Future<void> submit() async {
    setState(() {
      loading = true;
    });

    try {
      if (widget.editingPerson == null) {
        await PersonRepository().createPerson(
          token: widget.token,
          name: nameController.text,
          phone: phoneController.text,
        );
      } else {
        await PersonRepository().updatePerson(
          token: widget.token,
          id: widget.editingPerson!.id,
          name: nameController.text,
          phone: phoneController.text,
        );
      }

      if (mounted) {
        Navigator.pop(context, true);
      }
    } finally {
      if (mounted) {
        setState(() {
          loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom +
            MediaQuery.of(context).padding.bottom +
            20,
      ),

      child: Column(
        mainAxisSize:
        MainAxisSize.min,

        children: [

          const Text(
            "Create Person",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: "Name",
            ),
          ),

          const SizedBox(height: 12),

          TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
              LengthLimitingTextInputFormatter(10),
            ],
            decoration: const InputDecoration(
              labelText: "Phone",
            ),
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: loading ? null : submit,
            child: const Text("Create",),
          ),
          const SizedBox(height: 24),
        ],
      ),
    );
  }
}