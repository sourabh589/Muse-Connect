import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_strings.dart';
import '../../../core/theme/app_colors.dart';
import '../../auth/presentation/auth_controller.dart';
import '../../file_sharing/presentation/file_sharing_page.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../home/presentation/home_page.dart';
import '../../gallery/presentation/gallery_page.dart';
import '../../screen_mirroring/presentation/screen_mirroring_page.dart';
import '../../settings/presentation/settings_page.dart';

final selectedNavIndexProvider = StateProvider<int>((ref) => 0);

class _NavItem {
  const _NavItem({required this.label, required this.icon});
  final String label;
  final IconData icon;
}

const List<_NavItem> _navItems = [
  _NavItem(label: AppStrings.navHome, icon: Icons.home_outlined),
  _NavItem(label: AppStrings.navFileSharing, icon: Icons.description_outlined),
  _NavItem(label: AppStrings.navGallery, icon: Icons.photo_library_outlined),
  _NavItem(label: AppStrings.navScreenMirroring, icon: Icons.desktop_windows_outlined),
  _NavItem(label: AppStrings.navSettings, icon: Icons.settings_outlined),
];

class AppShell extends ConsumerWidget {
  const AppShell({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selectedIndex = ref.watch(selectedNavIndexProvider);
    final isDesktop = MediaQuery.sizeOf(context).width >= 820;

    return Scaffold(
      body: Row(
        children: [
          if (isDesktop) _Sidebar(selectedIndex: selectedIndex),
          Expanded(
            child: Column(
              children: [
                const _TopStatusBar(),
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
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: isDesktop
          ? null
          : NavigationBar(
              selectedIndex: selectedIndex,
              backgroundColor: AppColors.sidebar,
              indicatorColor: AppColors.primaryTerracotta.withValues(alpha: 0.2),
              onDestinationSelected: (index) {
                ref.read(selectedNavIndexProvider.notifier).state = index;
              },
              destinations: _navItems
                  .map(
                    (item) => NavigationDestination(
                      icon: Icon(item.icon),
                      label: item.label,
                    ),
                  )
                  .toList(),
            ),
    );
  }
}

class _Sidebar extends ConsumerWidget {
  const _Sidebar({required this.selectedIndex});
  final int selectedIndex;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      width: 240,
      color: AppColors.sidebar,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: SvgPicture.asset(
  'assets/images/muse_logo.svg',
  width: 36,
  height: 36,
  fit: BoxFit.cover,
)
              ),
              const SizedBox(width: 10),
              const Expanded(
                child: Text(
                  AppStrings.appName,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: AppColors.charcoal,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          ...List.generate(4, (index) {
            final item = _navItems[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: _SidebarTile(
                label: item.label,
                icon: item.icon,
                selected: selectedIndex == index,
                onTap: () {
                  ref.read(selectedNavIndexProvider.notifier).state = index;
                },
              ),
            );
          }),
          const Spacer(),
          _SidebarTile(
            label: _navItems[4].label,
            icon: _navItems[4].icon,
            selected: selectedIndex == 4,
            onTap: () {
              ref.read(selectedNavIndexProvider.notifier).state = 4;
            },
          ),
        ],
      ),
    );
  }
}

class _SidebarTile extends StatelessWidget {
  const _SidebarTile({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected ? AppColors.primaryTerracotta : Colors.transparent,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          child: Row(
            children: [
              Icon(
                icon,
                size: 20,
                color: selected ? AppColors.onDark : AppColors.charcoal,
              ),
              const SizedBox(width: 12),
              Text(
                label,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                  color: selected ? AppColors.onDark : AppColors.charcoal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TopStatusBar extends ConsumerWidget {
  const _TopStatusBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final user = ref.watch(authControllerProvider).user;

    return Container(
      margin: const EdgeInsets.fromLTRB(24, 18, 24, 0),
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: const BoxDecoration(
              color: AppColors.primaryTerracotta,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Text(
              AppStrings.notConnectedStatus,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w500,
                color: AppColors.charcoal,
              ),
            ),
          ),
          const Text(
            AppStrings.mediaIdleText,
            style: TextStyle(
              fontSize: 12,
              color: AppColors.charcoalMuted,
            ),
          ),
          const SizedBox(width: 16),
          if (user != null)
            TextButton.icon(
              onPressed: () {
                ref.read(authControllerProvider.notifier).logout();
              },
              icon: const Icon(Icons.logout, size: 16),
              label: Text(user.name),
            ),
        ],
      ),
    );
  }
}

class _ModulePlaceholderView extends StatelessWidget {
  const _ModulePlaceholderView({required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.topLeft,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w700,
              color: AppColors.charcoal,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '$title module ready for next step.',
            style: const TextStyle(
              fontSize: 14,
              color: AppColors.charcoalMuted,
            ),
          ),
        ],
      ),
    );
  }
}
