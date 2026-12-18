import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/transfer_item.dart';

class DropZoneCard extends StatelessWidget {
  const DropZoneCard({
    super.key,
    required this.onSendFiles,
    required this.onSendFolder,
    required this.selectedCategory,
    required this.onSelectCategory,
  });

  final VoidCallback onSendFiles;
  final VoidCallback onSendFolder;
  final FileCategory? selectedCategory;
  final ValueChanged<FileCategory?> onSelectCategory;

  @override
  Widget build(BuildContext context) {
    final chips = <(String, FileCategory?)>[
      ('All Files', null),
      ('Images', FileCategory.image),
      ('Videos', FileCategory.video),
      ('Documents', FileCategory.document),
      ('Audio', FileCategory.audio),
    ];

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.primary.withValues(alpha: 0.45),
          width: 1.5,
        ),
      ),
      child: Column(
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: BoxDecoration(
              color: AppColors.primaryLight,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.cloud_upload_outlined,
              size: 30,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Drop files here to send to your phone',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Fast peer-to-peer transfer over local Wi-Fi — no internet needed',
            style: TextStyle(fontSize: 13, color: AppColors.textSecondary),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 12,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              ElevatedButton.icon(
                onPressed: onSendFiles,
                icon: const Icon(Icons.attach_file_rounded, size: 18),
                label: const Text('Send Files'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.dark,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              OutlinedButton.icon(
                onPressed: onSendFolder,
                icon: const Icon(Icons.folder_open_rounded, size: 18),
                label: const Text('Send Folder'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.dark,
                  side: const BorderSide(color: AppColors.border),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 22,
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: chips.map((entry) {
              final isSelected = selectedCategory == entry.$2;
              return ChoiceChip(
                label: Text(entry.$1),
                selected: isSelected,
                onSelected: (_) => onSelectCategory(entry.$2),
                selectedColor: AppColors.primaryLight,
                backgroundColor: AppColors.background,
                side: BorderSide(
                  color: isSelected ? AppColors.primary : AppColors.border,
                ),
                labelStyle: TextStyle(
                  fontSize: 12.5,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                  color:
                      isSelected ? AppColors.primary : AppColors.textSecondary,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}
