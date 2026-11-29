import 'package:flutter/material.dart';

/// Centers [child] and lets it scroll when it is taller than the space (a
/// small screen, a large font, the keyboard), so a state view such as an empty
/// or error message can never overflow.
class ScrollableCenter extends StatelessWidget {
  const ScrollableCenter({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => SingleChildScrollView(
      primary: false,
      child: ConstrainedBox(
        constraints: BoxConstraints(minHeight: constraints.maxHeight),
        child: Center(child: child),
      ),
    ),
  );
}
