import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = true;
  bool _dailyReminder = true;
  bool _quoteOfDay = true;
  bool _offlineMode = false;
  int _accentIndex = 0;

  final _accentColors = [
    AppColors.primary,
    AppColors.secondary,
    const Color(0xFF748FFC),
    const Color(0xFF51CF66),
    const Color(0xFFFFA94D),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Settings',
                style: TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 22,
                    fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            _sectionTitle('Appearance'),
            _switchTile('Dark Mode', Icons.dark_mode_rounded, _darkMode,
                (v) => setState(() => _darkMode = v)),
            const SizedBox(height: 14),
            const Text('Accent Color',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
            const SizedBox(height: 10),
            Row(
              children: List.generate(_accentColors.length, (i) {
                final selected = i == _accentIndex;
                return GestureDetector(
                  onTap: () => setState(() => _accentIndex = i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(right: 12),
                    width: selected ? 34 : 28,
                    height: selected ? 34 : 28,
                    decoration: BoxDecoration(
                      color: _accentColors[i],
                      shape: BoxShape.circle,
                      border: selected
                          ? Border.all(color: Colors.white, width: 2)
                          : null,
                    ),
                  ),
                );
              }),
            ),
            const SizedBox(height: 24),
            _sectionTitle('General'),
            _switchTile('Daily Reminder', Icons.notifications_rounded,
                _dailyReminder, (v) => setState(() => _dailyReminder = v)),
            _switchTile('Quote of the Day', Icons.wb_sunny_rounded,
                _quoteOfDay, (v) => setState(() => _quoteOfDay = v)),
            _switchTile('Offline Mode', Icons.cloud_off_rounded, _offlineMode,
                (v) => setState(() => _offlineMode = v)),
            const SizedBox(height: 24),
            _sectionTitle('Others'),
            _linkTile('Rate the App', Icons.star_rounded),
            _linkTile('Share the App', Icons.share_rounded),
            _linkTile('About QuoteSpark', Icons.info_rounded),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Text(title,
            style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 15,
                fontWeight: FontWeight.bold)),
      );

  Widget _switchTile(
      String label, IconData icon, bool value, ValueChanged<bool> onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textSecondary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    color: AppColors.textPrimary, fontSize: 14)),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: AppColors.primary,
          ),
        ],
      ),
    );
  }

  Widget _linkTile(String label, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Icon(icon, color: AppColors.textSecondary, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Text(label,
                style: const TextStyle(
                    color: AppColors.textPrimary, fontSize: 14)),
          ),
          const Icon(Icons.chevron_right_rounded,
              color: AppColors.textSecondary, size: 20),
        ],
      ),
    );
  }
}
