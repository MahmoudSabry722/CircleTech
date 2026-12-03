import 'dart:ui' as ui;
import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'onboarding_tilted_card_frame.dart';

class ConnectSyncCardContent extends StatefulWidget {
  const ConnectSyncCardContent({super.key});

  @override
  State<ConnectSyncCardContent> createState() => _ConnectSyncCardContentState();
}

class _ConnectSyncCardContentState extends State<ConnectSyncCardContent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _drawAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2600),
    )..repeat(reverse: true);

    _drawAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return OnboardingTiltedCardFrame(
      topIcon: Icon(
        Icons.edit_outlined,
        color: Colors.white,
        size: context.w(21),
      ),
      badgeIcon: Icons.edit_outlined,
      badgeText: 'Live · 12ms',
      content: Padding(
        padding: EdgeInsets.only(top: context.w(16)),
        child: AnimatedBuilder(
          animation: _drawAnimation,
          builder: (context, _) {
            return CustomPaint(
              size: Size.infinite,
              painter: _LiveWaveSyncPainter(progress: _drawAnimation.value),
            );
          },
        ),
      ),
    );
  }
}

class _LiveWaveSyncPainter extends CustomPainter {
  final double progress;

  _LiveWaveSyncPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final dotPaint = Paint()
      ..color = const Color(0xFFCBD5E1)
      ..style = PaintingStyle.fill;

    const int cols = 12;
    const int rows = 8;
    final double dx = size.width / (cols - 1);
    final double dy = (size.height * 0.78) / (rows - 1);

    for (int i = 0; i < cols; i++) {
      for (int j = 0; j < rows; j++) {
        canvas.drawCircle(Offset(i * dx, 12 + j * dy), 1.2, dotPaint);
      }
    }

    final fullPath = Path();
    final double startY = size.height * 0.48;
    final double waveAmp = size.height * 0.28;

    fullPath.moveTo(4, startY);
    fullPath.cubicTo(
      size.width * 0.16,
      startY - waveAmp,
      size.width * 0.30,
      startY - waveAmp,
      size.width * 0.42,
      startY,
    );
    fullPath.cubicTo(
      size.width * 0.54,
      startY + waveAmp,
      size.width * 0.66,
      startY + waveAmp,
      size.width * 0.76,
      startY - (waveAmp * 0.2),
    );
    fullPath.cubicTo(
      size.width * 0.84,
      startY - (waveAmp * 0.9),
      size.width * 0.92,
      startY - (waveAmp * 0.38),
      size.width * 0.96,
      startY + (waveAmp * 0.14),
    );

    final ui.PathMetrics pathMetrics = fullPath.computeMetrics();
    final ui.PathMetric metric = pathMetrics.first;
    final double currentLength = metric.length * (0.25 + (progress * 0.75));
    final Path activePath = metric.extractPath(0, currentLength);

    final strokePaint = Paint()
      ..color = const Color(0xFF388BF2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.0
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(activePath, strokePaint);

    final ui.Tangent? tangent = metric.getTangentForOffset(currentLength);
    if (tangent != null) {
      final Offset tipPos = tangent.position;

      canvas.drawCircle(
        tipPos,
        5,
        Paint()..color = Colors.white,
      );
      canvas.drawCircle(
        tipPos,
        4,
        Paint()
          ..color = const Color(0xFF388BF2)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.2,
      );

      final int coordX = (120 + (tipPos.dx * 0.8)).toInt();
      final int coordY = (80 + (tipPos.dy * 0.6)).toInt();

      final textSpan = TextSpan(
        text: 'x $coordX · y $coordY',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 8.5,
          fontWeight: FontWeight.w600,
        ),
      );
      final textPainter = TextPainter(
        text: textSpan,
        textDirection: TextDirection.ltr,
      )..layout();

      final double pillWidth = textPainter.width + 14;
      const double pillHeight = 20;
      final double pillLeft =
      (tipPos.dx + 8).clamp(0.0, size.width - pillWidth);
      final double pillTop =
      (tipPos.dy - 14).clamp(0.0, size.height - pillHeight);

      final RRect pillRect = RRect.fromRectAndRadius(
        Rect.fromLTWH(pillLeft, pillTop, pillWidth, pillHeight),
        const Radius.circular(6),
      );

      canvas.drawRRect(
        pillRect,
        Paint()..color = const Color(0xFF0A1220),
      );

      textPainter.paint(
        canvas,
        Offset(pillLeft + 7, pillTop + (pillHeight - textPainter.height) / 2),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _LiveWaveSyncPainter oldDelegate) =>
      oldDelegate.progress != progress;
}