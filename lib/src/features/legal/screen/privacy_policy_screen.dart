import 'package:flutter/material.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bodyStyle = theme.textTheme.bodyMedium?.copyWith(height: 1.5);
    final headingStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Privacy Policy'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Privacy Policy',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Last updated: December 28, 2026',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Password Manager is a fully offline Flutter app. Your credentials and vault data stay on your device—nothing is uploaded to a server.',
                style: bodyStyle,
              ),
              const SizedBox(height: 20),

              _buildBulletSection(
                heading: 'What we collect',
                bullets: const [
                  'Vault entries: account labels, usernames, passwords, and categories you store locally.',
                  'Unlock credentials: your PIN, master password, or biometric verification handled by your device OS.',
                  'We do not collect accounts, emails, analytics, crash reports, or network telemetry.',
                ],
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildBulletSection(
                heading: 'How we use it',
                bullets: const [
                  'To unlock the app using biometrics, PIN, or password.',
                  'To store, organize, reset, and recover your local credentials.',
                ],
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildBulletSection(
                heading: 'Data sharing and network access',
                bullets: const [
                  'Zero network dependency: Password Manager makes no external API calls or cloud sync.',
                  'No third-party trackers, ad SDKs, or cloud storage providers.',
                  'Data is never sold or shared.',
                ],
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildBulletSection(
                heading: 'Your control',
                bullets: const [
                  'Add, edit, reset, or delete entries anytime inside the app.',
                  'Wipe all local vault data by clearing app storage or uninstalling the app.',
                ],
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: 'Security',
                body:
                    'Stored entries are encrypted on-device with SQLCipher using build-time --dart-define key configuration and OS-level biometrics. Keep your device lock and backups secure.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: 'Age',
                body: 'Password Manager is intended for users aged 18 and older.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: 'Contact us',
                body: 'Questions or requests: sourabhsharma000099@gmail.com',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              Text(
                'By using Password Manager, you agree to this policy.',
                style: bodyStyle,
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