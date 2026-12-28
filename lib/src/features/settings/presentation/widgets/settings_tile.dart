import 'package:flutter/material.dart';

class SettingsTile extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Color? color;
  final TextStyle? style;
  const SettingsTile({
    super.key,
    required this.title,
    this.onTap,
    this.style,
    this.color,
    this.trailing,
  });
  @override
  Widget build(BuildContext context) {
    return Material(
      clipBehavior: .antiAlias,
      color: color,
      borderRadius: const BorderRadius.all(Radius.circular(7)),
      child: ListTile(

        onTap: onTap,
        title: Text(title,style: style,),
        trailing: trailing,
        contentPadding: EdgeInsets.zero,
      ),
    );
  }
}
