import 'package:flutter/material.dart';

class ResponsiveBreakpoints {
  static const double medium = 600;
  static const double expanded = 840;
}

class ResponsiveLayout {
  static bool isCompact(BuildContext context) =>
      MediaQuery.sizeOf(context).width < ResponsiveBreakpoints.medium;

  static bool isMedium(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return width >= ResponsiveBreakpoints.medium &&
        width < ResponsiveBreakpoints.expanded;
  }

  static bool isExpanded(BuildContext context) =>
      MediaQuery.sizeOf(context).width >= ResponsiveBreakpoints.expanded;

  static int gridColumns(double width) {
    if (width >= ResponsiveBreakpoints.expanded) return 3;
    if (width >= ResponsiveBreakpoints.medium) return 2;
    return 1;
  }

  static double horizontalPadding(double width) {
    if (width >= ResponsiveBreakpoints.expanded) return 32;
    if (width >= ResponsiveBreakpoints.medium) return 24;
    return 16;
  }
}

class ResponsiveContainer extends StatelessWidget {
  final Widget child;
  final double maxWidth;

  const ResponsiveContainer({
    super.key,
    required this.child,
    this.maxWidth = 1200,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final padding = ResponsiveLayout.horizontalPadding(constraints.maxWidth);
        return Center(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: maxWidth),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: padding),
              child: child,
            ),
          ),
        );
      },
    );
  }
}
