# Muse Connect v0.0.4 — Gallery Page UI

## How to add to `C:\muse_connect`
1. Copy `lib/features/gallery/` into `C:\muse_connect\lib\features\`.
2. Open `C:\muse_connect\lib\features\shell\presentation\app_shell.dart` and add this import at the top:
   ```dart
   import '../../gallery/presentation/gallery_page.dart';
   ```
3. Inside `build()`, update `Expanded(...)` so index `2` renders `const GalleryPage()`:
   ```dart
   Expanded(
     child: selectedIndex == 0
         ? HomePage(
             onNavigate: (index) {
               ref.read(selectedNavIndexProvider.notifier).state = index;
             },
           )
         : selectedIndex == 1
             ? const FileSharingPage()
             : selectedIndex == 2
                 ? const GalleryPage()
                 : Padding(
                     padding: const EdgeInsets.all(24),
                     child: _ModulePlaceholderView(
                       title: _navItems[selectedIndex].label,
                     ),
                   ),
   ),
   ```
4. Save (`Ctrl + S`) and press `R` (hot restart) or run `flutter run -d windows`.
