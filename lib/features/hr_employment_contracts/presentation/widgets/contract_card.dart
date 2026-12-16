import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/view_models/contract_view_model.dart';

/// One contract in the list: number and employee with the status badge, the
/// position with the contract type, and the period. Tapping it opens the
/// contract. Every text is clipped to one line, so the card has one fixed
/// height.
///
/// Keep the layout in step with `ContractCardSkeleton`.
class ContractCard extends StatelessWidget {
  const ContractCard({required this.contract, required this.onTap, super.key});

  final ContractViewModel contract;
  final VoidCallback onTap;

  static const double rowIconSize = 18;
  static const double chevronSize = 24;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final secondary = textStyles.bodySmall.copyWith(
      color: colors.textSecondary,
    );
    final iconSize = Responsive.adapt(rowIconSize);

    return TapScale(
      haptic: HapticType.light,
      onTap: onTap,
      child: AppCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        contract.number,
                        style: textStyles.titleMedium,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        contract.employeeName,
                        style: textStyles.bodyMedium.copyWith(
                          color: colors.textSecondary,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                StatusBadge(
                  label: contract.statusLabel,
                  status: contract.statusTone,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.sm),
            Row(
              children: [
                Icon(
                  Icons.work_outline_rounded,
                  size: iconSize,
                  color: colors.textSecondary,
                ),
                SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    contract.positionTitle,
                    style: secondary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                StatusBadge(
                  label: contract.typeLabel,
                  status: AppStatus.neutral,
                  icon: Icons.badge_outlined,
                ),
              ],
            ),
            SizedBox(height: AppSpacing.xs),
            Row(
              children: [
                Icon(
                  Icons.event_rounded,
                  size: iconSize,
                  color: colors.textSecondary,
                ),
                SizedBox(width: AppSpacing.xs),
                Expanded(
                  child: Text(
                    contract.periodLabel,
                    style: secondary,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: Responsive.adapt(chevronSize),
                  color: colors.textSecondary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
