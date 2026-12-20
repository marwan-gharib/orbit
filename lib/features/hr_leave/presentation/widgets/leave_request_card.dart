import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_leave/presentation/view_models/leave_request_view_model.dart';

/// One leave request in the list. Every text is clipped to one line, so the card
/// has one fixed height.
///
/// Keep the layout in step with `LeaveRequestCardSkeleton`.
class LeaveRequestCard extends StatelessWidget {
  const LeaveRequestCard({
    required this.leaveRequest,
    required this.onTap,
    super.key,
  });

  final LeaveRequestViewModel leaveRequest;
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

    final card = AppCard(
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
                      leaveRequest.typeName,
                      style: textStyles.titleMedium,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      leaveRequest.employeeName,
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
                label: leaveRequest.statusLabel,
                status: leaveRequest.statusTone,
              ),
            ],
          ),
          SizedBox(height: AppSpacing.sm),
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
                  leaveRequest.periodLabel,
                  style: secondary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.xs),
          Row(
            children: [
              Icon(
                Icons.timelapse_rounded,
                size: iconSize,
                color: colors.textSecondary,
              ),
              SizedBox(width: AppSpacing.xs),
              Expanded(
                child: Text(
                  leaveRequest.amountLabel,
                  style: secondary,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              SizedBox(width: AppSpacing.sm),
              StatusBadge(
                label: leaveRequest.typeCode,
                status: AppStatus.neutral,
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
    );

    return TapScale(haptic: HapticType.light, onTap: onTap, child: card);
  }
}
