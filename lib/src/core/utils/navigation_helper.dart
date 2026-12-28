import 'package:flutter/material.dart';

abstract class NavigationHelper {
  static  void help(BuildContext context, Widget yourScreen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => yourScreen),
    );
  }
}
