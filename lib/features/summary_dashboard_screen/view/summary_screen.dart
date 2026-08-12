import 'package:flutter/material.dart';

class SummaryScreen extends StatelessWidget {

  final String title;

  const SummaryScreen({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      appBar: AppBar(
        title: Text(title),
      ),

      body: Center(

        child: Text(
          "$title Summary Coming Soon",
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

      ),

    );

  }
}