# Muse Connect v0.0.3 — Home Dashboard UI

## How to add to `C:\muse_connect`
1. Copy `lib/features/home/` into `C:\muse_connect\lib\features\`.
2. Open `C:\muse_connect\lib\features\shell\presentation\app_shell.dart` and add this import at the top:
   ```dart
   import '../../home/presentation/home_page.dart';
   ```
3. Inside `build()`, replace the inner `Expanded(...)` (lines 40-47 area) with:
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
             : Padding(
                 padding: const EdgeInsets.all(24),
                 child: _ModulePlaceholderView(
                   title: _navItems[selectedIndex].label,
                 ),
               ),
   ),
   ```
4. Save (`Ctrl + S`) and press `R` (hot restart) or run `flutter run -d windows`.
