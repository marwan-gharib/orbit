import 'package:flutter/material.dart';

import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';

/// Circle with the initials of [name] (first and last word), tinted from a
/// small palette picked by the name so the same person always gets the same
/// color. The text scales down inside the circle instead of overflowing.
class InitialsAvatar extends StatelessWidget {
  const InitialsAvatar({
    required this.name,
    this.size = defaultSize,
    super.key,
  });

  final String name;

  /// Diameter before scaling.
  final double size;

  /// Diameter used when no [size] is given (before scaling).
  static const double defaultSize = 48;
  static const double _textInset = 0.18;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final palette = <(Color, Color)>[
      (colors.primaryContainer, colors.onPrimaryContainer),
      (colors.secondaryContainer, colors.onSecondaryContainer),
      (colors.successContainer, colors.onSuccessContainer),
      (colors.warningContainer, colors.onWarningContainer),
    ];
    final (background, foreground) = palette[_paletteIndex(palette.length)];
    final diameter = Responsive.adapt(size);

    return ExcludeSemantics(
      child: Container(
        width: diameter,
        height: diameter,
        padding: EdgeInsets.all(diameter * _textInset),
        alignment: Alignment.center,
        decoration: BoxDecoration(color: background, shape: BoxShape.circle),
        child: FittedBox(
          child: Text(
            initials(name),
            style: context.textStyles.titleMedium.copyWith(color: foreground),
          ),
        ),
      ),
    );
  }

  int _paletteIndex(int length) {
    var hash = 0;
    for (final unit in name.trim().codeUnits) {
      hash = (hash * 31 + unit) & 0x7fffffff;
    }
    return hash % length;
  }

  /// "Omar Mohammed" → "OM", "Sara" → "S", blank → "?".
  static String initials(String name) {
    final words = name.trim().split(RegExp(r'\s+')).where((w) => w.isNotEmpty);
    if (words.isEmpty) return '?';
    final first = words.first.characters.first.toUpperCase();
    if (words.length == 1) return first;
    return first + words.last.characters.first.toUpperCase();
  }
}
