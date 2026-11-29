import 'package:flutter/material.dart';

import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_button.dart';

/// Layout of a filter bottom sheet: title with a reset action, a scrolling
/// body, and a pinned apply button. Open it with
/// `AppBottomSheet.show(isScrollControlled: true, ...)`; it lifts above the
/// keyboard and never grows past the screen (the body scrolls).
class FilterSheetScaffold extends StatelessWidget {
  const FilterSheetScaffold({
    required this.title,
    required this.applyLabel,
    required this.resetLabel,
    required this.onApply,
    required this.onReset,
    required this.child,
    super.key,
  });

  final String title;
  final String applyLabel;
  final String resetLabel;
  final VoidCallback onApply;
  final VoidCallback onReset;
  final Widget child;

  static const double _applyButtonHeight = 52;

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;

    return Padding(
      padding: EdgeInsets.only(bottom: context.viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: EdgeInsetsDirectional.only(
              start: AppSpacing.md,
              end: AppSpacing.sm,
              bottom: AppSpacing.sm,
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: textStyles.titleLarge,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                AppButton.text(label: resetLabel, onPressed: onReset),
              ],
            ),
          ),
          Flexible(
            child: SingleChildScrollView(
              padding: AppSpacing.pageHorizontal,
              child: child,
            ),
          ),
          Padding(
            padding: AppSpacing.page,
            child: SafeArea(
              top: false,
              child: AppButton.filled(
                label: applyLabel,
                onPressed: onApply,
                minimumSize: Size.fromHeight(
                  Responsive.height(_applyButtonHeight),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
