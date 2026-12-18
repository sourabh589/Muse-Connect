import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';

class ScreenMirroringPage extends StatefulWidget {
  const ScreenMirroringPage({super.key});

  @override
  State<ScreenMirroringPage> createState() => _ScreenMirroringPageState();
}

class _ScreenMirroringPageState extends State<ScreenMirroringPage> {
  bool _isMirroring = false;
  bool _isMuted = false;
  bool _isLandscape = false;
  String _resolution = '1080p';
  int _fps = 60;

  @override
  Widget build(BuildContext context) {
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
                  'Screen Mirroring',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  'View and control your phone screen on Windows over local Wi-Fi.',
                  style: TextStyle(
                    fontSize: 13.5,
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: 20),
                _StatusBar(
                  isMirroring: _isMirroring,
                  resolution: _resolution,
                  fps: _fps,
                  onToggle: () => setState(() => _isMirroring = !_isMirroring),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    children: [
                      AnimatedContainer(
                        duration: const Duration(milliseconds: 220),
                        width: _isLandscape ? 520 : 260,
                        height: _isLandscape ? 280 : 460,
                        decoration: BoxDecoration(
                          color: _isMirroring
                              ? AppColors.dark
                              : AppColors.surfaceMuted,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: _isMirroring
                                ? AppColors.primary
                                : AppColors.border,
                            width: 2,
                          ),
                        ),
                        child: Center(
                          child: _isMirroring
                              ? Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Icon(
                                      Icons.cast_connected_rounded,
                                      size: 46,
                                      color: AppColors.primary,
                                    ),
                                    const SizedBox(height: 12),
                                    const Text(
                                      'Mirroring Active',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      '$_resolution • $_fps FPS${_isMuted ? " • Muted" : ""}',
                                      style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 12.5,
                                      ),
                                    ),
                                  ],
                                )
                              : const Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.phone_android_rounded,
                                      size: 48,
                                      color: AppColors.textSecondary,
                                    ),
                                    SizedBox(height: 12),
                                    Text(
                                      'Ready to mirror',
                                      style: TextStyle(
                                        color: AppColors.textPrimary,
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    SizedBox(height: 4),
                                    Text(
                                      'Click "Start Mirroring" to begin',
                                      style: TextStyle(
                                        color: AppColors.textSecondary,
                                        fontSize: 12.5,
                                      ),
                                    ),
                                  ],
                                ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        alignment: WrapAlignment.center,
                        children: [
                          _ControlChip(
                            icon: _isLandscape
                                ? Icons.stay_current_portrait_rounded
                                : Icons.stay_current_landscape_rounded,
                            label: _isLandscape ? 'Portrait' : 'Landscape',
                            onTap: () =>
                                setState(() => _isLandscape = !_isLandscape),
                          ),
                          _ControlChip(
                            icon: _isMuted
                                ? Icons.volume_off_rounded
                                : Icons.volume_up_rounded,
                            label: _isMuted ? 'Unmute' : 'Mute',
                            onTap: () => setState(() => _isMuted = !_isMuted),
                          ),
                          _ControlChip(
                            icon: Icons.camera_alt_outlined,
                            label: 'Screenshot',
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text('Screenshot saved to Pictures'),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 18),
                _QualityCard(
                  resolution: _resolution,
                  fps: _fps,
                  onResolutionChanged: (val) =>
                      setState(() => _resolution = val),
                  onFpsChanged: (val) => setState(() => _fps = val),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StatusBar extends StatelessWidget {
  const _StatusBar({
    required this.isMirroring,
    required this.resolution,
    required this.fps,
    required this.onToggle,
  });

  final bool isMirroring;
  final String resolution;
  final int fps;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: (isMirroring ? AppColors.success : AppColors.warning)
                  .withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              isMirroring
                  ? Icons.cast_connected_rounded
                  : Icons.cast_rounded,
              color: isMirroring ? AppColors.success : AppColors.warning,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isMirroring
                      ? 'Streaming live ($resolution • $fps FPS)'
                      : 'Stream stopped',
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 2),
                const Text(
                  'Low-latency local Wi-Fi display',
                  style: TextStyle(
                    fontSize: 12.5,
                    color: AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton.icon(
            onPressed: onToggle,
            icon: Icon(
              isMirroring ? Icons.stop_rounded : Icons.play_arrow_rounded,
              size: 20,
            ),
            label: Text(isMirroring ? 'Stop Mirroring' : 'Start Mirroring'),
            style: ElevatedButton.styleFrom(
              backgroundColor:
                  isMirroring ? AppColors.error : AppColors.dark,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ControlChip extends StatelessWidget {
  const _ControlChip({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return OutlinedButton.icon(
      onPressed: onTap,
      icon: Icon(icon, size: 18),
      label: Text(label),
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.dark,
        side: const BorderSide(color: AppColors.border),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    );
  }
}

class _QualityCard extends StatelessWidget {
  const _QualityCard({
    required this.resolution,
    required this.fps,
    required this.onResolutionChanged,
    required this.onFpsChanged,
  });

  final String resolution;
  final int fps;
  final ValueChanged<String> onResolutionChanged;
  final ValueChanged<int> onFpsChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),
      child: Wrap(
        spacing: 28,
        runSpacing: 16,
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Resolution:',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 10),
              for (final res in ['Auto', '720p', '1080p'])
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    label: Text(res),
                    selected: resolution == res,
                    onSelected: (_) => onResolutionChanged(res),
                    selectedColor: AppColors.primaryLight,
                    backgroundColor: AppColors.background,
                    side: BorderSide(
                      color: resolution == res
                          ? AppColors.primary
                          : AppColors.border,
                    ),
                  ),
                ),
            ],
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Frame Rate:',
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                ),
              ),
              const SizedBox(width: 10),
              for (final rate in [30, 60])
                Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    label: Text('$rate FPS'),
                    selected: fps == rate,
                    onSelected: (_) => onFpsChanged(rate),
                    selectedColor: AppColors.primaryLight,
                    backgroundColor: AppColors.background,
                    side: BorderSide(
                      color: fps == rate
                          ? AppColors.primary
                          : AppColors.border,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
