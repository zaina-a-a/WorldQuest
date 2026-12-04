import 'package:flutter/material.dart';
import 'package:world_quest/core/theme/app_colors.dart';

class Lister extends StatefulWidget {
  const Lister(this.title, this.iconic, {super.key});

  final String title;
  final Icon iconic;
  @override
  State<Lister> createState() => _ListerState();
}

class _ListerState extends State<Lister> {
  bool flag = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(color: AppColors.rosewater),
      child: ListTile(
        leading: widget.iconic,
        title: Text(widget.title),
        trailing: Switch(
          value: flag,
          onChanged: (value) {
            setState(() {
              flag = !flag;
            });
          },
        ),
        // isThreeLine: true,
      ),
    );
  }
}
/*child: Switch(
        value: flag,
        onChanged: (value) {
          setState(() {
            flag = true;
          });
        },
      ),*/
