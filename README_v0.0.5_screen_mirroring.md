# Muse Connect v0.0.5 — Screen Mirroring Page UI

## How to add to `C:\muse_connect`
1. Copy `lib/features/screen_mirroring/` into `C:\muse_connect\lib\features\`.
2. Open `C:\muse_connect\lib\features\shell\presentation\app_shell.dart` and add this import at the top:
   ```dart
   import '../../screen_mirroring/presentation/screen_mirroring_page.dart';
   ```
3. Inside `build()`, update `Expanded(...)` so index `3` renders `const ScreenMirroringPage()`:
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
