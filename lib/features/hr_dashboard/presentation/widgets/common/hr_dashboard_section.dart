import 'package:flutter/material.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/dashboard/dashboard_card_header.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';

/// The frame of every dashboard card: header, the view selectors and the
/// content, with the same spacing everywhere.
class HrDashboardSection extends StatelessWidget {
  const HrDashboardSection({
    super.key,
    required this.title,
    required this.subtitle,
    required this.child,
    this.controls = const [],
    this.trailing,
  });

  final String title;
  final String subtitle;
  final Widget child;

  /// Selector rows shown between the header and the content.
  final List<Widget> controls;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return AppCard(
      padding: EdgeInsetsDirectional.all(HrDashboardLayout.cardPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DashboardCardHeader(
            title: title,
            subtitle: subtitle,
            trailing: trailing,
          ),
          for (final control in controls) ...[
            SizedBox(height: AppSpacing.md),
            control,
          ],
          SizedBox(height: AppSpacing.lg),
          child,
        ],
      ),
    );
  }
}
