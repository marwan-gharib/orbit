import 'package:flutter/material.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_button.dart';

/// Non-blocking, dismissible notice shown above the dashboard when a reload
/// failed. The figures on screen stay as they were.
class HrDashboardRefreshNotice extends StatelessWidget {
  const HrDashboardRefreshNotice({super.key, required this.onDismiss});

  final VoidCallback onDismiss;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final t = context.t.hr.dashboard;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.warningContainer,
        borderRadius: AppRadius.borderMd,
      ),
      child: Padding(
        padding: EdgeInsetsDirectional.only(
          start: AppSpacing.md,
          end: AppSpacing.xs,
          top: AppSpacing.xs,
          bottom: AppSpacing.xs,
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                t.refreshFailedNotice,
                style: context.textStyles.bodyMedium.copyWith(
                  color: colors.onWarningContainer,
                ),
              ),
            ),
            AppButton.text(label: t.dismiss, onPressed: onDismiss),
          ],
        ),
      ),
    );
  }
}
