import 'package:flutter/material.dart';

class Responsive extends StatelessWidget {
  final Widget mobile;
  final Widget? tablet;
  final Widget desktop;

  const Responsive({
    super.key,
    required this.mobile,
    this.tablet,
    required this.desktop,
  });

  static bool isMobile(BuildContext context) =>
      MediaQuery.of(context).size.width < 650;

  static bool isTablet(BuildContext context) =>
      MediaQuery.of(context).size.width >= 650 &&
          MediaQuery.of(context).size.width < 1100;

  static bool isDesktop(BuildContext context) =>
      MediaQuery.of(context).size.width >= 1100;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    if (size.width >= 1100) {
      return desktop;
    } else if (size.width >= 650) {
      return tablet ?? desktop;
    } else {
      return mobile;
    }
  }
}

class ResponsiveText {
  static double titleSize(BuildContext context) {
    if (Responsive.isMobile(context)) return 32;
    if (Responsive.isTablet(context)) return 48;
    return 64;
  }

  static double subtitleSize(BuildContext context) {
    if (Responsive.isMobile(context)) return 18;
    if (Responsive.isTablet(context)) return 22;
    return 28;
  }

  static double bodySize(BuildContext context) {
    if (Responsive.isMobile(context)) return 14;
    if (Responsive.isTablet(context)) return 16;
    return 18;
  }
}
