// lib/screens/profile/settings_screen.dart
import 'package:desh_explorer/core/providers/app_providers.dart';
import 'package:desh_explorer/core/theme/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SettingsScreen extends ConsumerStatefulWidget {
  const SettingsScreen({super.key});

  @override
  ConsumerState<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends ConsumerState<SettingsScreen> {
  bool _isDarkMode = false;
  bool _isNotificationsEnabled = true;
  bool _isLocationEnabled = true;
  String _selectedLanguage = 'English';

  @override
  Widget build(BuildContext context) {
    final themeMode = ref.watch(themeModeProvider);
    _isDarkMode = themeMode == ThemeMode.dark;

    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildSettingGroup('Appearance', [
              SettingItem(
                icon: Icons.dark_mode,
                title: 'Dark Mode',
                trailing: Switch(
                  value: _isDarkMode,
                  onChanged: (value) {
                    setState(() => _isDarkMode = value);
                    ref.read(themeModeProvider.notifier).state =
                        value ? ThemeMode.dark : ThemeMode.light;
                  },
                  activeColor: AppTheme.primaryColor,
                ),
              ),
              SettingItem(
                icon: Icons.language,
                title: 'Language',
                trailing: DropdownButton<String>(
                  value: _selectedLanguage,
                  items: ['English', 'বাংলা'].map((lang) {
                    return DropdownMenuItem(value: lang, child: Text(lang));
                  }).toList(),
                  onChanged: (value) => setState(() => _selectedLanguage = value!),
                  underline: const SizedBox(),
                ),
              ),
            ]),
            const SizedBox(height: 16),
            _buildSettingGroup('Notifications', [
              SettingItem(
                icon: Icons.notifications,
                title: 'Push Notifications',
                trailing: Switch(
                  value: _isNotificationsEnabled,
                  onChanged: (value) => setState(() => _isNotificationsEnabled = value),
                  activeColor: AppTheme.primaryColor,
                ),
              ),
              SettingItem(
                icon: Icons.schedule,
                title: 'Travel Reminders',
                trailing: const Switch(
                  value: true,
                  onChanged: null,
                  activeColor: AppTheme.primaryColor,
                ),
              ),
            ]),
            const SizedBox(height: 16),
            _buildSettingGroup('Privacy & Security', [
              SettingItem(
                icon: Icons.location_on,
                title: 'Location Services',
                trailing: Switch(
                  value: _isLocationEnabled,
                  onChanged: (value) => setState(() => _isLocationEnabled = value),
                  activeColor: AppTheme.primaryColor,
                ),
              ),
              SettingItem(
                icon: Icons.privacy_tip,
                title: 'Privacy Policy',
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
            ]),
            const SizedBox(height: 16),
            _buildSettingGroup('Support', [
              SettingItem(
                icon: Icons.help_outline,
                title: 'Help Center',
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () {},
              ),
              SettingItem(
                icon: Icons.info_outline,
                title: 'About DeshExplorer',
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                onTap: () => _showAboutDialog(),
              ),
            ]),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Icon(Icons.airplane_ticket, size: 50, color: AppTheme.primaryColor),
                  const SizedBox(height: 8),
                  const Text('DeshExplorer v1.0.0', style: TextStyle(fontWeight: FontWeight.w500)),
                  const SizedBox(height: 4),
                  Text(
                    'Smart Travel Guide & Trip Planner for Bangladesh',
                    style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingGroup(String title, List<SettingItem> items) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppTheme.primaryColor,
              ),
            ),
          ),
          ...items.map((item) => _buildSettingItem(item)).toList(),
        ],
      ),
    );
  }

  Widget _buildSettingItem(SettingItem item) {
    return ListTile(
      leading: Icon(item.icon, color: AppTheme.textSecondary),
      title: Text(item.title),
      trailing: item.trailing,
      onTap: item.onTap,
    );
  }

  void _showAboutDialog() {
    showDialog(
      context: context,
      builder: (context) => AboutDialog(
        applicationName: 'DeshExplorer',
        applicationVersion: '1.0.0',
        applicationLegalese: '© 2024 DeshExplorer',
        children: const [
          SizedBox(height: 16),
          Text(
            'Smart Travel Guide & Trip Planner for Bangladesh',
            style: TextStyle(fontSize: 14, color: AppTheme.textSecondary),
          ),
          SizedBox(height: 8),
          Text(
            'Made with ❤️ for travelers',
            style: TextStyle(fontSize: 14, color: AppTheme.textSecondary),
          ),
        ],
      ),
    );
  }
}

class SettingItem {
  final IconData icon;
  final String title;
  final Widget trailing;
  final VoidCallback? onTap;

  SettingItem({
    required this.icon,
    required this.title,
    required this.trailing,
    this.onTap,
  });
}