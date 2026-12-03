import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class OnboardingBottomControls extends StatelessWidget {
  final int currentIndex;
  final int totalCount;
  final VoidCallback onNext;

  const OnboardingBottomControls({
    super.key,
    required this.currentIndex,
    required this.totalCount,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    final bool isLastPage = currentIndex == totalCount - 1;
    final double btnSize = context.w(56).clamp(48.0, 64.0);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: List.generate(
            totalCount,
                (index) {
              final bool isActive = index == currentIndex;
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutCubic,
                margin: EdgeInsets.only(right: context.w(8)),
                height: context.h(8).clamp(6.0, 10.0),
                width: isActive ? context.w(26) : context.w(8),
                decoration: BoxDecoration(
                  color: isActive
                      ? const Color(0xFF388BF2)
                      : const Color(0xFFD6E0EB),
                  borderRadius: BorderRadius.circular(8),
                ),
              );
            },
          ),
        ),
        GestureDetector(
          onTap: onNext,
          child: Container(
            width: btnSize,
            height: btnSize,
            decoration: BoxDecoration(
              color: const Color(0xFF0A1220),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0A1220).withValues(alpha: 0.22),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Icon(
                isLastPage ? Icons.check_rounded : Icons.arrow_forward_rounded,
                key: ValueKey<bool>(isLastPage),
                color: Colors.white,
                size: context.w(23).clamp(20.0, 27.0),
              ),
            ),
          ),
        ),
      ],
    );
  }
}