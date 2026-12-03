import 'package:flutter/material.dart';

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  double get screenHeight => MediaQuery.sizeOf(this).height;

  double w(double width) => (width / 375.0) * screenWidth;

  double h(double height) => (height / 812.0) * screenHeight;

  double sp(double fontSize) {
    final scale = (screenWidth / 375.0).clamp(0.85, 1.15);
    return fontSize * scale;
  }

  bool get isSmallPhone => screenWidth < 360;
}