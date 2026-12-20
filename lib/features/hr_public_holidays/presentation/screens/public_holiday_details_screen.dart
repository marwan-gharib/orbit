import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/widgets/error_state.dart';
import 'package:orbit/core/widgets/lists/details_screen_layout.dart';
import 'package:orbit/core/widgets/lists/scrollable_center.dart';
import 'package:orbit/features/hr_public_holidays/presentation/cubits/public_holiday_details/public_holiday_details_cubit.dart';
import 'package:orbit/features/hr_public_holidays/presentation/cubits/public_holiday_details/public_holiday_details_state.dart';
import 'package:orbit/features/hr_public_holidays/presentation/mappers/public_holiday_view_mapper.dart';
import 'package:orbit/features/hr_public_holidays/presentation/widgets/public_holiday_details_skeleton.dart';
import 'package:orbit/features/hr_public_holidays/presentation/widgets/public_holiday_details_view.dart';

/// One public holiday: loading skeleton, details, or an error with retry.
class PublicHolidayDetailsScreen extends StatelessWidget {
  const PublicHolidayDetailsScreen({required this.publicHolidayId, super.key});

  final int publicHolidayId;

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return DetailsScreenLayout(
      title: t.hr.publicHolidays.details.title,
      child: BlocBuilder<PublicHolidayDetailsCubit, PublicHolidayDetailsState>(
        builder: (context, state) => AppAnimatedSwitcher(
          child: switch (state) {
            PublicHolidayDetailsLoading() => Semantics(
              key: const ValueKey<int>(0),
              liveRegion: true,
              label: t.hr.publicHolidays.details.loadingLabel,
              child: const ExcludeSemantics(
                child: PublicHolidayDetailsSkeleton(),
              ),
            ),
            PublicHolidayDetailsSuccess(:final publicHoliday) =>
              PublicHolidayDetailsView(
                key: const ValueKey<int>(1),
                publicHoliday: PublicHolidayViewMapper.map(publicHoliday, t),
              ),
            PublicHolidayDetailsError(:final failure) => ScrollableCenter(
              key: const ValueKey<int>(2),
              child: ErrorState(
                message: context.failureText(failure),
                retryAction: (
                  label: t.hr.common.retry,
                  onPressed: () => context
                      .read<PublicHolidayDetailsCubit>()
                      .load(publicHolidayId),
                ),
              ),
            ),
          },
        ),
      ),
    );
  }
}
