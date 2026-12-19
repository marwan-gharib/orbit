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

enum _Dimension { employmentType, gender, status, branch }

/// Who the workforce is made of: pick the angle (employment type, gender,
/// status, branch) and how to draw it.
class HrWorkforceCard extends StatefulWidget {
  const HrWorkforceCard({super.key, required this.overview});

  final DashboardOverviewEntity overview;

  @override
  State<HrWorkforceCard> createState() => _HrWorkforceCardState();
}

class _HrWorkforceCardState extends State<HrWorkforceCard> {
  _Dimension _dimension = _Dimension.employmentType;
  BucketView _view = BucketView.donut;

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr.dashboard;
    final mix = widget.overview.workforceMix;
    final source = switch (_dimension) {
      _Dimension.employmentType => mix.employmentType,
      _Dimension.gender => mix.gender,
      _Dimension.status => mix.status,
      _Dimension.branch => mix.branch,
    };
    final buckets = coloredBuckets(
      context,
      source,
      unknownLabel: t.common.unknown,
    );

    return HrDashboardSection(
      title: t.workforce.title,
      subtitle: t.common.employeesCount(n: mix.total),
      controls: [
        ViewSelector<_Dimension>(
          selected: _dimension,
          onChanged: (v) => setState(() => _dimension = v),
          items: [
            ChipItem(
              value: _Dimension.employmentType,
              label: t.workforce.employmentType,
              icon: Icons.work_outline_rounded,
            ),
            ChipItem(
              value: _Dimension.gender,
              label: t.workforce.gender,
              icon: Icons.wc_rounded,
            ),
            ChipItem(
              value: _Dimension.status,
              label: t.workforce.status,
              icon: Icons.verified_user_outlined,
            ),
            ChipItem(
              value: _Dimension.branch,
              label: t.workforce.branch,
              icon: Icons.apartment_rounded,
            ),
          ],
        ),
        BucketsViewSelector(
          views: const [BucketView.donut, BucketView.bars, BucketView.ranking],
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
