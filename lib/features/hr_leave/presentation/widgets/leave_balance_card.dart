import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_leave/presentation/view_models/leave_balance_view_model.dart';

/// One leave balance: the type, a bar of what is used and pending, and the
/// figures. Every text is clipped, so the card cannot overflow.
///
/// Keep the layout in step with `LeaveBalanceCardSkeleton`.
class LeaveBalanceCard extends StatelessWidget {
  const LeaveBalanceCard({required this.balance, super.key});

  final LeaveBalanceViewModel balance;

  static const double barHeight = 10;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final l = context.t.hr.leave.balances;

    Widget stat(String label, String value) => Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: textStyles.titleSmall.copyWith(fontWeight: FontWeight.w700),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            label,
            style: textStyles.labelSmall.copyWith(color: colors.textSecondary),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  balance.name,
                  style: textStyles.titleMedium,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              StatusBadge(label: balance.code, status: AppStatus.neutral),
            ],
          ),
          SizedBox(height: AppSpacing.sm),
          _UsageBar(balance: balance),
          SizedBox(height: AppSpacing.sm),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              stat(l.allocated, balance.allocatedLabel),
              stat(l.used, balance.usedLabel),
              stat(l.pending, balance.pendingLabel),
              stat(l.remaining, balance.remainingLabel),
            ],
          ),
          if (balance.validityLabel.isNotEmpty) ...[
            SizedBox(height: AppSpacing.sm),
            Text(
              balance.validityLabel,
              style: textStyles.bodySmall.copyWith(color: colors.textSecondary),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ],
      ),
    );
  }
}

class _UsageBar extends StatelessWidget {
  const _UsageBar({required this.balance});

  final LeaveBalanceViewModel balance;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return ProgressDriver(
      duration: AppDurations.extraSlow,
      active: true,
      builder: (context, progress, _) {
        final eased = AppCurves.standard.transform(progress);
        return DecoratedBox(
          decoration: BoxDecoration(
            color: colors.surfaceContainerHighest,
            borderRadius: AppRadius.borderFull,
          ),
          child: SizedBox(
            height: Responsive.adapt(LeaveBalanceCard.barHeight),
            child: balance.hasLimit
                ? Row(
                    children: [
                      Flexible(
                        flex: (balance.usedShare * eased * 1000).round(),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: colors.primary,
                            borderRadius: AppRadius.borderFull,
                          ),
                          child: const SizedBox.expand(),
                        ),
                      ),
                      Flexible(
                        flex: (balance.pendingShare * eased * 1000).round(),
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: colors.warning,
                            borderRadius: AppRadius.borderFull,
                          ),
                          child: const SizedBox.expand(),
                        ),
                      ),
                      Spacer(
                        flex:
                            ((1 -
                                        (balance.usedShare +
                                                balance.pendingShare) *
                                            eased) *
                                    1000)
                                .round()
                                .clamp(0, 1000),
                      ),
                    ],
                  )
                : const SizedBox.expand(),
          ),
        );
      },
      child: const SizedBox.shrink(),
    );
  }
}
