import 'package:flutter/material.dart';

class Responsive {
  static bool isMobile(BuildContext context) => MediaQuery.of(context).size.width < 600;
  static bool isTablet(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return w >= 600 && w < 1024;
  }
  static bool isDesktop(BuildContext context) => MediaQuery.of(context).size.width >= 1024;

  static double cardWidth(BuildContext context) {
    if (isDesktop(context)) return 280;
    if (isTablet(context)) return 220;
    return 180; // mobile
  }

  static double trailerWidth(BuildContext context) {
    if (isDesktop(context)) return 260;
    if (isTablet(context)) return 220;
    return 190;
  }

  static double dayChipWidth(BuildContext context) {
    if (isDesktop(context)) return 90;
    if (isTablet(context)) return 80;
    return 70;
  }
}