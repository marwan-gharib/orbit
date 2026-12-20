import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/widgets/error_state.dart';
import 'package:orbit/core/widgets/lists/details_screen_layout.dart';
import 'package:orbit/core/widgets/lists/scrollable_center.dart';
import 'package:orbit/features/hr_appraisals/presentation/cubits/appraisal_details/appraisal_details_cubit.dart';
import 'package:orbit/features/hr_appraisals/presentation/cubits/appraisal_details/appraisal_details_state.dart';
import 'package:orbit/features/hr_appraisals/presentation/mappers/appraisal_view_mapper.dart';
import 'package:orbit/features/hr_appraisals/presentation/widgets/appraisal_details_skeleton.dart';
import 'package:orbit/features/hr_appraisals/presentation/widgets/appraisal_details_view.dart';

/// One appraisal: loading skeleton, details, or an error with retry.
class AppraisalDetailsScreen extends StatelessWidget {
  const AppraisalDetailsScreen({required this.appraisalId, super.key});

  final int appraisalId;

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return DetailsScreenLayout(
      title: t.hr.appraisals.details.title,
      child: BlocBuilder<AppraisalDetailsCubit, AppraisalDetailsState>(
        builder: (context, state) => AppAnimatedSwitcher(
          child: switch (state) {
            AppraisalDetailsLoading() => Semantics(
              key: const ValueKey<int>(0),
              liveRegion: true,
              label: t.hr.appraisals.details.loadingLabel,
              child: const ExcludeSemantics(child: AppraisalDetailsSkeleton()),
            ),
            AppraisalDetailsSuccess(:final appraisal) => AppraisalDetailsView(
              key: const ValueKey<int>(1),
              appraisal: AppraisalViewMapper.map(appraisal, t),
              onOpenEmployee: () => context.push(
                HrRouteLocations.employeeDetails(appraisal.employeeId),
              ),
            ),
            AppraisalDetailsError(:final failure) => ScrollableCenter(
              key: const ValueKey<int>(2),
              child: ErrorState(
                message: context.failureText(failure),
                retryAction: (
                  label: t.hr.common.retry,
                  onPressed: () =>
                      context.read<AppraisalDetailsCubit>().load(appraisalId),
                ),
              ),
            ),
          },
        ),
      ),
    );
  }
}
