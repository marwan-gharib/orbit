import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/error_state.dart';
import 'package:orbit/core/widgets/lists/details_screen_layout.dart';
import 'package:orbit/core/widgets/lists/scrollable_center.dart';
import 'package:orbit/features/hr_work_schedules/presentation/cubits/work_schedule_details/work_schedule_details_cubit.dart';
import 'package:orbit/features/hr_work_schedules/presentation/cubits/work_schedule_details/work_schedule_details_state.dart';
import 'package:orbit/features/hr_work_schedules/presentation/mappers/work_schedule_view_mapper.dart';
import 'package:orbit/features/hr_work_schedules/presentation/widgets/work_schedule_details_skeleton.dart';
import 'package:orbit/features/hr_work_schedules/presentation/widgets/work_schedule_details_view.dart';

/// One work schedule: loading skeleton, details, or an error with retry.
class WorkScheduleDetailsScreen extends StatelessWidget {
  const WorkScheduleDetailsScreen({required this.workScheduleId, super.key});

  final int workScheduleId;

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return DetailsScreenLayout(
      title: t.hr.workSchedules.details.title,
      child: BlocBuilder<WorkScheduleDetailsCubit, WorkScheduleDetailsState>(
        builder: (context, state) => AppAnimatedSwitcher(
          child: switch (state) {
            WorkScheduleDetailsLoading() => Semantics(
              key: const ValueKey<int>(0),
              liveRegion: true,
              label: t.hr.workSchedules.details.loadingLabel,
              child: const ExcludeSemantics(
                child: WorkScheduleDetailsSkeleton(),
              ),
            ),
            WorkScheduleDetailsSuccess(:final workSchedule) =>
              WorkScheduleDetailsView(
                key: const ValueKey<int>(1),
                workSchedule: WorkScheduleViewMapper.map(workSchedule, t),
              ),
            WorkScheduleDetailsError(:final failure) => ScrollableCenter(
              key: const ValueKey<int>(2),
              child: ErrorState(
                message: context.failureText(failure),
                retryAction: (
                  label: t.hr.common.retry,
                  onPressed: () => context
                      .read<WorkScheduleDetailsCubit>()
                      .load(workScheduleId),
                ),
              ),
            ),
          },
        ),
      ),
    );
  }
}
