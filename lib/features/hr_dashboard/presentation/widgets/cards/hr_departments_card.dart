import 'package:flutter/material.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/animations/selection/selection.dart';
import 'package:orbit/core/widgets/charts/charts.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_overview_entity.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/chart_bucket.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/buckets_card_body.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/empty_card_note.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/hr_dashboard_section.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/view_selector.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/view_switcher.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/series_bars_view.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/series_line_view.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/views/series_table_view.dart';

/// Headcount per department, ranked by default, or as bars or a donut.
class HrDepartmentsCard extends StatefulWidget {
  const HrDepartmentsCard({super.key, required this.overview});

  final DashboardOverviewEntity overview;

  @override
  State<HrDepartmentsCard> createState() => _HrDepartmentsCardState();
}

class _HrDepartmentsCardState extends State<HrDepartmentsCard> {
  BucketView _view = BucketView.ranking;

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr.dashboard;
    final data = widget.overview.departments;
    final buckets = coloredBuckets(
      context,
      data.items,
      unknownLabel: t.common.unknown,
    );

    return HrDashboardSection(
      title: t.departments.title,
      subtitle: t.common.employeesCount(n: data.total),
      controls: [
        BucketsViewSelector(
          views: const [BucketView.ranking, BucketView.bars, BucketView.donut],
          selected: _view,
          onChanged: (v) => setState(() => _view = v),
        ),
      ],
      child: BucketsCardBody(
        buckets: buckets,
        view: _view,
        format: (v) => '${v.round()}',
      ),
    );
  }
}
