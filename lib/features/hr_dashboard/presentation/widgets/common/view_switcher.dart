import 'package:flutter/material.dart';
import 'package:orbit/core/animations/state/app_animated_switcher.dart';

/// Cross-fades between the views of a card; [viewKey] changes with the
/// selection so the switch animates and the old view is disposed.
class ViewSwitcher extends StatelessWidget {
  const ViewSwitcher({super.key, required this.viewKey, required this.child});

  final Object viewKey;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AppAnimatedSwitcher(
      child: KeyedSubtree(key: ValueKey(viewKey), child: child),
    );
  }
}
