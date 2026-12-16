import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';

/// A label with its value, one row of a details card. Long values wrap.
///
/// - [copiedMessage] set: a long press copies the value and confirms with a
///   snackbar (a masked value can be copied only after it is revealed).
/// - [maskedValue] set: the row shows the mask and an eye button reveals or
///   hides the value (for ids and amounts that should not sit on screen).
class InfoRow extends StatefulWidget {
  const InfoRow({
    required this.label,
    required this.value,
    this.icon,
    this.maskedValue,
    this.revealTooltip,
    this.hideTooltip,
    this.copiedMessage,
    super.key,
  }) : assert(
         maskedValue == null || (revealTooltip != null && hideTooltip != null),
         'A masked row needs revealTooltip and hideTooltip.',
       );

  final String label;
  final String value;
  final IconData? icon;
  final String? maskedValue;
  final String? revealTooltip;
  final String? hideTooltip;
  final String? copiedMessage;

  @override
  State<InfoRow> createState() => _InfoRowState();
}

class _InfoRowState extends State<InfoRow> {
  static const double _iconSize = 20;

  bool _revealed = false;

  bool get _isMasked => widget.maskedValue != null;

  String get _shown =>
      _isMasked && !_revealed ? widget.maskedValue! : widget.value;

  /// A hidden value is not copied; reveal it first.
  bool get _canCopy =>
      widget.copiedMessage != null && (!_isMasked || _revealed);

  Future<void> _copy() async {
    final message = widget.copiedMessage;
    if (message == null) return;
    AppHaptics.light();
    await Clipboard.setData(ClipboardData(text: widget.value));
    if (!mounted) return;
    await AppSnackbar.show(
      context,
      message: message,
      type: AppSnackbarType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return InkWell(
      onLongPress: _canCopy ? _copy : null,
      child: Padding(
        padding: EdgeInsetsDirectional.symmetric(vertical: AppSpacing.xs),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (widget.icon != null) ...[
              Icon(
                widget.icon,
                size: Responsive.adapt(_iconSize),
                color: colors.textSecondary,
              ),
              SizedBox(width: AppSpacing.sm),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    widget.label,
                    style: textStyles.labelMedium.copyWith(
                      color: colors.textSecondary,
                    ),
                  ),
                  AppAnimatedSwitcher(
                    child: Text(
                      _shown,
                      key: ValueKey<bool>(_revealed),
                      style: textStyles.bodyLarge,
                    ),
                  ),
                ],
              ),
            ),
            if (_isMasked)
              IconButton(
                tooltip: _revealed ? widget.hideTooltip : widget.revealTooltip,
                onPressed: () => setState(() => _revealed = !_revealed),
                icon: Icon(
                  _revealed
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                  size: Responsive.adapt(_iconSize),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
