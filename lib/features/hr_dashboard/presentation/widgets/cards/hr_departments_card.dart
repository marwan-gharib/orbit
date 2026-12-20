import 'package:flutter/material.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_overview_entity.dart';
import 'package:orbit/features/hr_dashboard/presentation/pure/dashboard_insights.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/buckets_card_body.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/common/hr_dashboard_section.dart';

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
