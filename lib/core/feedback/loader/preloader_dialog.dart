import 'package:flutter/material.dart';
import 'package:wayaquick/gen/assets.gen.dart';
import 'package:wayaquick/tooling/preview/app_preview.dart';

class PreloaderDialog extends StatefulWidget {
  @AppPreview(name: 'PreloaderDialog')
  const PreloaderDialog({super.key});

  @override
  State<PreloaderDialog> createState() => _PreloaderDialogState();
}

class _PreloaderDialogState extends State<PreloaderDialog>
    with SingleTickerProviderStateMixin {
  static const _iconHeight = 50.0;
  static const _cycleDuration = Duration(milliseconds: 1500);

  late final AnimationController _controller;
  late final Animation<double> _secondProgress;
  late final Animation<double> _thirdProgress;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: _cycleDuration,
    )..repeat();

    _secondProgress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(1 / 3, 2 / 3, curve: Curves.easeInOut),
    );

    _thirdProgress = CurvedAnimation(
      parent: _controller,
      curve: const Interval(2 / 3, 1, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      elevation: 0,
      backgroundColor: Colors.transparent,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      child: Center(
        child: AnimatedBuilder(
          animation: _controller,
          builder: (_, _) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Assets.icons.preloader1.svg(height: _iconHeight),

                Transform.translate(
                  offset: const Offset(-5, 0),
                  child: _AnimatedPreloaderItem(
                    progress: _secondProgress.value,
                    child: Assets.icons.preloader2.svg(height: _iconHeight),
                  ),
                ),

                Transform.translate(
                  offset: const Offset(-10, 0),
                  child: _AnimatedPreloaderItem(
                    progress: _thirdProgress.value,
                    child: Assets.icons.preloader3.svg(height: _iconHeight),
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _AnimatedPreloaderItem extends StatelessWidget {
  const _AnimatedPreloaderItem({
    required this.progress,
    required this.child,
  });

  final double progress;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final value = progress.clamp(0.0, 1.0);

    return ClipRect(
      child: Align(
        alignment: Alignment.centerLeft,
        widthFactor: value,
        child: Opacity(
          opacity: value,
          child: child,
        ),
      ),
    );
  }
}