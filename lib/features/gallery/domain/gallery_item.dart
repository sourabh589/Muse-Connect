enum MediaType { photo, video, screenshot }

class GalleryItem {
  const GalleryItem({
    required this.id,
    required this.name,
    required this.sizeLabel,
    required this.dateLabel,
    required this.type,
  });

  final String id;
  final String name;
  final String sizeLabel;
  final String dateLabel;
  final MediaType type;
}
