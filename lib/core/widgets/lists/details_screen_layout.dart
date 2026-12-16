import 'package:flutter/material.dart';

import 'package:orbit/core/responsive/responsive.dart';

/// Frame of a details screen: app bar and a body centered with a maximum
/// width on large screens. The body decides its own scrolling.
class DetailsScreenLayout extends StatelessWidget {
  const DetailsScreenLayout({
    required this.title,
    required this.child,
    super.key,
  });

  final String title;
  final Widget child;

  static const double _maxContentWidth = 720;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: SafeArea(
        child: Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.width(_maxContentWidth),
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
