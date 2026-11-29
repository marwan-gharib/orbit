import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';

/// Placeholder bar for one line of text, sized from the text style it stands
/// in for: same line height at any font scale, so a skeleton row and the real
/// row it becomes have the same height. Place it where a bounded width is
/// available (inside `Expanded`, `Flexible` or a sized box).
class SkeletonText extends StatelessWidget {
  const SkeletonText({
    required this.style,
    this.widthFactor = 1,
    this.fixedWidth,
    this.alignment = AlignmentDirectional.centerStart,
    super.key,
  }) : assert(widthFactor > 0 && widthFactor <= 1);

  /// The style of the text this bar replaces.
  final TextStyle style;

  /// Fraction of the available width the bar fills.
  final double widthFactor;

  /// A width that wins over [widthFactor] (for text of a known size).
  final double? fixedWidth;

  /// Where the bar sits in the row (center it for centered text).
  final AlignmentGeometry alignment;

  static const double _barToLineRatio = 0.7;
  static const double _fallbackWidth = 96;
  static const double _fallbackFontSize = 14;
  static const double _defaultLineHeight = 1.2;

  /// Height of one line of text in [style] at the current font scale.
  static double lineHeight(BuildContext context, TextStyle style) {
    final fontSize = style.fontSize ?? Responsive.font(_fallbackFontSize);
    return MediaQuery.textScalerOf(context).scale(fontSize) *
        (style.height ?? _defaultLineHeight);
  }

  @override
  Widget build(BuildContext context) {
    final fontSize = style.fontSize ?? Responsive.font(_fallbackFontSize);
    final lineBox =
        MediaQuery.textScalerOf(context).scale(fontSize) *
        (style.height ?? _defaultLineHeight);

    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth.isFinite
            ? constraints.maxWidth
            : Responsive.width(_fallbackWidth);
        return SizedBox(
          height: lineBox,
          child: Align(
            alignment: alignment,
            child: ShimmerBox.textLine(
              width: fixedWidth ?? available * widthFactor,
              height: lineBox * _barToLineRatio,
            ),
          ),
        );
      },
    );
  }
}
