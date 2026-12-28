import 'package:flutter/material.dart';
import 'package:password_manager/src/core/theme/app_color.dart';
import 'package:password_manager/src/core/theme/app_text_theme.dart';
import 'package:password_manager/src/features/legal/navigation/legal_navigation.dart';
import 'package:password_manager/src/features/settings/presentation/widgets/settings_tile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});
  Widget tile(
    BuildContext context, {
    Widget? trailing,
    required String title,
    VoidCallback? ontap,
    Key? key,
  }) {
    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: SettingsTile(
        key: key,
        onTap: ontap,
        style: context.text.bodySmall,
        title: title,
        trailing: trailing,
        color: context.colors.surfaceContainer,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings'), actions: []),
      body: Column(
        children: [
          tile(
            context,
            title: 'Terms of Service',
            ontap: () => LegalNavigation.toterm(context),
          ),
          tile(
            context,
            title: 'Privacy Policy',
            ontap: () => LegalNavigation.toPrivacy(context),
          ),
          tile(
            context,
            title: 'About',
            ontap: () => LegalNavigation.toAbout(context),
          ),
        ],
      ),
    );
  }
}
