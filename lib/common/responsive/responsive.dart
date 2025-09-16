import 'package:flutter/material.dart';

class ResponsiveView extends StatelessWidget {
  final Widget mobile;
  final Widget tablet;
  const ResponsiveView({
    super.key,
    required this.mobile,
    required this.tablet,
  });

  static bool isMobileView(BuildContext context) =>
      MediaQuery.of(context).size.width < 600;

  static bool isTabletView(BuildContext context) =>
      MediaQuery.of(context).size.width >= 600 &&
          MediaQuery.of(context).size.width < 1024;

  @override
  Widget build(BuildContext context) {
    if (isMobileView(context)) {
      return mobile;
    }  else {
      return tablet;
    }
  }
}
