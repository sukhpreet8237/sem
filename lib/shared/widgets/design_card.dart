 import 'package:flutter/material.dart';
import 'package:sem_group_new/features/auth/model/design_model.dart';

class DesignCard extends StatelessWidget {
  final Design design;
  final VoidCallback onTap;

  const DesignCard({super.key, required this.design, required this.onTap});


  @override
  Widget build (BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text("Option ${design.optionNo}"),
        subtitle: Text(design.remarks),
        trailing: design.isFinal ? const Icon(Icons.star,color: Colors.amber) : null,
        onTap: onTap,
      ),
    );
  }
}