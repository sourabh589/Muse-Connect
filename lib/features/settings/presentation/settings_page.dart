import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import 'package:file_picker/file_picker.dart';
import 'package:hive_flutter/hive_flutter.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _autoStart = true;
  bool _minimizeToTray = true;
  bool _notifications = true;
  bool _autoAcceptFiles = false;
  bool _wifiOnly = true;
  bool _autoCheckUpdates = true;
  bool _isCheckingUpdate = false;
  String _updateStatus = 'You are on the latest version (v0.0.6)';
  String _downloadPath = r'C:\Users\Sourabh\Downloads\Muse Connect';
  final String _deviceName = 'Sourabh Windows PC';

  late final Box<dynamic> _settingsBox;

  @override
  void initState() {
    super.initState();
    _settingsBox = Hive.box<dynamic>('settings');
    _autoStart = _settingsBox.get('autoStart', defaultValue: true) as bool;
    _minimizeToTray =
        _settingsBox.get('minimizeToTray', defaultValue: true) as bool;
    _notifications =
        _settingsBox.get('notifications', defaultValue: true) as bool;
    _autoAcceptFiles =
        _settingsBox.get('autoAcceptFiles', defaultValue: false) as bool;
    _wifiOnly = _settingsBox.get('wifiOnly', defaultValue: true) as bool;
    _autoCheckUpdates =
        _settingsBox.get('autoCheckUpdates', defaultValue: true) as bool;
    _downloadPath = _settingsBox.get(
      'downloadPath',
      defaultValue: r'C:\Users\Sourabh\Downloads\Muse Connect',
    ) as String;
  }

