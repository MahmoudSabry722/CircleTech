import 'package:circle_tech/core/utils/responsive.dart';
import 'package:flutter/material.dart';

class HadPenLogoIcon extends StatelessWidget {
  const HadPenLogoIcon({super.key});

  @override
  Widget build(BuildContext context) {
    final double scale = (context.w(22) / 22.0).clamp(0.85, 1.25);

    return Transform.rotate(
      angle: 0.25,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          _buildBar(
            scale: scale,
            height: 12 * scale,
            color: const Color(0xFF4A90E2),
          ),
          SizedBox(width: 4 * scale),
          _buildBar(
            scale: scale,
            height: 22 * scale,
            color: const Color(0xFF5CA0F2),
          ),
          SizedBox(width: 4 * scale),
          _buildBar(
            scale: scale,
            height: 16 * scale,
            color: const Color(0xFF3B7DDD),
          ),
        ],
      ),
    );
  }

  Widget _buildBar({
    required double scale,
    required double height,
    required Color color,
  }) {
    return Container(
      width: 4.5 * scale,
      height: height,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}