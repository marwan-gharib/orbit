import 'package:flutter/widgets.dart';

import 'package:orbit/core/animations/animations.dart';

/// Entrance of one row of a [PagedListView].
///
/// The staggered entrance only suits the rows that appear together when the
/// list is first shown. A row that is built later because the user scrolled
/// to it must not wait for its stagger delay (it would stay invisible for up
/// to half a second), so once the list has been scrolled the row is shown
/// at once. The choice is made when the row is first built and never
/// changes, so a rebuild cannot swap the row's widget tree.
class PagedListRowEntrance extends StatefulWidget {
  const PagedListRowEntrance({
    required this.index,
    required this.child,
    super.key,
  });

  final int index;
  final Widget child;

  @override
  State<PagedListRowEntrance> createState() => _PagedListRowEntranceState();
}

class _PagedListRowEntranceState extends State<PagedListRowEntrance> {
  late final bool _animateEntrance = _isListAtStart();

  bool _isListAtStart() {
    final position = Scrollable.maybeOf(context)?.position;
    return position == null || !position.hasPixels || position.pixels <= 0;
  }

  @override
  Widget build(BuildContext context) => _animateEntrance
      ? StaggeredListItem(index: widget.index, child: widget.child)
      : widget.child;
}
