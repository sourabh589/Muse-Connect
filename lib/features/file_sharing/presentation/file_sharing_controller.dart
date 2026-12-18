import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../domain/transfer_item.dart';
import 'dart:io';
import 'package:file_picker/file_picker.dart';

enum HistoryFilter { all, sent, received }

class FileSharingState {
  const FileSharingState({
    required this.isConnected,
    required this.deviceName,
    required this.activeQueue,
    required this.history,
    this.historyFilter = HistoryFilter.all,
    this.selectedCategory,
  });

  final bool isConnected;
  final String deviceName;
  final List<TransferItem> activeQueue;
  final List<TransferItem> history;
  final HistoryFilter historyFilter;
  final FileCategory? selectedCategory;

  List<TransferItem> get filteredHistory {
    return history.where((item) {
      if (historyFilter == HistoryFilter.sent &&
          item.direction != TransferDirection.sent) {
        return false;
      }
      if (historyFilter == HistoryFilter.received &&
          item.direction != TransferDirection.received) {
        return false;
      }
      if (selectedCategory != null && item.category != selectedCategory) {
        return false;
      }
      return true;
    }).toList();
  }

  FileSharingState copyWith({
    bool? isConnected,
    String? deviceName,
    List<TransferItem>? activeQueue,
    List<TransferItem>? history,
    HistoryFilter? historyFilter,
    FileCategory? selectedCategory,
    bool clearCategory = false,
  }) {
    return FileSharingState(
      isConnected: isConnected ?? this.isConnected,
      deviceName: deviceName ?? this.deviceName,
      activeQueue: activeQueue ?? this.activeQueue,
      history: history ?? this.history,
      historyFilter: historyFilter ?? this.historyFilter,
      selectedCategory:
          clearCategory ? null : (selectedCategory ?? this.selectedCategory),
    );
  }
}

class FileSharingController extends StateNotifier<FileSharingState> {
  FileSharingController()
      : super(
          FileSharingState(
            isConnected: true,
            deviceName: 'Vivo V70 (Local Wi-Fi)',
            activeQueue: [
              TransferItem(
                id: 'q1',
                fileName: 'muse_demo_reel_4k.mp4',
                fileSizeBytes: 148 * 1024 * 1024,
                direction: TransferDirection.sent,
                status: TransferStatus.transferring,
                category: FileCategory.video,
                timestamp: DateTime.now(),
                progress: 0.62,
                speedLabel: '18.4 MB/s',
              ),
              TransferItem(
                id: 'q2',
                fileName: 'album_cover_master.png',
                fileSizeBytes: 8400 * 1024,
                direction: TransferDirection.received,
                status: TransferStatus.paused,
                category: FileCategory.image,
                timestamp: DateTime.now(),
                progress: 0.35,
                speedLabel: 'Paused',
              ),
            ],
            history: [
              TransferItem(
                id: 'h1',
                fileName: 'invoice_march_2026.pdf',
                fileSizeBytes: 1240 * 1024,
                direction: TransferDirection.sent,
                status: TransferStatus.completed,
                category: FileCategory.document,
                timestamp: DateTime.now().subtract(const Duration(minutes: 18)),
                progress: 1.0,
              ),
              TransferItem(
                id: 'h2',
                fileName: 'night_sky_astro.jpg',
                fileSizeBytes: 6200 * 1024,
                direction: TransferDirection.received,
                status: TransferStatus.completed,
                category: FileCategory.image,
                timestamp: DateTime.now().subtract(const Duration(hours: 2)),
                progress: 1.0,
              ),
              TransferItem(
                id: 'h3',
                fileName: 'tum_ho_final_mix.wav',
                fileSizeBytes: 42 * 1024 * 1024,
                direction: TransferDirection.sent,
                status: TransferStatus.completed,
                category: FileCategory.audio,
                timestamp: DateTime.now().subtract(const Duration(days: 1)),
                progress: 1.0,
              ),
            ],
          ),
        );

  void toggleConnection() {
    state = state.copyWith(isConnected: !state.isConnected);
  }

  void setHistoryFilter(HistoryFilter filter) {
    state = state.copyWith(historyFilter: filter);
  }

