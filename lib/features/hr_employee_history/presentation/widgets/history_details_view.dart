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
import 'package:orbit/core/widgets/details/link_row.dart';
import 'package:orbit/core/widgets/details/section_card.dart';
import 'package:orbit/features/hr_employee_history/presentation/view_models/history_view_model.dart';

/// Body of the history entry screen: header, the change (kind, before, after,
/// notes), the record (date, who, when) and a link to the employee.
///
/// Keep the layout in step with `HistoryDetailsSkeleton`.
class HistoryDetailsView extends StatelessWidget {
  const HistoryDetailsView({
    required this.entry,
    required this.onOpenEmployee,
    super.key,
  });

  final HistoryViewModel entry;
  final VoidCallback onOpenEmployee;

  static const double headerTileSize = 64;
  static const double headerIconSize = 32;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.history.details;
    final common = t.hr.common;

    InfoRow row(IconData icon, String label, String value) =>
        InfoRow(icon: icon, label: label, value: value);

    final sections = <Widget>[
      _Header(entry: entry),
      SectionCard(
        title: l.sectionChange,
        child: Column(
          children: [
            row(entry.typeIcon, l.type, entry.typeLabel),
            row(Icons.history_rounded, l.previous, entry.previousValue),
            row(Icons.arrow_forward_rounded, l.next, entry.nextValue),
            row(
              Icons.notes_rounded,
              l.notes,
              entry.notes ?? common.notProvided,
            ),
          ],
        ),
      ),
      SectionCard(
        title: l.sectionRecord,
        child: Column(
          children: [
            row(Icons.event_rounded, l.date, entry.dateLabel),
            row(
              Icons.person_outline_rounded,
              l.recordedBy,
              entry.recordedByName,
            ),
            row(Icons.update_rounded, l.recordedAt, entry.recordedAtLabel),
          ],
        ),
      ),
      SectionCard(
        title: l.employee,
        child: LinkRow(
          name: entry.employeeName,
          caption: '${l.code}: ${entry.employeeCode}',
          semanticLabel: common.viewEmployee,
          onTap: onOpenEmployee,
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
  const _Header({required this.entry});

  final HistoryViewModel entry;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    final tile = Responsive.adapt(HistoryDetailsView.headerTileSize);

    return AppCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: tile,
            height: tile,
            decoration: BoxDecoration(
              color: entry.typeTint,
              borderRadius: AppRadius.borderXl,
            ),
            child: Icon(
              entry.typeIcon,
              color: entry.typeOnTint,
              size: Responsive.adapt(HistoryDetailsView.headerIconSize),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            entry.typeLabel,
            style: textStyles.headlineSmall,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            entry.employeeName,
            style: textStyles.bodyMedium.copyWith(color: colors.textSecondary),
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    );
  }
}