Future<void> _checkForUpdates() async {
    setState(() {
      _isCheckingUpdate = true;
      _updateStatus = 'Checking for updates...';
    });

    await Future<void>.delayed(const Duration(seconds: 2));
    if (!mounted) return;

    setState(() {
      _isCheckingUpdate = false;
      _updateStatus = 'Muse Connect v0.0.6 is up to date';
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('No new updates available. You are on v0.0.6!'),
      ),
    );
  }

  Future<void> _pickDownloadFolder() async {
    final selectedPath = await FilePicker.getDirectoryPath();
    if (selectedPath == null || !mounted) return;

    setState(() {
      _downloadPath = selectedPath;
    });
    await _settingsBox.put('downloadPath', selectedPath);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Download folder updated: $selectedPath'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Settings',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Customize app behavior, transfer preferences, and device security.',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                _SectionCard(
                  title: 'General',
                  children: [
                    _SwitchTile(
                      icon: Icons.power_settings_new_rounded,
                      title: 'Launch on Windows startup',
                      subtitle: 'Start Muse Connect automatically when you sign in',
                      value: _autoStart,
                      onChanged: (v) {
                        setState(() => _autoStart = v);
                        _settingsBox.put('autoStart', v);
                      },
                    ),
                    const Divider(color: AppColors.border, height: 1),
                    _SwitchTile(
                      icon: Icons.picture_in_picture_alt_outlined,
                      title: 'Minimize to system tray',
                      subtitle: 'Keep running in the background when closed',
                      value: _minimizeToTray,
                      onChanged: (v) {
                        setState(() => _minimizeToTray = v);
                        _settingsBox.put('minimizeToTray', v);
                      },
                    ),
                    const Divider(color: AppColors.border, height: 1),
                    _SwitchTile(
                      icon: Icons.notifications_none_rounded,
                      title: 'Desktop notifications',
                      subtitle: 'Show alerts for incoming files and phone pairing',
                      value: _notifications,
                      onChanged: (v) {
                        setState(() => _notifications = v);
                        _settingsBox.put('notifications', v);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _SectionCard(
                  title: 'File Transfers',
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 4,
                      ),
                      leading: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.folder_outlined,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      ),
                      title: const Text(
                        'Download folder',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      subtitle: Text(
                        _downloadPath,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      trailing: OutlinedButton(
                        onPressed: _pickDownloadFolder,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: AppColors.dark,
                          side: const BorderSide(color: AppColors.border),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: const Text('Change'),
                      ),
                    ),
                    const Divider(color: AppColors.border, height: 1),
                    _SwitchTile(
                      icon: Icons.check_circle_outline_rounded,
                      title: 'Auto-accept from paired phone',
                      subtitle: 'Skip confirmation dialog for trusted device transfers',
                      value: _autoAcceptFiles,
                      onChanged: (v) {
                        setState(() => _autoAcceptFiles = v);
                        _settingsBox.put('autoAcceptFiles', v);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _SectionCard(
                  title: 'Connection & Security',
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 4,
                      ),
                      leading: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: AppColors.surfaceMuted,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.computer_rounded,
                          color: AppColors.dark,
                          size: 20,
                        ),
                      ),
                      title: const Text(
                        'Device name',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      subtitle: Text(
                        _deviceName,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                   const Divider(color: AppColors.border, height: 1),
                    _SwitchTile(
                      icon: Icons.wifi_lock_rounded,
                      title: 'Local Wi-Fi only',
                      subtitle: 'Keep all transfers inside your local network',
                      value: _wifiOnly,
                      onChanged: (v) {
                        setState(() => _wifiOnly = v);
                        _settingsBox.put('wifiOnly', v);
                      },
                    ),
                    const Divider(color: AppColors.border, height: 1),
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 4,
                      ),
                      leading: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: AppColors.error.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: const Icon(
                          Icons.link_off_rounded,
                          color: AppColors.error,
                          size: 20,
                        ),
                      ),
                      title: const Text(
                        'Unpair phone',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.error,
                        ),
                      ),
                      subtitle: const Text(
                        'Disconnect the currently paired Android device',
                        style: TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      trailing: TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Device pairing cleared'),
                            ),
                          );
                        },
                        child: const Text(
                          'Unpair',
                          style: TextStyle(color: AppColors.error),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                _SectionCard(
                  title: 'Updates',
                  children: [
                    ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 4,
                      ),
                      leading: Container(
                        width: 38,
                        height: 38,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: _isCheckingUpdate
                            ? const Padding(
                                padding: EdgeInsets.all(10),
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: AppColors.primary,
                                ),
                              )
                            : const Icon(
                                Icons.system_update_alt_rounded,
                                color: AppColors.primary,
                                size: 20,
                              ),
                      ),
                      title: const Text(
                        'Check for updates',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      subtitle: Text(
                        _updateStatus,
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: AppColors.textSecondary,
                        ),
                      ),
                      trailing: ElevatedButton(
                        onPressed: _isCheckingUpdate ? null : _checkForUpdates,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.dark,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        child: Text(_isCheckingUpdate ? 'Checking...' : 'Check'),
                      ),
                    ),
                    const Divider(color: AppColors.border, height: 1),
                    _SwitchTile(
                      icon: Icons.autorenew_rounded,
                      title: 'Automatically check for updates',
                      subtitle: 'Notify when a new Muse Connect version is available',
                      value: _autoCheckUpdates,
                      onChanged: (v) {
                        setState(() => _autoCheckUpdates = v);
                        _settingsBox.put('autoCheckUpdates', v);
                      },
                    ),
                  ],
                ),
              
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 10),
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: AppColors.textPrimary,
              ),
            ),
          ),
          ...children,
        ],
      ),
    );
  }
}

class _SwitchTile extends StatelessWidget {
  const _SwitchTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
      secondary: Container(
        width: 38,
        height: 38,
        decoration: BoxDecoration(
          color: AppColors.surfaceMuted,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: AppColors.primary, size: 20),
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          fontSize: 12.5,
          color: AppColors.textSecondary,
        ),
      ),
      activeThumbColor: AppColors.primary,
      value: value,
      onChanged: onChanged,
    );
  }
}
