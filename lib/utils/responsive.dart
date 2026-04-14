import 'package:flutter/material.dart';

/// Breakpoints
/// mobile  : width < 600
/// tablet  : 600 <= width < 1024
/// desktop : width >= 1024

enum ScreenSize { mobile, tablet, desktop }

class Responsive {
  static ScreenSize of(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    if (w >= 1024) return ScreenSize.desktop;
    if (w >= 600) return ScreenSize.tablet;
    return ScreenSize.mobile;
  }

  static bool isMobile(BuildContext context) =>
      of(context) == ScreenSize.mobile;
  static bool isTablet(BuildContext context) =>
      of(context) == ScreenSize.tablet;
  static bool isDesktop(BuildContext context) =>
      of(context) == ScreenSize.desktop;
  static bool isWide(BuildContext context) =>
      of(context) != ScreenSize.mobile;

  /// Horizontal content padding
  static double hPad(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    if (w >= 1024) return (w - 1100) / 2; // center-clamp at 1100px
    if (w >= 600) return 32;
    return 20;
  }

  /// Grid column count
  static int gridCols(BuildContext context) {
    switch (of(context)) {
      case ScreenSize.desktop:
        return 4;
      case ScreenSize.tablet:
        return 3;
      case ScreenSize.mobile:
        return 2;
    }
  }

  /// Max content width (for centering on large screens)
  static double maxWidth(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    return w >= 1024 ? 1100 : double.infinity;
  }
}

/// Centers and constrains content on large screens
class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;

  const ResponsiveContainer({super.key, required this.child, this.padding});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.of(context).size.width;
    final hPad = Responsive.hPad(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1100),
        child: Padding(
          padding: padding ??
              EdgeInsets.symmetric(horizontal: w >= 1024 ? 0 : hPad),
          child: child,
        ),
      ),
    );
  }
}
