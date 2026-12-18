import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../domain/gallery_item.dart';

enum GalleryFilter { all, photos, videos, screenshots }

class GalleryPage extends StatefulWidget {
  const GalleryPage({super.key});

  @override
  State<GalleryPage> createState() => _GalleryPageState();
}

class _GalleryPageState extends State<GalleryPage> {
  GalleryFilter _filter = GalleryFilter.all;
  String _searchQuery = '';

  final List<GalleryItem> _items = const [
    GalleryItem(
      id: 'g1',
      name: 'night_sky_astro.jpg',
      sizeLabel: '6.1 MB',
      dateLabel: 'Today',
      type: MediaType.photo,
    ),
    GalleryItem(
      id: 'g2',
      name: 'muse_demo_reel_4k.mp4',
      sizeLabel: '148 MB',
      dateLabel: 'Today',
      type: MediaType.video,
    ),
    GalleryItem(
      id: 'g3',
      name: 'app_ui_capture.png',
      sizeLabel: '1.8 MB',
      dateLabel: 'Yesterday',
      type: MediaType.screenshot,
    ),
    GalleryItem(
      id: 'g4',
      name: 'sunset_hilltop.jpg',
      sizeLabel: '4.4 MB',
      dateLabel: 'Yesterday',
      type: MediaType.photo,
    ),
    GalleryItem(
      id: 'g5',
      name: 'studio_walkthrough.mp4',
      sizeLabel: '62 MB',
      dateLabel: '15 Dec',
      type: MediaType.video,
    ),
    GalleryItem(
      id: 'g6',
      name: 'order_receipt.png',
      sizeLabel: '920 KB',
      dateLabel: '14 Dec',
      type: MediaType.screenshot,
    ),
  ];

  List<GalleryItem> get _filteredItems {
    return _items.where((item) {
      final matchesFilter = switch (_filter) {
        GalleryFilter.all => true,
        GalleryFilter.photos => item.type == MediaType.photo,
        GalleryFilter.videos => item.type == MediaType.video,
        GalleryFilter.screenshots => item.type == MediaType.screenshot,
      };
      final matchesSearch =
          item.name.toLowerCase().contains(_searchQuery.toLowerCase());
      return matchesFilter && matchesSearch;
    }).toList();
  }

  IconData _iconForType(MediaType type) => switch (type) {
        MediaType.photo => Icons.image_outlined,
        MediaType.video => Icons.play_circle_outline_rounded,
        MediaType.screenshot => Icons.screenshot_outlined,
      };

  void _showPreview(GalleryItem item) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: AppColors.surface,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(
          item.name,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: AppColors.textPrimary,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 320,
              height: 180,
              decoration: BoxDecoration(
                color: AppColors.surfaceMuted,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppColors.border),
              ),
              child: Icon(
                _iconForType(item.type),
                size: 52,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${item.sizeLabel} • ${item.dateLabel}',
              style: const TextStyle(
                fontSize: 13,
                color: AppColors.textSecondary,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Close',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          ElevatedButton.icon(
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Queued "${item.name}" for download')),
              );
            },
            icon: const Icon(Icons.download_rounded, size: 18),
            label: const Text('Save to PC'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.dark,
              foregroundColor: Colors.white,
              elevation: 0,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final items = _filteredItems;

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
                  'Gallery',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Browse photos, videos, and screenshots from your connected phone.',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                Wrap(
                  spacing: 12,
                  runSpacing: 12,
                  alignment: WrapAlignment.spaceBetween,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    _FilterBar(
                      filter: _filter,
                      onChanged: (value) => setState(() => _filter = value),
                    ),
                    SizedBox(
                      width: 240,
                      child: TextField(
                        onChanged: (v) => setState(() => _searchQuery = v),
                        decoration: InputDecoration(
                          hintText: 'Search media...',
                          prefixIcon: const Icon(Icons.search_rounded, size: 18),
                          filled: true,
                          fillColor: AppColors.surface,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 10,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                const BorderSide(color: AppColors.border),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide:
                                const BorderSide(color: AppColors.border),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                if (items.isEmpty)
                  Container(
                    padding: const EdgeInsets.all(40),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.border),
                    ),
                    child: const Center(
                      child: Text(
                        'No media items match your filter.',
                        style: TextStyle(color: AppColors.textSecondary),
                      ),
                    ),
                  )
                else
                  LayoutBuilder(
                    builder: (context, constraints) {
                      final cols = constraints.maxWidth >= 700
                          ? 3
                          : (constraints.maxWidth >= 460 ? 2 : 1);
                      return GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: items.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: cols,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 1.05,
                        ),
                        itemBuilder: (context, index) {
                          final item = items[index];
                          return _MediaCard(
                            item: item,
                            icon: _iconForType(item.type),
                            onTap: () => _showPreview(item),
                          );
                        },
                      );
                    },
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FilterBar extends StatelessWidget {
  const _FilterBar({required this.filter, required this.onChanged});

  final GalleryFilter filter;
  final ValueChanged<GalleryFilter> onChanged;

  @override
  Widget build(BuildContext context) {
    Widget tab(String label, GalleryFilter value) {
      final selected = filter == value;
      return InkWell(
        borderRadius: BorderRadius.circular(8),
        onTap: () => onChanged(value),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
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
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColors.surfaceMuted,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          tab('All', GalleryFilter.all),
          tab('Photos', GalleryFilter.photos),
          tab('Videos', GalleryFilter.videos),
          tab('Screenshots', GalleryFilter.screenshots),
        ],
      ),
    );
  }
}

class _MediaCard extends StatelessWidget {
  const _MediaCard({
    required this.item,
    required this.icon,
    required this.onTap,
  });

  final GalleryItem item;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceMuted,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 38, color: AppColors.primary),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                item.name,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                '${item.sizeLabel} • ${item.dateLabel}',
                style: const TextStyle(
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
