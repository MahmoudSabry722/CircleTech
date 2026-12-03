import 'dart:math' as math;
import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class SmartPenIllustration extends StatelessWidget {
  const SmartPenIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: context.w(270),
      height: context.w(270),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: context.w(36),
            bottom: context.w(22),
            child: Transform.rotate(
              angle: -math.pi / 5.5,
              child: CustomPaint(
                size: Size(context.w(74), context.w(114)),
                painter: _GlowingInkRingPainter(),
              ),
            ),
          ),
          Positioned(
            left: context.w(80),
            top: context.w(142),
            child: Transform.rotate(
              angle: -math.pi / 4,
              alignment: Alignment.centerLeft,
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipPath(
                    clipper: _PenTipClipper(),
                    child: Container(
                      width: context.w(25),
                      height: context.w(14.5),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0xFFB4C5D8),
                            Color(0xFF708299),
                            Color(0xFF4A5A70),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Container(
                    width: context.w(2),
                    height: context.w(14.5),
                    color: const Color(0xFF050A12),
                  ),
                  Container(
                    width: context.w(168),
                    height: context.w(18.5),
                    decoration: BoxDecoration(
                      borderRadius: const BorderRadius.horizontal(
                        right: Radius.circular(10),
                      ),
                      gradient: const LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF2B3E58),
                          Color(0xFF131F31),
                          Color(0xFF080E18),
                        ],
                        stops: [0.0, 0.45, 1.0],
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.65),
                          blurRadius: 14,
                          offset: const Offset(4, 10),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(left: context.w(17)),
                          child: Text(
                            'CircleTech',
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.45),
                              fontSize: context.sp(6),
                              fontWeight: FontWeight.w700,
                              letterSpacing: 1.5,
                            ),
                          ),
                        ),
                        Container(
                          margin: EdgeInsets.only(right: context.w(13)),
                          width: context.w(32),
                          height: context.w(3.5),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(4),
                            gradient: const LinearGradient(
                              colors: [
                                Color(0xFF2B7FFF),
                                Color(0xFF70B5FF),
                                Color(0xFF2B7FFF),
                              ],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF388BF2)
                                    .withValues(alpha: 0.9),
                                blurRadius: 6,
                                spreadRadius: 0.5,
                              ),
                              BoxShadow(
                                color: const Color(0xFF1E66D0)
                                    .withValues(alpha: 0.5),
                                blurRadius: 14,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowingInkRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset.zero & size;

    final outerGlowPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10.0
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12)
      ..shader = SweepGradient(
        startAngle: 0.0,
        endAngle: math.pi * 2,
        transform: const GradientRotation(-math.pi / 2),
        colors: [
          const Color(0xFF4CA2FF).withValues(alpha: 0.75),
          const Color(0xFF1E66D0).withValues(alpha: 0.15),
          const Color(0xFF1E66D0).withValues(alpha: 0.05),
          const Color(0xFF2E7CF6).withValues(alpha: 0.35),
          const Color(0xFF4CA2FF).withValues(alpha: 0.75),
        ],
        stops: const [0.0, 0.25, 0.55, 0.85, 1.0],
      ).createShader(rect);

    canvas.drawOval(rect, outerGlowPaint);

    final coreLinePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.2
      ..shader = SweepGradient(
        startAngle: 0.0,
        endAngle: math.pi * 2,
        transform: const GradientRotation(-math.pi / 2),
        colors: [
          const Color(0xFFD6ECFF),
          const Color(0xFF388BF2).withValues(alpha: 0.35),
          const Color(0xFF388BF2).withValues(alpha: 0.12),
          const Color(0xFF4CA2FF).withValues(alpha: 0.65),
          const Color(0xFFD6ECFF),
        ],
        stops: const [0.0, 0.22, 0.55, 0.82, 1.0],
      ).createShader(rect);

    canvas.drawOval(rect, coreLinePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PenTipClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, size.height / 2);
    path.lineTo(size.width, 0);
    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}