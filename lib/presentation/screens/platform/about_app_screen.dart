import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import 'widgets/platform_screen_template.dart';

class HelpDocScreen extends StatelessWidget {
  const HelpDocScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformScreenTemplate(
      title: 'Help / Documentation',
      body: ListView.separated(
        padding: const EdgeInsets.all(20),
        itemCount: 10,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Text('Guide ${index + 1}: Getting Started with Tenants', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14),
          );
        },
      ),
    );
  }
}

class ContactSupportScreen extends StatelessWidget {
  const ContactSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformScreenTemplate(
      title: 'Contact Support',
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: AppColors.foreground.withValues(alpha: 0.03), blurRadius: 24, offset: const Offset(0, 8))],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Direct Messaging', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 20),
                  TextField(
                    maxLines: 5,
                    decoration: InputDecoration(
                      hintText: 'Type your message here...',
                      fillColor: AppColors.background.withValues(alpha: 0.5),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                    child: const Text('Send Message'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(child: _buildContactMethod(Icons.email_rounded, 'Email', 'support@viyon.com')),
                const SizedBox(width: 16),
                Expanded(child: _buildContactMethod(Icons.phone_rounded, 'Call', '+1 (555) 0123')),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContactMethod(IconData icon, String label, String value) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: AppColors.foreground.withValues(alpha: 0.03), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Column(
        children: [
          Icon(icon, color: AppColors.primary, size: 24),
          const SizedBox(height: 12),
          Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          Text(value, style: TextStyle(color: AppColors.primary, fontSize: 11, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }
}

class AboutAppScreen extends StatelessWidget {
  const AboutAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PlatformScreenTemplate(
      title: 'About App',
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Icon(Icons.rocket_launch_rounded, color: Colors.white, size: 50),
            ),
            const SizedBox(height: 24),
            const Text('Viyon Inventory', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 24, letterSpacing: -1)),
            Text('Version 1.0.0 (Build 124)', style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.5), fontWeight: FontWeight.bold, fontSize: 13)),
            const SizedBox(height: 48),
            Text('© 2026 Viyon Systems PVT LTD', style: TextStyle(color: AppColors.foreground.withValues(alpha: 0.3), fontWeight: FontWeight.bold, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}
