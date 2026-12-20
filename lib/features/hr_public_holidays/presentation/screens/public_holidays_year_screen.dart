import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/empty_state.dart';
import 'package:orbit/core/widgets/error_state.dart';
import 'package:orbit/core/widgets/lists/details_screen_layout.dart';
import 'package:orbit/core/widgets/lists/scrollable_center.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/holidays_year_filter.dart';
import 'package:orbit/features/hr_public_holidays/presentation/cubits/holidays_year/holidays_year_cubit.dart';
import 'package:orbit/features/hr_public_holidays/presentation/cubits/holidays_year/holidays_year_state.dart';
import 'package:orbit/features/hr_public_holidays/presentation/mappers/public_holiday_view_mapper.dart';
import 'package:orbit/features/hr_public_holidays/presentation/widgets/public_holiday_card.dart';
import 'package:orbit/features/hr_public_holidays/presentation/widgets/public_holiday_card_skeleton.dart';

/// Public holidays of one calendar year (recurring ones moved into that
/// year), with arrows to change the year. Not paginated.
class PublicHolidaysYearScreen extends StatelessWidget {
  const PublicHolidaysYearScreen({required this.year, super.key});

  final int year;

  static const int _skeletonCount = 6;

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.publicHolidays.yearView;
    final cubit = context.read<HolidaysYearCubit>();
    void load() => cubit.load(HolidaysYearFilter(year: year));

    return DetailsScreenLayout(
      title: l.title,
      child: Column(
        children: [
          Padding(
            padding: EdgeInsetsDirectional.fromSTEB(
              AppSpacing.md,
              AppSpacing.sm,
              AppSpacing.md,
              AppSpacing.xs,
            ),
            child: Row(
              children: [
                IconButton(
                  tooltip: l.previous,
                  onPressed: () => context.pushReplacement(
                    HrRouteLocations.publicHolidaysYear(year - 1),
                  ),
                  icon: const Icon(Icons.chevron_left_rounded),
                ),
                Expanded(
                  child: AppAnimatedSwitcher(
                    child: Text(
                      '$year',
                      key: ValueKey(year),
                      textAlign: TextAlign.center,
                      style: context.textStyles.headlineSmall,
                    ),
                  ),
                ),
                IconButton(
                  tooltip: l.next,
                  onPressed: () => context.pushReplacement(
                    HrRouteLocations.publicHolidaysYear(year + 1),
                  ),
                  icon: const Icon(Icons.chevron_right_rounded),
                ),
              ],
            ),
          ),
          Expanded(
            child: BlocBuilder<HolidaysYearCubit, HolidaysYearState>(
              builder: (context, state) => AppAnimatedSwitcher(
                child: switch (state) {
                  HolidaysYearInitial() || HolidaysYearLoading() => Semantics(
                    key: const ValueKey<int>(0),
                    liveRegion: true,
                    label: l.loadingLabel,
                    child: ExcludeSemantics(
                      child: ShimmerScope(
                        child: ListView.separated(
                          primary: false,
                          physics: const NeverScrollableScrollPhysics(),
                          padding: AppSpacing.page,
                          itemCount: _skeletonCount,
                          separatorBuilder: (_, _) =>
                              SizedBox(height: AppSpacing.sm),
                          itemBuilder: (_, _) =>
                              const PublicHolidayCardSkeleton(),
                        ),
                      ),
                    ),
                  ),
                  HolidaysYearSuccess(:final holidays) => ListView.separated(
                    key: ValueKey<int>(year),
                    primary: false,
                    padding: AppSpacing.page,
                    itemCount: holidays.length,
                    separatorBuilder: (_, _) => SizedBox(height: AppSpacing.sm),
                    itemBuilder: (context, index) => StaggeredListItem(
                      index: index,
                      child: PublicHolidayCard(
                        publicHoliday: PublicHolidayViewMapper.map(
                          holidays[index],
                          t,
                        ),
                        onTap: () => context.push(
                          HrRouteLocations.publicHolidayDetails(
                            holidays[index].id,
                          ),
                        ),
                      ),
                    ),
                  ),
                  HolidaysYearEmpty() => ScrollableCenter(
                    key: const ValueKey<int>(2),
                    child: EmptyState(
                      title: l.emptyTitle,
                      message: l.emptyMessage,
                      icon: Icons.celebration_outlined,
                    ),
                  ),
                  HolidaysYearError(:final failure) => ScrollableCenter(
                    key: const ValueKey<int>(3),
                    child: ErrorState(
                      message: context.failureText(failure),
                      retryAction: (label: t.hr.common.retry, onPressed: load),
                    ),
                  ),
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
