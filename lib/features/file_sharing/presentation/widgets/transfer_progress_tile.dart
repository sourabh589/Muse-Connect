import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/transfer_item.dart';

class TransferProgressTile extends StatelessWidget {
  const TransferProgressTile({
    super.key,
    required this.item,
    required this.onTogglePause,
    required this.onCancel,
  });

  final TransferItem item;
  final VoidCallback onTogglePause;
  final VoidCallback onCancel;

  IconData _iconForCategory(FileCategory category) {
    switch (category) {
      case FileCategory.image:
        return Icons.image_outlined;
      case FileCategory.video:
        return Icons.videocam_outlined;
      case FileCategory.document:
        return Icons.description_outlined;
      case FileCategory.audio:
        return Icons.music_note_outlined;
      case FileCategory.other:
        return Icons.insert_drive_file_outlined;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPaused = item.status == TransferStatus.paused;
    final pct = (item.progress * 100).round();

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: AppColors.surfaceMuted,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(
              _iconForCategory(item.category),
              color: AppColors.primary,
              size: 22,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        item.fileName,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      '$pct%',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: item.progress,
                    minHeight: 6,
                    backgroundColor: AppColors.surfaceMuted,
                    valueColor: AlwaysStoppedAnimation<Color>(
                      isPaused ? AppColors.warning : AppColors.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${item.formattedSize} • ${item.direction == TransferDirection.sent ? "Sending" : "Receiving"} • ${item.speedLabel}',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          IconButton(
            tooltip: isPaused ? 'Resume' : 'Pause',
            onPressed: onTogglePause,
            icon: Icon(
              isPaused ? Icons.play_arrow_rounded : Icons.pause_rounded,
              color: AppColors.dark,
            ),
          ),
          IconButton(
            tooltip: 'Cancel',
            onPressed: onCancel,
            icon: const Icon(
              Icons.close_rounded,
              color: AppColors.error,
            ),
          ),
        ],
      ),
    );
  }
}
