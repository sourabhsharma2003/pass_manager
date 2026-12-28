import 'package:flutter/material.dart';

class TermsOfServicePage extends StatelessWidget {
  const TermsOfServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bodyStyle = theme.textTheme.bodyMedium?.copyWith(height: 1.5);
    final headingStyle = theme.textTheme.titleMedium?.copyWith(
      fontWeight: FontWeight.w600,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Terms of Service'),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Terms of Service',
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
                'By using Password Manager, you agree to these terms. Please read them once.',
                style: bodyStyle,
              ),
              const SizedBox(height: 20),

              _buildSection(
                heading: '1. Who can use Password Manager',
                body:
                    'You must be 18 or older to use this app for storing and managing your credentials.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '2. Local access and credentials',
                body:
                    'Password Manager works completely offline with no cloud account. You unlock the app using biometrics, a PIN, or a password. You are responsible for keeping your device and unlock credentials secure.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '3. What Password Manager is',
                body:
                    'Password Manager is an offline tool to store and organize your passwords locally using SQLCipher encryption. Because there is no server or cloud backup, we cannot recover your data if you lose your unlock credentials or clear app storage.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildBulletSection(
                heading: '4. Be careful and keep backups',
                bullets: const [
                  'Keep your device screen lock and biometric settings secure.',
                  'Remember your PIN, password, and recovery details.',
                  'Do not rely on this app as the only copy of critical credentials.',
                ],
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildBulletSection(
                heading: '5. What you must not do',
                bullets: const [
                  'Use the app for illegal activities.',
                  'Attempt to reverse engineer, tamper with, or bypass the app’s encryption.',
                  'Distribute modified versions of the app claiming them as official.',
                ],
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '6. Your data',
                body:
                    'You own everything you store in the app. All entries remain exclusively on your device and are never uploaded or accessed by us.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '7. Deleting your data',
                body:
                    'You can delete individual entries anytime inside the app. To remove all data permanently, clear the app storage or uninstall Password Manager.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '8. Our responsibility',
                body:
                    'Password Manager is provided “as is”. We are not responsible for lost passwords, forgotten credentials, device loss, or data loss caused by uninstalling or resetting the app. Our liability is limited as far as the law allows.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '9. Changes',
                body:
                    'We may update these terms in future app releases. Continued use of the updated app means you accept the revised terms.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: '10. Law',
                body:
                    'These terms follow the laws of India. Disputes will be handled by the courts in New Delhi.',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
              ),
              _buildSection(
                heading: 'Contact us',
                body: 'sourabhsharma000099@gmail.com',
                headingStyle: headingStyle,
                bodyStyle: bodyStyle,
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