  void setCategoryFilter(FileCategory? category) {
    if (category == null) {
      state = state.copyWith(clearCategory: true);
    } else {
      state = state.copyWith(selectedCategory: category);
    }
  }

  void togglePause(String id) {
    final updated = state.activeQueue.map((item) {
      if (item.id != id) return item;
      final isPaused = item.status == TransferStatus.paused;
      return item.copyWith(
        status: isPaused ? TransferStatus.transferring : TransferStatus.paused,
        speedLabel: isPaused ? '12.6 MB/s' : 'Paused',
      );
    }).toList();
    state = state.copyWith(activeQueue: updated);
  }

  void cancelTransfer(String id) {
    final updated = state.activeQueue.where((item) => item.id != id).toList();
    state = state.copyWith(activeQueue: updated);
  }

  void addMockSendFile() {
    final newItem = TransferItem(
      id: 'q_${DateTime.now().millisecondsSinceEpoch}',
      fileName: 'selected_file_${state.activeQueue.length + 1}.zip',
      fileSizeBytes: 24 * 1024 * 1024,
      direction: TransferDirection.sent,
      status: TransferStatus.transferring,
      category: FileCategory.other,
      timestamp: DateTime.now(),
      progress: 0.15,
      speedLabel: '14.2 MB/s',
    );
    state = state.copyWith(activeQueue: [newItem, ...state.activeQueue]);
  }

  FileCategory _detectCategory(String fileName) {
    final ext = fileName.toLowerCase().split('.').last;
    if (['jpg', 'jpeg', 'png', 'webp', 'gif', 'heic'].contains(ext)) {
      return FileCategory.image;
    }
    if (['mp4', 'mkv', 'mov', 'avi', 'webm'].contains(ext)) {
      return FileCategory.video;
    }
    if (['mp3', 'wav', 'aac', 'flac', 'm4a', 'ogg'].contains(ext)) {
      return FileCategory.audio;
    }
    if (['pdf', 'doc', 'docx', 'txt', 'xls', 'xlsx', 'ppt', 'pptx']
        .contains(ext)) {
      return FileCategory.document;
    }
    return FileCategory.other;
  }

  Future<void> pickAndSendFiles() async {
    final result = await FilePicker.pickFiles();
    if (result == null || result.isEmpty) return;

    final now = DateTime.now();
    final newItems = <TransferItem>[];
    for (var i = 0; i < result.length; i++) {
      final f = result[i];
      int fileSize = 0;
      if (f.path != null) {
        try {
          fileSize = await File(f.path!).length();
        } catch (_) {}
      }
      newItems.add(
        TransferItem(
          id: 'q_${now.millisecondsSinceEpoch}_$i',
          fileName: f.name,
          fileSizeBytes: fileSize,
          direction: TransferDirection.sent,
          status: TransferStatus.transferring,
          category: _detectCategory(f.name),
          timestamp: now,
          progress: 0.05,
          speedLabel: 'Queued...',
        ),
      );
    }
    state = state.copyWith(activeQueue: [...newItems, ...state.activeQueue]);
  }

  Future<void> pickAndSendFolder() async {
    final folderPath = await FilePicker.getDirectoryPath();
    if (folderPath == null) return;

    final dir = Directory(folderPath);
    final folderName = dir.uri.pathSegments.where((s) => s.isNotEmpty).last;
    int totalBytes = 0;
    try {
      await for (final entity in dir.list(recursive: true, followLinks: false)) {
        if (entity is File) {
          totalBytes += await entity.length();
        }
      }
    } catch (_) {}

    final newItem = TransferItem(
      id: 'q_${DateTime.now().millisecondsSinceEpoch}',
      fileName: '$folderName (Folder)',
      fileSizeBytes: totalBytes,
      direction: TransferDirection.sent,
      status: TransferStatus.transferring,
      category: FileCategory.other,
      timestamp: DateTime.now(),
      progress: 0.05,
      speedLabel: 'Queued...',
    );
    state = state.copyWith(activeQueue: [newItem, ...state.activeQueue]);
  }

  void removeHistoryItem(String id) {
    final updated = state.history.where((item) => item.id != id).toList();
    state = state.copyWith(history: updated);
  }
}

final fileSharingControllerProvider =
    StateNotifierProvider<FileSharingController, FileSharingState>(
  (ref) => FileSharingController(),
);
