# Muse Connect v0.0.2 — File Sharing Page UI

## What's included
- `pubspec.yaml` updated to `0.0.2+2` with `flutter_svg` and `assets/images/muse_logo.svg`
- `lib/core/theme/app_colors.dart` (Warm Cream `#F5ECD8`, Terracotta `#C46233`, Dark Charcoal `#26221F`)
- `lib/features/file_sharing/` complete Clean Architecture module:
  - `domain/transfer_item.dart`
  - `presentation/file_sharing_controller.dart` (Riverpod StateNotifier)
  - `presentation/file_sharing_page.dart`
  - `presentation/widgets/device_status_banner.dart`
  - `presentation/widgets/drop_zone_card.dart`
  - `presentation/widgets/transfer_progress_tile.dart`
  - `presentation/widgets/transfer_history_section.dart`

## How to merge into `C:\muse_connect`
1. Extract this zip into `C:\muse_connect` (keep your existing `assets/images/muse_logo.svg` and `windows/` folder).
2. Open `lib/features/shell/presentation/app_shell.dart`, import:
   ```dart
   import '../../file_sharing/presentation/file_sharing_page.dart';
   ```
   and render `const FileSharingPage()` inside your File Sharing tab.
3. Run:
   ```powershell
   flutter pub get
   flutter run -d windows
   ```
