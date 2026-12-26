import 'package:flutter/material.dart';

class Lister extends StatelessWidget {
  const Lister(
    this.title,
    this.iconic, {
    super.key,
    required this.value,
    required this.onChanged,
  });

  final String title;
  final Icon iconic;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: iconic,
      title: Text(title),
      trailing: Switch(value: value, onChanged: onChanged),
    );
  }
}
