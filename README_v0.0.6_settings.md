# Muse Connect v0.0.6 — Settings Page UI

## How to add to `C:\muse_connect`
1. Copy `lib/features/settings/` into `C:\muse_connect\lib\features\`.
2. Open `C:\muse_connect\lib\features\shell\presentation\app_shell.dart` and add this import at the top:
   ```dart
   import '../../settings/presentation/settings_page.dart';
   ```
3. Inside `build()`, update the `switch (selectedIndex)` block so all 5 pages are connected:
   ```dart
   Expanded(
     child: switch (selectedIndex) {
       0 => HomePage(
           onNavigate: (index) {
             ref.read(selectedNavIndexProvider.notifier).state = index;
           },
         ),
       1 => const FileSharingPage(),
       2 => const GalleryPage(),
       3 => const ScreenMirroringPage(),
       4 => const SettingsPage(),
       _ => Padding(
           padding: const EdgeInsets.all(24),
           child: _ModulePlaceholderView(
             title: _navItems[selectedIndex].label,
           ),
         ),
     },
   ),
   ```
4. Save (`Ctrl + S`) and press `R` (hot restart) or run `flutter run -d windows`.
