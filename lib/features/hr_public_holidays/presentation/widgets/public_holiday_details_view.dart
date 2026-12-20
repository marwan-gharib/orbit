import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/core/widgets/details/info_row.dart';
import 'package:orbit/core/widgets/details/section_card.dart';
import 'package:orbit/core/widgets/status_badge.dart';
import 'package:orbit/features/hr_public_holidays/presentation/view_models/public_holiday_view_model.dart';

/// Body of the public holiday details screen. Keep the layout in step with
/// `PublicHolidayDetailsSkeleton`.
class PublicHolidayDetailsView extends StatelessWidget {
  const PublicHolidayDetailsView({required this.publicHoliday, super.key});

  final PublicHolidayViewModel publicHoliday;

  static const double headerTileSize = 64;
  static const double headerIconSize = 32;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.publicHolidays.details;
    final common = t.hr.common;

    InfoRow row(
      IconData icon,
      String label,
      String value, {
      bool copy = false,
      String? masked,
    }) => InfoRow(
      icon: icon,
      label: label,
      value: value,
      maskedValue: masked,
      revealTooltip: common.show,
      hideTooltip: common.hide,
      copiedMessage: copy ? common.copied : null,
    );

    final sections = <Widget>[
      _Header(publicHoliday: publicHoliday),
      SectionCard(
        title: l.sectionHoliday,
        child: Column(
          children: [
            row(Icons.badge_outlined, l.name, publicHoliday.name),
            row(Icons.event_rounded, l.date, publicHoliday.dateLabel),
            row(Icons.repeat_rounded, l.type, publicHoliday.recurringLabel),
          ],
        ),
      ),
    ];

    return ListView.separated(
      primary: false,
      padding: AppSpacing.page,
      itemCount: sections.length,
      separatorBuilder: (_, _) => SizedBox(height: AppSpacing.md),
      itemBuilder: (context, index) =>
          StaggeredListItem(index: index, child: sections[index]),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.publicHoliday});

  final PublicHolidayViewModel publicHoliday;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final tile = Responsive.adapt(PublicHolidayDetailsView.headerTileSize);

    return AppCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: tile,
            height: tile,
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: AppRadius.borderXl,
            ),
            child: Icon(
              Icons.celebration_rounded,
              color: colors.onPrimaryContainer,
              size: Responsive.adapt(PublicHolidayDetailsView.headerIconSize),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            publicHoliday.name,
            style: context.textStyles.headlineSmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: AppSpacing.sm),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: AppSpacing.xs,
            runSpacing: AppSpacing.xs,
            children: [
              StatusBadge(
                label: publicHoliday.recurringLabel,
                status: publicHoliday.recurringTone,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
