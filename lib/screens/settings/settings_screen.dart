import 'package:flutter/material.dart';
import 'package:savvy/app/theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('System Settings')),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 16),
        children: [
          _SettingsSection(
            title: 'Store Settings',
            children: [
              _SettingsTile(
                icon: Icons.store_rounded,
                title: 'Business Profile',
                subtitle: 'Manage location, logo, and hours',
              ),
              _SettingsTile(
                icon: Icons.receipt_long,
                title: 'Receipt Configurations',
                subtitle: 'Edit header, footer, and branding',
              ),
            ],
          ),
          _SettingsSection(
            title: 'Technical Settings',
            children: [
              _SettingsTile(
                icon: Icons.payment,
                title: 'Payment Terminals',
                subtitle: 'Configure external card readers',
              ),
              _SettingsTile(
                icon: Icons.wifi_off_rounded,
                title: 'Offline Mode',
                subtitle: 'Enable or disable offline syncing',
                trailing: Switch(value: true, onChanged: (v) {}),
              ),
              _SettingsTile(
                icon: Icons.cloud_sync_outlined,
                title: 'Data Synchronization',
                subtitle: 'Last synced: 2 minutes ago',
              ),
            ],
          ),
          _SettingsSection(
            title: 'General',
            children: [
              _SettingsTile(
                icon: Icons.language,
                title: 'Language',
                subtitle: 'Default: English (US)',
              ),
              _SettingsTile(
                icon: Icons.help_outline_rounded,
                title: 'Help and Support',
                subtitle: 'User manual and technical assistance',
              ),
              _SettingsTile(
                icon: Icons.logout_rounded,
                title: 'Log out',
                subtitle: 'Sign out of this workstation',
                color: AppTheme.errorRed,
                onTap: () {
                  Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
                },
              ),
            ],
          ),
          const SizedBox(height: 48),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 24),
            child: Text(
              'App Version: 2.1.0-beta',
              style: TextStyle(color: Colors.black26, fontSize: 13),
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ),
    );
  }
}

class _SettingsSection extends StatelessWidget {
  final String title;
  final List<Widget> children;
  const _SettingsSection({required this.title, required this.children});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 16),
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: AppTheme.primaryBlue,
              letterSpacing: 1.2,
            ),
          ),
        ),
        ...children,
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Widget? trailing;
  final Color? color;
  final VoidCallback? onTap;

  const _SettingsTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.trailing,
    this.color,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap ?? () {},
      leading: Icon(icon, color: color ?? Colors.black87),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: color ?? Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 13, color: Colors.black45),
      ),
      trailing: trailing ?? const Icon(Icons.chevron_right_rounded, color: Colors.black12),
      contentPadding: const EdgeInsets.symmetric(horizontal: 24, vertical: 4),
    );
  }
}
