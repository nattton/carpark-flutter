import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class AppLoading {
  const new _();

  static final ValueNotifier<({bool isVisible, String? status})> _state =
      ValueNotifier((isVisible: false, status: null));

  static void show({String? status}) {
    _state.value = (isVisible: true, status: status);
  }

  static void dismiss() {
    _state.value = (isVisible: false, status: null);
  }

  static TransitionBuilder init({TransitionBuilder? builder}) {
    return (BuildContext context, Widget? child) {
      final builtChild = builder != null ? builder(context, child) : child;
      return _AppLoadingOverlay(child: builtChild ?? const SizedBox.shrink());
    };
  }
}

class _AppLoadingOverlay extends StatelessWidget {
  const new({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        child,
        ValueListenableBuilder<({bool isVisible, String? status})>(
          valueListenable: AppLoading._state,
          builder: (context, value, _) {
            if (!value.isVisible) {
              return const SizedBox.shrink();
            }
            return ColoredBox(
              color: Colors.black54,
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 20,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black87,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const CustomLoadingIndicator(),
                      if (value.status != null && value.status!.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        DefaultTextStyle(
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14,
                          ),
                          child: Text(value.status!),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ],
    );
  }
}

class CustomLoadingIndicator extends StatefulWidget {
  const new({
    this.color = Colors.white,
    this.size = 48,
    super.key,
  });

  final Color color;
  final double size;

  @override
  State<CustomLoadingIndicator> createState() => _CustomLoadingIndicatorState();
}

class _CustomLoadingIndicatorState extends State<CustomLoadingIndicator>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    _controller.repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: widget.size,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, _) {
          return CustomPaint(
            painter: _FadingCirclePainter(
              progress: _controller.value,
              color: widget.color,
            ),
          );
        },
      ),
    );
  }
}

class _FadingCirclePainter extends CustomPainter {
  const new({
    required this.progress,
    required this.color,
  });

  final double progress;
  final Color color;

  static const int _dotCount = 12;

  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide * 0.38;
    final dotRadius = size.shortestSide * 0.085;

    for (var i = 0; i < _dotCount; i++) {
      final angle = (2 * math.pi * i) / _dotCount - math.pi / 2;
      final dotOffset = Offset(
        center.dx + radius * math.cos(angle),
        center.dy + radius * math.sin(angle),
      );

      final phase = (progress - i / _dotCount) % 1.0;
      final opacity = (1.0 - phase).clamp(0.15, 1.0);

      final paint = Paint()
        ..color = color.withValues(alpha: opacity)
        ..style = PaintingStyle.fill;

      canvas.drawCircle(dotOffset, dotRadius, paint);
    }
  }

  @override
  bool shouldRepaint(_FadingCirclePainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}
