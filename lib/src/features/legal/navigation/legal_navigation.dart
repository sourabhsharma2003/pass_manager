import 'package:flutter/material.dart';
import 'package:password_manager/src/core/utils/navigation_helper.dart';
import 'package:password_manager/src/features/legal/screen/about.dart';
import 'package:password_manager/src/features/legal/screen/privacy_policy_screen.dart';
import 'package:password_manager/src/features/legal/screen/term_screen.dart';

class LegalNavigation {
  static void toterm(BuildContext context) =>
      NavigationHelper.help(context, TermsOfServicePage());

  static void toPrivacy(BuildContext context) =>
      NavigationHelper.help(context, PrivacyPolicyPage());

   static void toAbout(BuildContext context) =>
      NavigationHelper.help(context, AboutPage());
}
