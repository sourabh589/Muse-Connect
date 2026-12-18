import 'package:flutter/material.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/transfer_item.dart';
import '../file_sharing_controller.dart';

class TransferHistorySection extends StatelessWidget {
  const TransferHistorySection({
    super.key,
    required this.filter,
    required this.onFilterChanged,
    required this.items,
    required this.onRemove,
  });

  final HistoryFilter filter;
  final ValueChanged<HistoryFilter> onFilterChanged;
  final List<TransferItem> items;
  final ValueChanged<String> onRemove;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Transfer History',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              _SegmentedFilter(
                filter: filter,
                onChanged: onFilterChanged,
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (items.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: Text(
                  'No transfers in this filter yet.',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 13.5,
                  ),
                ),
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: items.length,
              separatorBuilder: (_, __) => const Divider(
                color: AppColors.border,
                height: 1,
              ),
              itemBuilder: (context, index) {
                final item = items[index];
                final isSent = item.direction == TransferDirection.sent;
                return ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 4,
                    vertical: 4,
                  ),
                  leading: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: isSent
                          ? AppColors.primaryLight
                          : AppColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(
                      isSent
                          ? Icons.north_east_rounded
                          : Icons.south_west_rounded,
                      size: 18,
                      color: isSent ? AppColors.primary : AppColors.success,
                    ),
                  ),
                  title: Text(
                    item.fileName,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  subtitle: Text(
                    '${item.formattedSize} • ${isSent ? "Sent" : "Received"}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  trailing: IconButton(
                    tooltip: 'Remove from history',
                    onPressed: () => onRemove(item.id),
                    icon: const Icon(
                      Icons.delete_outline_rounded,
                      size: 20,
                      color: AppColors.textSecondary,
                    ),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }
}

class _SegmentedFilter extends StatelessWidget {
  const _SegmentedFilter({
    required this.filter,
    required this.onChanged,
  });

  final HistoryFilter filter;
  final ValueChanged<HistoryFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget tab(String label, HistoryFilter value) {
      final selected = filter == value;
      return InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => onChanged(value),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: selected ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: selected ? Border.all(color: AppColors.primary) : null,
          ),
          child: Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
              color: selected ? AppColors.textPrimary : AppColors.textSecondary,
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(3),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          tab('All', HistoryFilter.all),
          tab('Sent', HistoryFilter.sent),
          tab('Received', HistoryFilter.received),
        ],
      ),
    );
  }
}
