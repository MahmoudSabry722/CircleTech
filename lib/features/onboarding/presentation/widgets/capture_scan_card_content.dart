import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';
import 'onboarding_tilted_card_frame.dart';

class CaptureScanCardContent extends StatefulWidget {
  const CaptureScanCardContent({super.key});

  @override
  State<CaptureScanCardContent> createState() => _CaptureScanCardContentState();
}

class _CaptureScanCardContentState extends State<CaptureScanCardContent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scanAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);

    _scanAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOutSine,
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
        Icons.document_scanner_outlined,
        color: Colors.white,
        size: context.w(21),
      ),
      badgeIcon: Icons.qr_code_scanner_rounded,
      badgeText: '98% accurate',
      content: LayoutBuilder(
        builder: (context, constraints) {
          return Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: context.w(20)),
                  Text(
                    'Human-centered design',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: context.sp(14.5),
                      fontWeight: FontWeight.w700,
                      color: const Color(0xFF0A1220),
                    ),
                  ),
                  SizedBox(height: context.w(14)),
                  Text(
                    'Empathy helps us understand real needs.',
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: context.sp(10.5),
                      fontFamily: 'serif',
                      color: const Color(0xFF5A6B82),
                    ),
                  ),
                  SizedBox(height: context.w(7)),
                  Divider(
                    color: Colors.grey.withValues(alpha: 0.18),
                    height: 1,
                  ),
                  SizedBox(height: context.w(16)),
                  Text(
                    'Observe · Define · Ideate',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: context.sp(10.5),
                      fontFamily: 'serif',
                      color: const Color(0xFF5A6B82),
                    ),
                  ),
                  SizedBox(height: context.w(7)),
                  Divider(
                    color: Colors.grey.withValues(alpha: 0.18),
                    height: 1,
                  ),
                ],
              ),
              AnimatedBuilder(
                animation: _scanAnimation,
                builder: (context, child) {
                  final double maxTravel =
                  (constraints.maxHeight - context.w(38))
                      .clamp(0.0, double.infinity);
                  final double topPosition =
                      context.w(16) + (_scanAnimation.value * maxTravel);
                  return Positioned(
                    top: topPosition,
                    left: 0,
                    right: 0,
                    child: child!,
                  );
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      height: context.w(18),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                            const Color(0xFF388BF2).withValues(alpha: 0.22),
                            const Color(0xFF388BF2).withValues(alpha: 0.0),
                          ],
                        ),
                      ),
                    ),
                    Container(
                      height: 2.2,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(2),
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF388BF2).withValues(alpha: 0.1),
                            const Color(0xFF2B7FFF),
                            const Color(0xFF388BF2).withValues(alpha: 0.1),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:
                            const Color(0xFF2B7FFF).withValues(alpha: 0.6),
                            blurRadius: 8,
                            spreadRadius: 1,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}