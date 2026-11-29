import 'package:flutter/material.dart';

import 'package:orbit/core/widgets/lists/skeleton_text.dart';

/// Text that always takes the height of [lines] lines (shorter text leaves
/// blank space, longer text is clipped with an ellipsis), so cards of a list
/// have one stable height and the skeleton can match it exactly.
class FixedLinesText extends StatelessWidget {
  const FixedLinesText(
    this.text, {
    required this.style,
    required this.lines,
    super.key,
  }) : assert(lines > 0);

  final String text;
  final TextStyle style;
  final int lines;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: SkeletonText.lineHeight(context, style) * lines,
    child: Align(
      alignment: AlignmentDirectional.topStart,
      child: Text(
        text,
        style: style,
        maxLines: lines,
        overflow: TextOverflow.ellipsis,
      ),
    ),
  );
}
