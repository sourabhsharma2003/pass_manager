import 'package:flutter/material.dart';
import 'package:password_manager/src/features/auth/presentation/widgets/valt_container.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  
  Widget vault(double iconsize,double bodysize) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: VaultContainer(icon: Icons.lock, scale: bodysize, iconsize: iconsize),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bodyStyle = theme.textTheme.bodyMedium?.copyWith(height: 1.5);
    final headingStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('About'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  vault(20,40),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Password Manager',
                          style: theme.textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                            overflow: .ellipsis
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Version 0.1.0 (1)',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: theme.colorScheme.onSurfaceVariant,
                            overflow: .ellipsis
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Text(
                'A secure, fully offline password manager built with Flutter to safely store and access your credentials on-device.',
                style: bodyStyle,
              ),
              const SizedBox(height: 20),
              _buildBulletSection(
                heading: 'What you can do',
                bullets: const [
                  'Unlock your vault with Biometrics, PIN, or master password.',
                  'Store and organize credentials locally with SQLCipher encryption.',
                  'Create, reset, and recover your unlock credentials anytime.',
                  'Use completely offline with zero network dependency.',
                ],
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: 'Developer',
                body: 'Built by Sourabh Sharma in New Delhi, India.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: 'Contact & Support',
                body: 'sourabhsharma000099@gmail.com',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              const Divider(height: 24),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.description_outlined),
                title: const Text('Open-Source Licenses'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => showLicensePage(
                  context: context,
                  applicationName: 'Password Manager',
                  applicationVersion: '0.1.0+1',
                  applicationIcon: Padding(
                    padding: const EdgeInsets.only(top: 12),
                    child: vault(35,60)
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '© 2026 Password Manager. All rights reserved.',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSection({
    required String heading,
    required String body,
    required TextStyle? headingStyle,
    required TextStyle? bodyStyle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(heading, style: headingStyle),
          const SizedBox(height: 6),
          Text(body, style: bodyStyle),
        ],
      ),
    );
  }

  Widget _buildBulletSection({
    required String heading,
    required List<String> bullets,
    required TextStyle? headingStyle,
    required TextStyle? bodyStyle,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(heading, style: headingStyle),
          const SizedBox(height: 6),
          for (final item in bullets)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('•  ', style: bodyStyle),
                  Expanded(child: Text(item, style: bodyStyle)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}