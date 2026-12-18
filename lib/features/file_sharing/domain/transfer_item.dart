enum TransferDirection { sent, received }

enum TransferStatus { queued, transferring, paused, completed, cancelled }

enum FileCategory { image, video, document, audio, other }

class TransferItem {
  const TransferItem({
    required this.id,
    required this.fileName,
    required this.fileSizeBytes,
    required this.direction,
    required this.status,
    required this.category,
    required this.timestamp,
    this.progress = 0.0,
    this.speedLabel = '',
  });

  final String id;
  final String fileName;
  final int fileSizeBytes;
  final TransferDirection direction;
  final TransferStatus status;
  final FileCategory category;
  final DateTime timestamp;
  final double progress;
  final String speedLabel;

  String get formattedSize {
    if (fileSizeBytes < 1024) return '$fileSizeBytes B';
    if (fileSizeBytes < 1024 * 1024) {
      return '${(fileSizeBytes / 1024).toStringAsFixed(1)} KB';
    }
    if (fileSizeBytes < 1024 * 1024 * 1024) {
      return '${(fileSizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
    }
    return '${(fileSizeBytes / (1024 * 1024 * 1024)).toStringAsFixed(2)} GB';
  }

  TransferItem copyWith({
    TransferStatus? status,
    double? progress,
    String? speedLabel,
  }) {
    return TransferItem(
      id: id,
      fileName: fileName,
      fileSizeBytes: fileSizeBytes,
      direction: direction,
      status: status ?? this.status,
      category: category,
      timestamp: timestamp,
      progress: progress ?? this.progress,
      speedLabel: speedLabel ?? this.speedLabel,
    );
  }
}
