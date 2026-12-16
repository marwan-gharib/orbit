import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/paging/paged_list_state.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/widgets/lists/active_filter_chips.dart';
import 'package:orbit/core/widgets/lists/list_screen_layout.dart';
import 'package:orbit/core/widgets/lists/paged_list_view.dart';
import 'package:orbit/features/hr_attendance/domain/entities/attendance_entity.dart';
import 'package:orbit/features/hr_attendance/domain/params/attendance_filter.dart';
import 'package:orbit/features/hr_attendance/presentation/cubits/attendance_list/attendance_list_cubit.dart';
import 'package:orbit/features/hr_attendance/presentation/mappers/attendance_active_filters.dart';
import 'package:orbit/features/hr_attendance/presentation/mappers/attendance_view_mapper.dart';
import 'package:orbit/features/hr_attendance/presentation/widgets/attendance_card.dart';
import 'package:orbit/features/hr_attendance/presentation/widgets/attendance_card_skeleton.dart';
import 'package:orbit/features/hr_attendance/presentation/widgets/attendance_day_strip.dart';
import 'package:orbit/features/hr_attendance/presentation/widgets/attendance_status_row.dart';

/// Attendance records: a day strip (today by default, or all dates when the
/// list is scoped to one employee), a row of status chips and the paginated
/// list.
class AttendanceListScreen extends StatelessWidget {
  const AttendanceListScreen({this.employeeId, this.employeeName, super.key});

  /// Employee the list was opened for, shown as a removable chip.
  final int? employeeId;
  final String? employeeName;

  /// The filter the screen starts with: today for the whole company, every
  /// date for one employee.
  static AttendanceFilter initialFilter({int? employeeId}) => AttendanceFilter(
    employeeId: employeeId,
    attendanceDate: employeeId == null ? AttendanceDayStrip.today() : null,
  );

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.attendance;
    final cubit = context.read<AttendanceListCubit>();
    final localizations = MaterialLocalizations.of(context);

    return BlocBuilder<AttendanceListCubit, PagedListState<AttendanceEntity>>(
      builder: (context, state) {
        final filter = cubit.filter;
        final clearedFilter = AttendanceFilter(
          attendanceDate: filter.attendanceDate,
        );
        final hasFilters = filter.status != null || filter.employeeId != null;
        final isLoading = switch (state) {
          PagedListInitial<AttendanceEntity>() ||
          PagedListLoading<AttendanceEntity>() => true,
          PagedListSuccess<AttendanceEntity>() ||
          PagedListEmpty<AttendanceEntity>() ||
          PagedListError<AttendanceEntity>() => false,
        };

        return ListScreenLayout(
          title: l.title,
          header: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              AttendanceDayStrip(
                selected: filter.attendanceDate,
                isLoading: isLoading,
                onChanged: (day) => cubit.applyFilter(
                  filter.copyWith(attendanceDate: () => day),
                ),
              ),
              SizedBox(height: AppSpacing.sm),
              AttendanceStatusRow(
                status: filter.status,
                onChanged: (status) =>
                    cubit.applyFilter(filter.copyWith(status: () => status)),
              ),
            ],
          ),
          activeFilters: ActiveFilterChips(
            filters: AttendanceActiveFilters.of(
              filter,
              t,
              employeeName,
              cubit.applyFilter,
            ),
            clearAllLabel: t.hr.common.clearAll,
            removeTooltip: t.hr.common.removeFilter,
            onClearAll: () => cubit.applyFilter(clearedFilter),
          ),
          list: PagedListView<AttendanceEntity>(
            state: state,
            isFiltered: hasFilters,
            clearFiltersLabel: t.hr.common.clearFilters,
            onClearFilters: () => cubit.applyFilter(clearedFilter),
            emptyTitle: hasFilters
                ? t.hr.common.filteredEmptyTitle
                : l.emptyTitle,
            emptyMessage: hasFilters
                ? t.hr.common.filteredEmptyMessage
                : (filter.attendanceDate == null
                      ? l.emptyAllMessage
                      : l.emptyMessage),
            emptyIcon: Icons.event_busy_outlined,
            retryLabel: t.hr.common.retry,
            loadingLabel: t.hr.common.loading,
            onRefresh: cubit.refresh,
            onLoadMore: cubit.loadMore,
            onRetry: cubit.refresh,
            summaryBuilder: (success) =>
                l.summary(n: success.totalItems ?? success.items.length),
            skeletonItemBuilder: (_) => const AttendanceCardSkeleton(),
            itemBuilder: (context, record, _) => AttendanceCard(
              record: AttendanceViewMapper.map(record, t, localizations),
            ),
          ),
        );
      },
    );
  }
}
