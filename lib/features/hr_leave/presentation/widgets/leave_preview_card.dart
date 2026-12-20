import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_button.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/lists/skeleton_text.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_preview_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_unit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_preview/leave_preview_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_preview/leave_preview_state.dart';

/// What the request being filled in would count (days, weekends, holidays),
/// against the balance left. Shows a prompt until the form is complete, a
/// skeleton while it loads and warnings for overlaps or a short balance.
class LeavePreviewCard extends StatelessWidget {
  const LeavePreviewCard({
    required this.ready,
    required this.onRetry,
    super.key,
  });

  /// Whether the form has everything a preview needs.
  final bool ready;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l = context.t.hr.leave.preview;
    final colors = context.colors;
    final textStyles = context.textStyles;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(l.title, style: textStyles.titleSmall),
          SizedBox(height: AppSpacing.sm),
          BlocBuilder<LeavePreviewCubit, LeavePreviewState>(
            builder: (context, state) => AppAnimatedSwitcher(
              child: !ready
                  ? Text(
                      l.pick,
                      key: const ValueKey<int>(0),
                      style: textStyles.bodyMedium.copyWith(
                        color: colors.textSecondary,
                      ),
                    )
                  : switch (state) {
                      LeavePreviewInitial() || LeavePreviewLoading() =>
                        const _PreviewSkeleton(key: ValueKey<int>(1)),
                      LeavePreviewSuccess(:final preview) => _PreviewBody(
                        key: const ValueKey<int>(2),
                        preview: preview,
                      ),
                      LeavePreviewError() => Row(
                        key: const ValueKey<int>(3),
                        children: [
                          Expanded(
                            child: Text(
                              l.error,
                              style: textStyles.bodyMedium.copyWith(
                                color: colors.error,
                              ),
                            ),
                          ),
                          AppButton.text(
                            label: context.t.hr.common.retry,
                            onPressed: onRetry,
                          ),
                        ],
                      ),
                    },
            ),
          ),
        ],
      ),
    );
  }
}

class _PreviewBody extends StatelessWidget {
  const _PreviewBody({required this.preview, super.key});

  final LeavePreviewEntity preview;

  static num _whole(num value) =>
      value == value.roundToDouble() ? value.round() : value;

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr.leave;
    final l = t.preview;
    final colors = context.colors;
    final textStyles = context.textStyles;
    final isHours = preview.unit == LeaveUnit.hours;

    String amount(num value) => isHours
        ? t.hoursCount(n: _whole(value))
        : t.daysCount(n: _whole(value));

    Widget stat(String label, String value) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: textStyles.titleMedium.copyWith(fontWeight: FontWeight.w700),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            label,
            style: textStyles.labelSmall.copyWith(color: colors.textSecondary),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );

    Widget note(IconData icon, String text, Color color) => Padding(
      padding: EdgeInsetsDirectional.only(top: AppSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: Responsive.adapt(18), color: color),
          SizedBox(width: AppSpacing.xs),
          Expanded(
            child: Text(
              text,
              style: textStyles.bodySmall.copyWith(color: color),
            ),
          ),
        ],
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            stat(l.counted, amount(preview.countedDays)),
            stat(l.weekends, '${preview.weekendDays}'),
            stat(l.holidays, '${preview.holidayDays}'),
          ],
        ),
        SizedBox(height: AppSpacing.md),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            stat(l.requested, amount(preview.requestedAmount)),
            stat(
              l.balance,
              preview.balanceRemaining == null
                  ? t.balances.noLimit
                  : amount(preview.balanceRemaining!),
            ),
          ],
        ),
        if (preview.overlaps)
          note(Icons.warning_amber_rounded, l.overlaps, colors.warning),
        if (!preview.hasEnoughBalance)
          note(Icons.error_outline_rounded, l.notEnough, colors.error),
        if (!preview.overlaps && preview.hasEnoughBalance)
          note(Icons.check_circle_outline_rounded, l.enough, colors.success),
      ],
    );
  }
}

class _PreviewSkeleton extends StatelessWidget {
  const _PreviewSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    final textStyles = context.textStyles;

    Widget stat() => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SkeletonText(style: textStyles.titleMedium, widthFactor: 0.6),
          SkeletonText(style: textStyles.labelSmall, widthFactor: 0.8),
        ],
      ),
    );

    return ShimmerScope(
      child: Column(
        children: [
          Row(children: [stat(), stat(), stat()]),
          SizedBox(height: AppSpacing.md),
          Row(children: [stat(), stat()]),
        ],
      ),
    );
  }
}
