import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:orbit/core/di/injection_container.dart';
import 'package:orbit/core/paging/paged_list_event.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/router/route_names.dart';
import 'package:orbit/core/router/route_paths.dart';
import 'package:orbit/features/hr_hub/presentation/screens/hr_invalid_route_screen.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_balances_params.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_requests_filter.dart';
import 'package:orbit/features/hr_leave/presentation/blocs/leave_request_list/leave_request_list_bloc.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_action/leave_action_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_balances/leave_balances_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_form/leave_form_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_preview/leave_preview_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_request_details/leave_request_details_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_types/leave_types_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/screens/leave_balances_screen.dart';
import 'package:orbit/features/hr_leave/presentation/screens/leave_request_details_screen.dart';
import 'package:orbit/features/hr_leave/presentation/screens/leave_request_form_screen.dart';
import 'package:orbit/features/hr_leave/presentation/screens/leave_request_list_screen.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/holidays_year_filter.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/public_holidays_filter.dart';
import 'package:orbit/features/hr_public_holidays/presentation/blocs/public_holiday_list/public_holiday_list_bloc.dart';
import 'package:orbit/features/hr_public_holidays/presentation/cubits/holidays_year/holidays_year_cubit.dart';
import 'package:orbit/features/hr_public_holidays/presentation/cubits/public_holiday_details/public_holiday_details_cubit.dart';
import 'package:orbit/features/hr_public_holidays/presentation/screens/public_holiday_details_screen.dart';
import 'package:orbit/features/hr_public_holidays/presentation/screens/public_holiday_list_screen.dart';
import 'package:orbit/features/hr_public_holidays/presentation/screens/public_holidays_year_screen.dart';
import 'package:orbit/features/hr_work_schedules/domain/params/work_schedules_filter.dart';
import 'package:orbit/features/hr_work_schedules/presentation/blocs/work_schedule_list/work_schedule_list_bloc.dart';
import 'package:orbit/features/hr_work_schedules/presentation/cubits/work_schedule_details/work_schedule_details_cubit.dart';
import 'package:orbit/features/hr_work_schedules/presentation/screens/work_schedule_details_screen.dart';
import 'package:orbit/features/hr_work_schedules/presentation/screens/work_schedule_list_screen.dart';
import 'package:orbit/core/router/hr_route_support.dart';

/// Routes of the time-related HR screens: work schedules, public holidays and
/// leave.
abstract final class HrTimeRoutes {
  static final List<RouteBase> routes = [
    HrRouteSupport.route(
      RoutePaths.hrWorkSchedules,
      RouteNames.hrWorkSchedules,
      (_) => BlocProvider(
        create: (_) => getIt<WorkScheduleListBloc>()
          ..add(
            const PagedListStarted<WorkSchedulesFilter>(WorkSchedulesFilter()),
          ),
        child: const WorkScheduleListScreen(),
      ),
    ),
    HrRouteSupport.route(
      RoutePaths.hrWorkScheduleDetails,
      RouteNames.hrWorkScheduleDetails,
      (state) {
        final id = HrRouteSupport.pathId(state);
        if (id == null) return const HrInvalidRouteScreen();
        return BlocProvider(
          create: (_) => getIt<WorkScheduleDetailsCubit>()..load(id),
          child: WorkScheduleDetailsScreen(workScheduleId: id),
        );
      },
    ),
    HrRouteSupport.route(
      RoutePaths.hrPublicHolidays,
      RouteNames.hrPublicHolidays,
      (_) => BlocProvider(
        create: (_) => getIt<PublicHolidayListBloc>()
          ..add(
            const PagedListStarted<PublicHolidaysFilter>(
              PublicHolidaysFilter(),
            ),
          ),
        child: const PublicHolidayListScreen(),
      ),
    ),
    HrRouteSupport.route(
      RoutePaths.hrPublicHolidayDetails,
      RouteNames.hrPublicHolidayDetails,
      (state) {
        final id = HrRouteSupport.pathId(state);
        if (id == null) return const HrInvalidRouteScreen();
        return BlocProvider(
          create: (_) => getIt<PublicHolidayDetailsCubit>()..load(id),
          child: PublicHolidayDetailsScreen(publicHolidayId: id),
        );
      },
    ),
    HrRouteSupport.route(
      RoutePaths.hrPublicHolidaysYear,
      RouteNames.hrPublicHolidaysYear,
      (state) {
        final year =
            HrRouteSupport.intOf(
              state.uri.queryParameters[HrRouteLocations.yearParam],
            ) ??
            DateTime.now().year;
        return BlocProvider(
          key: ValueKey<int>(year),
          create: (_) =>
              getIt<HolidaysYearCubit>()..load(HolidaysYearFilter(year: year)),
          child: PublicHolidaysYearScreen(year: year),
        );
      },
    ),
    HrRouteSupport.route(RoutePaths.hrLeave, RouteNames.hrLeave, (state) {
      final scope = HrEmployeeScope.of(state);
      return BlocProvider(
        create: (_) => getIt<LeaveRequestListBloc>()
          ..add(
            PagedListStarted<LeaveRequestsFilter>(
              LeaveRequestsFilter(employeeId: scope.id),
            ),
          ),
        child: LeaveRequestListScreen(employeeName: scope.name),
      );
    }),
    HrRouteSupport.route(RoutePaths.hrLeaveDetails, RouteNames.hrLeaveDetails, (
      state,
    ) {
      final id = HrRouteSupport.pathId(state);
      if (id == null) return const HrInvalidRouteScreen();
      return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => getIt<LeaveRequestDetailsCubit>()..load(id),
          ),
          BlocProvider(create: (_) => getIt<LeaveActionCubit>()),
        ],
        child: LeaveRequestDetailsScreen(leaveId: id),
      );
    }),
    HrRouteSupport.route(
      RoutePaths.hrLeaveNew,
      RouteNames.hrLeaveNew,
      (_) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => getIt<LeaveTypesCubit>()..load()),
          BlocProvider(create: (_) => getIt<LeavePreviewCubit>()),
          BlocProvider(create: (_) => getIt<LeaveFormCubit>()),
        ],
        child: const LeaveRequestFormScreen(),
      ),
    ),
    HrRouteSupport.route(
      RoutePaths.hrLeaveBalances,
      RouteNames.hrLeaveBalances,
      (_) => BlocProvider(
        create: (_) =>
            getIt<LeaveBalancesCubit>()..load(const LeaveBalancesParams()),
        child: const LeaveBalancesScreen(),
      ),
    ),
  ];
}
