import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/widgets/error_state.dart';
import 'package:orbit/core/widgets/lists/details_screen_layout.dart';
import 'package:orbit/core/widgets/lists/scrollable_center.dart';
import 'package:orbit/features/hr_employee_history/presentation/cubits/history_entry_details/history_entry_details_cubit.dart';
import 'package:orbit/features/hr_employee_history/presentation/cubits/history_entry_details/history_entry_details_state.dart';
import 'package:orbit/features/hr_employee_history/presentation/mappers/history_view_mapper.dart';
import 'package:orbit/features/hr_employee_history/presentation/widgets/history_details_skeleton.dart';
import 'package:orbit/features/hr_employee_history/presentation/widgets/history_details_view.dart';

/// One history entry: loading skeleton, details, or an error with retry.
class HistoryDetailsScreen extends StatelessWidget {
  const HistoryDetailsScreen({required this.historyId, super.key});

  final int historyId;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final colors = context.colors;

    return DetailsScreenLayout(
      title: t.hr.history.details.title,
      child: BlocBuilder<HistoryEntryDetailsCubit, HistoryEntryDetailsState>(
        builder: (context, state) => AppAnimatedSwitcher(
          child: switch (state) {
            HistoryEntryDetailsLoading() => Semantics(
              key: const ValueKey<int>(0),
              liveRegion: true,
              label: t.hr.history.details.loadingLabel,
              child: const ExcludeSemantics(child: HistoryDetailsSkeleton()),
            ),
            HistoryEntryDetailsSuccess(:final entry) => HistoryDetailsView(
              key: const ValueKey<int>(1),
              entry: HistoryViewMapper.map(entry, t, colors),
              onOpenEmployee: () => context.push(
                HrRouteLocations.employeeDetails(entry.employeeId),
              ),
            ),
            HistoryEntryDetailsError(:final failure) => ScrollableCenter(
              key: const ValueKey<int>(2),
              child: ErrorState(
                message: context.failureText(failure),
                retryAction: (
                  label: t.hr.common.retry,
                  onPressed: () =>
                      context.read<HistoryEntryDetailsCubit>().load(historyId),
                ),
              ),
            ),
          },
        ),
      ),
    );
  }
}
