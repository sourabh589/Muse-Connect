import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import 'file_sharing_controller.dart';
import 'widgets/device_status_banner.dart';
import 'widgets/drop_zone_card.dart';
import 'widgets/transfer_history_section.dart';
import 'widgets/transfer_progress_tile.dart';

class FileSharingPage extends ConsumerWidget {
  const FileSharingPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(fileSharingControllerProvider);
    final controller = ref.read(fileSharingControllerProvider.notifier);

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
                  'File Sharing',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Send and receive photos, videos, audio, and documents directly with your phone.',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                DeviceStatusBanner(
                  isConnected: state.isConnected,
                  deviceName: state.deviceName,
                  onRefresh: controller.toggleConnection,
                ),
                const SizedBox(height: 18),
                DropZoneCard(
                  onSendFiles: controller.pickAndSendFiles,
                  onSendFolder: controller.pickAndSendFolder,
                  selectedCategory: state.selectedCategory,
                  onSelectCategory: controller.setCategoryFilter,
                ),
                
                if (state.activeQueue.isNotEmpty) ...[
                  const SizedBox(height: 22),
                  const Text(
                    'Active Transfers',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ...state.activeQueue.map(
                    (item) => TransferProgressTile(
                      item: item,
                      onTogglePause: () => controller.togglePause(item.id),
                      onCancel: () => controller.cancelTransfer(item.id),
                    ),
                  ),
                ],
                const SizedBox(height: 22),
                TransferHistorySection(
                  filter: state.historyFilter,
                  onFilterChanged: controller.setHistoryFilter,
                  items: state.filteredHistory,
                  onRemove: controller.removeHistoryItem,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
