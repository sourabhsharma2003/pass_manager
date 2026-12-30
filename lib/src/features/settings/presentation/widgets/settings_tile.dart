import 'package:flutter/material.dart';

class SettingsTile extends StatelessWidget {
  final Icon? icon;
  final String title;
  final VoidCallback? onTap;
  final Widget? trailing;
  final Color? color;
  final TextStyle? style;
  const SettingsTile({
    super.key,
    this.icon,
    required this.title,
    this.onTap,
    this.style,
    this.color,
    this.trailing,
  });
  @override
  Widget build(BuildContext context) {
    return icon != null
        ? Material(
            clipBehavior: .antiAlias,
            color: color,
            borderRadius: const BorderRadius.all(Radius.circular(7)),
            child: ListTile(
              leading: icon,
              onTap: onTap,
              title: Text(title, style: style),
              trailing: trailing,
              contentPadding: EdgeInsets.zero,
            ),
          )
        : Material(
            clipBehavior: .antiAlias,
            color: color,
            borderRadius: const BorderRadius.all(Radius.circular(7)),
            child: ListTile(
              onTap: onTap,
              title: Text(title, style: style),
              trailing: trailing,
            ),
          );
  }
}
