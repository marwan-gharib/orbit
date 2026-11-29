import 'package:flutter/material.dart';

import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_button.dart';

/// A compact error with a retry button that sits inside a list (a failed next
/// page, a failed refresh) without hiding the items around it.
class InlineErrorBanner extends StatelessWidget {
  const InlineErrorBanner({
    required this.message,
    required this.retryLabel,
    required this.onRetry,
    super.key,
  });

  final String message;
  final String retryLabel;
  final VoidCallback onRetry;

  static const double _iconSize = 24;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return Container(
      padding: AppSpacing.card,
      decoration: BoxDecoration(
        color: colors.errorContainer,
        borderRadius: AppRadius.borderLg,
      ),
      child: Row(
        children: [
          Icon(
            Icons.error_outline_rounded,
            color: colors.onErrorContainer,
            size: Responsive.adapt(_iconSize),
          ),
          SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              message,
              style: textStyles.bodyMedium.copyWith(
                color: colors.onErrorContainer,
              ),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(width: AppSpacing.sm),
          Flexible(
            child: AppButton.text(
              label: retryLabel,
              icon: const Icon(Icons.refresh_rounded),
              onPressed: onRetry,
            ),
          ),
        ],
      ),
    );
  }
}
