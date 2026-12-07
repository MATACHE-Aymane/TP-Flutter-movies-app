import 'package:flutter/material.dart';

class TacheTile extends StatelessWidget {
  final String text;
  final VoidCallback onSupprimer;

  const TacheTile({super.key,
  required this.text,
  required this.onSupprimer});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.check_circle_outline),
      title: Text(text),
      trailing:IconButton(onPressed: onSupprimer,tooltip: 'Supprimer' ,icon: const Icon(Icons.delete)),
    );
  }
}