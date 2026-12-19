import 'package:flutter/material.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/utils/formatters.dart';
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
import 'package:go_router/go_router.dart';
import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/router/route_paths.dart';
import 'package:orbit/core/widgets/app_card.dart';
import 'package:orbit/features/hr_dashboard/domain/entities/dashboard_attention_entity.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/cards/attention_tile.dart';
import 'package:orbit/features/hr_dashboard/presentation/constants/hr_dashboard_layout.dart';

enum _AttentionView { grid, list }

/// What waits for an action: five counters as a grid of tiles or a list.
/// Tiles with a screen behind them open it.
class HrAttentionCard extends StatefulWidget {
  const HrAttentionCard({super.key, required this.attention});

  final DashboardAttentionEntity attention;

  @override
  State<HrAttentionCard> createState() => _HrAttentionCardState();
}

class _HrAttentionCardState extends State<HrAttentionCard> {
  _AttentionView _view = _AttentionView.grid;

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr.dashboard;
    final colors = context.colors;
    final a = widget.attention;

    final items = [
      AttentionItem(
        Icons.how_to_reg_rounded,
        colors.secondary,
        t.attention.registrations,
        a.pendingRegistrations,
        null,
      ),
      AttentionItem(
        Icons.folder_off_rounded,
        colors.warning,
        t.attention.documents,
        a.documentsExpiring,
        RoutePaths.hrDocuments,
      ),
      AttentionItem(
        Icons.event_busy_rounded,
        colors.error,
        t.attention.contracts,
        a.contractsEnding,
        RoutePaths.hrContracts,
      ),
      AttentionItem(
        Icons.rate_review_rounded,
        colors.primary,
        t.attention.appraisals,
        a.appraisalsInProgress,
        null,
      ),
      AttentionItem(
        Icons.receipt_long_rounded,
        colors.success,
        t.attention.payrolls,
        a.payrollDrafts,
        null,
      ),
    ];

    return HrDashboardSection(
      title: t.attention.title,
      subtitle: a.total == 0
          ? t.attention.subtitle
          : t.attention.total(n: a.total),
      controls: [
        if (a.total > 0)
          ViewSelector<_AttentionView>(
            selected: _view,
            onChanged: (v) => setState(() => _view = v),
            items: [
              ChipItem(
                value: _AttentionView.grid,
                label: t.common.viewGrid,
                icon: Icons.grid_view_rounded,
              ),
              ChipItem(
                value: _AttentionView.list,
                label: t.common.viewList,
                icon: Icons.view_list_rounded,
              ),
            ],
          ),
      ],
      child: a.total == 0
          ? _AllClear(
              title: t.attention.allClear,
              message: t.attention.allClearMessage,
            )
          : ViewSwitcher(
              viewKey: _view,
              child: switch (_view) {
                _AttentionView.grid => _AttentionGrid(items: items),
                _AttentionView.list => _AttentionList(items: items),
              },
            ),
    );
  }
}

class _AllClear extends StatelessWidget {
  const _AllClear({required this.title, required this.message});

  final String title;
  final String message;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;
    return Row(
      children: [
        Icon(Icons.check_circle_rounded, color: colors.success),
        SizedBox(width: AppSpacing.md),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: textStyles.titleSmall,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              Text(
                message,
                style: textStyles.bodySmall.copyWith(
                  color: colors.textSecondary,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _AttentionGrid extends StatelessWidget {
  const _AttentionGrid({required this.items});

  final List<AttentionItem> items;

  @override
  Widget build(BuildContext context) {
    const columns = 2;
    return LayoutBuilder(
      builder: (context, constraints) {
        final gap = AppSpacing.sm;
        final width = (constraints.maxWidth - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final item in items)
              SizedBox(
                width: width,
                child: AttentionTile(item: item),
              ),
          ],
        );
      },
    );
  }
}

class _AttentionList extends StatelessWidget {
  const _AttentionList({required this.items});

  final List<AttentionItem> items;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (final (i, item) in items.indexed)
          Padding(
            padding: EdgeInsetsDirectional.only(
              bottom: i < items.length - 1 ? AppSpacing.sm : 0,
            ),
            child: AttentionTile(item: item, wide: true),
          ),
      ],
    );
  }
}
