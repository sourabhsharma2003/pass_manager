import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:password_manager/src/core/constants/widget_keys.dart';
import 'package:password_manager/src/core/theme/app_color.dart';
import 'package:password_manager/src/core/theme/app_text_theme.dart';
import 'package:password_manager/src/features/auth/presentation/riverpod/business/providers.dart';
import 'package:password_manager/src/features/legal/navigation/legal_navigation.dart';
import 'package:password_manager/src/features/settings/presentation/widgets/settings_tile.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});
  Widget tile(
    BuildContext context, {
    IconData? icon,
    Widget? trailing,
    required String title,
    VoidCallback? ontap,
    Key? key,
  }) {
    return Padding(
      padding: const EdgeInsets.all(3.0),
      child: icon == null
          ? SettingsTile(
              key: key,

              onTap: ontap,
              style: context.text.bodySmall,
              title: title,
              trailing: trailing,
              color: context.colors.surfaceContainer,
            )
          : SettingsTile(
              key: key,
              icon: Icon(icon),
              onTap: ontap,
              style: context.text.bodySmall,
              title: title,
              trailing: trailing,
              color: context.colors.surfaceContainer,
            ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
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
          tile(
           
            context,
            icon: Icons.logout,
            title: 'Logout',
            key: WidgetKeys.logoutbutton,
            ontap: () {
              ref.read(authNotifierProvider.notifier).logout();
              Navigator.of(context).pop();
            
            },
          ),
        ],
      ),
    );
  }
}
