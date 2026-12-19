import 'package:flutter/widgets.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/di/injection_container.dart';
import 'package:orbit/core/paging/paged_list_event.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/router/route_names.dart';
import 'package:orbit/core/router/route_paths.dart';
import 'package:orbit/features/hr_attendance/presentation/cubits/attendance_list/attendance_list_cubit.dart';
import 'package:orbit/features/hr_attendance/presentation/screens/attendance_list_screen.dart';
import 'package:orbit/features/hr_dashboard/presentation/cubits/hr_dashboard/hr_dashboard_cubit.dart';
import 'package:orbit/features/hr_dashboard/presentation/widgets/hr_dashboard_tab.dart';
import 'package:orbit/features/hr_employee_documents/domain/params/documents_filter.dart';
import 'package:orbit/features/hr_employee_documents/presentation/blocs/document_list/document_list_bloc.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_details/document_details_cubit.dart';
import 'package:orbit/features/hr_employee_documents/presentation/cubits/document_download/document_download_cubit.dart';
import 'package:orbit/features/hr_employee_documents/presentation/screens/document_details_screen.dart';
import 'package:orbit/features/hr_employee_documents/presentation/screens/document_list_screen.dart';
import 'package:orbit/features/hr_employee_history/domain/params/employee_history_filter.dart';
import 'package:orbit/features/hr_employee_history/presentation/blocs/employee_history_list/employee_history_list_bloc.dart';
import 'package:orbit/features/hr_employee_history/presentation/cubits/history_entry_details/history_entry_details_cubit.dart';
import 'package:orbit/features/hr_employee_history/presentation/screens/history_details_screen.dart';
import 'package:orbit/features/hr_employee_history/presentation/screens/history_list_screen.dart';
import 'package:orbit/features/hr_employee_skills/domain/params/employee_skills_filter.dart';
import 'package:orbit/features/hr_employee_skills/presentation/cubits/employee_skill_list/employee_skill_list_cubit.dart';
import 'package:orbit/features/hr_employee_skills/presentation/screens/employee_skill_list_screen.dart';
import 'package:orbit/features/hr_employees/presentation/cubits/employee_details/employee_details_cubit.dart';
import 'package:orbit/features/hr_employees/presentation/cubits/employee_list/employee_list_cubit.dart';
import 'package:orbit/features/hr_employees/presentation/screens/employee_details_screen.dart';
import 'package:orbit/features/hr_employees/presentation/screens/employee_list_screen.dart';
import 'package:orbit/features/hr_employment_contracts/domain/params/contracts_filter.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/blocs/contract_list/contract_list_bloc.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/cubits/contract_details/contract_details_cubit.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/screens/contract_details_screen.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/screens/contract_list_screen.dart';
import 'package:orbit/features/hr_hub/presentation/screens/hr_invalid_route_screen.dart';
import 'package:orbit/features/hr_hub/presentation/widgets/hr_shell.dart';
import 'package:orbit/features/hr_skill_categories/domain/params/skill_categories_filter.dart';
import 'package:orbit/features/hr_skill_categories/presentation/blocs/skill_category_list/skill_category_list_bloc.dart';
import 'package:orbit/features/hr_skill_categories/presentation/screens/skill_category_list_screen.dart';
import 'package:orbit/features/hr_skills/domain/params/skills_filter.dart';
import 'package:orbit/features/hr_skills/presentation/blocs/skill_list/skill_list_bloc.dart';
import 'package:orbit/features/hr_skills/presentation/screens/skill_list_screen.dart';

/// Route table of the HR module: the hub and every HR section. Features never
/// import each other; screens link to one another through
/// [HrRouteLocations], and this table is where a link's parameters become the
/// first filter of the screen it opens.
abstract final class HrRoutes {
  static final List<RouteBase> routes = [
    _route(
      RoutePaths.hr,
      RouteNames.hr,
      (_) => HrShell(
        dashboardTab: BlocProvider(
          create: (_) => getIt<HrDashboardCubit>()..load(),
          child: const HrDashboardTab(),
        ),
      ),
    ),
    _route(
      RoutePaths.hrEmployees,
      RouteNames.hrEmployees,
      (_) => BlocProvider(
        create: (_) => getIt<EmployeeListCubit>()..load(),
        child: const EmployeeListScreen(),
      ),
    ),
    _route(RoutePaths.hrEmployeeDetails, RouteNames.hrEmployeeDetails, (state) {
      final id = _pathId(state);
      if (id == null) return const HrInvalidRouteScreen();
      return BlocProvider(
        create: (_) => getIt<EmployeeDetailsCubit>()..load(id),
        child: EmployeeDetailsScreen(employeeId: id),
      );
    }),
    _route(
      RoutePaths.hrSkillCategories,
      RouteNames.hrSkillCategories,
      (_) => BlocProvider(
        create: (_) =>
            getIt<SkillCategoryListBloc>()
              ..add(const PagedListStarted<SkillCategoriesFilter>()),
        child: const SkillCategoryListScreen(),
      ),
    ),
    _route(RoutePaths.hrSkills, RouteNames.hrSkills, (state) {
      final query = state.uri.queryParameters;
      final categoryId = _intOf(query[HrRouteLocations.categoryIdParam]);
      return BlocProvider(
        create: (_) => getIt<SkillListBloc>()
          ..add(
            PagedListStarted<SkillsFilter>(
              SkillsFilter(skillCategoryId: categoryId),
            ),
          ),
        child: SkillListScreen(
          categoryId: categoryId,
          categoryName: query[HrRouteLocations.categoryNameParam],
        ),
      );
    }),
    _route(RoutePaths.hrEmployeeSkills, RouteNames.hrEmployeeSkills, (state) {
      final query = state.uri.queryParameters;
      final scope = _EmployeeScope.of(state);
      return BlocProvider(
        create: (_) => getIt<EmployeeSkillListCubit>()
          ..load(
            EmployeeSkillsFilter(
              employeeId: scope.id,
              skillId: _intOf(query[HrRouteLocations.skillIdParam]),
            ),
          ),
        child: EmployeeSkillListScreen(
          employeeName: scope.name,
          skillName: query[HrRouteLocations.skillNameParam],
        ),
      );
    }),
    _route(RoutePaths.hrAttendance, RouteNames.hrAttendance, (state) {
      final scope = _EmployeeScope.of(state);
      return BlocProvider(
        create: (_) =>
            getIt<AttendanceListCubit>()
              ..load(AttendanceListScreen.initialFilter(employeeId: scope.id)),
        child: AttendanceListScreen(
          employeeId: scope.id,
          employeeName: scope.name,
        ),
      );
    }),
    _route(RoutePaths.hrContracts, RouteNames.hrContracts, (state) {
      final scope = _EmployeeScope.of(state);
      return BlocProvider(
        create: (_) => getIt<ContractListBloc>()
          ..add(
            PagedListStarted<ContractsFilter>(
              ContractsFilter(employeeId: scope.id),
            ),
          ),
        child: ContractListScreen(employeeName: scope.name),
      );
    }),
    _route(RoutePaths.hrContractDetails, RouteNames.hrContractDetails, (state) {
      final id = _pathId(state);
      if (id == null) return const HrInvalidRouteScreen();
      return BlocProvider(
        create: (_) => getIt<ContractDetailsCubit>()..load(id),
        child: ContractDetailsScreen(contractId: id),
      );
    }),
    _route(RoutePaths.hrDocuments, RouteNames.hrDocuments, (state) {
      final scope = _EmployeeScope.of(state);
      return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => getIt<DocumentListBloc>()
              ..add(
                PagedListStarted<DocumentsFilter>(
                  DocumentsFilter(employeeId: scope.id),
                ),
              ),
          ),
          BlocProvider(create: (_) => getIt<DocumentDownloadCubit>()),
        ],
        child: DocumentListScreen(employeeName: scope.name),
      );
    }),
    _route(RoutePaths.hrDocumentDetails, RouteNames.hrDocumentDetails, (state) {
      final id = _pathId(state);
      if (id == null) return const HrInvalidRouteScreen();
      return MultiBlocProvider(
        providers: [
          BlocProvider(create: (_) => getIt<DocumentDetailsCubit>()..load(id)),
          BlocProvider(create: (_) => getIt<DocumentDownloadCubit>()),
        ],
        child: DocumentDetailsScreen(documentId: id),
      );
    }),
    _route(RoutePaths.hrHistory, RouteNames.hrHistory, (state) {
      final scope = _EmployeeScope.of(state);
      return BlocProvider(
        create: (_) => getIt<EmployeeHistoryListBloc>()
          ..add(
            PagedListStarted<EmployeeHistoryFilter>(
              EmployeeHistoryFilter(employeeId: scope.id),
            ),
          ),
        child: HistoryListScreen(employeeName: scope.name),
      );
    }),
    _route(RoutePaths.hrHistoryDetails, RouteNames.hrHistoryDetails, (state) {
      final id = _pathId(state);
      if (id == null) return const HrInvalidRouteScreen();
      return BlocProvider(
        create: (_) => getIt<HistoryEntryDetailsCubit>()..load(id),
        child: HistoryDetailsScreen(historyId: id),
      );
    }),
  ];

  static RouteBase _route(
    String path,
    String name,
    Widget Function(GoRouterState state) builder,
  ) => AppRoute.create(
    path: path,
    name: name,
    transition: AppPageTransition.sharedAxisHorizontal,
    builder: (_, state) => builder(state),
  );

  static int? _intOf(String? value) => int.tryParse(value ?? '');

  static int? _pathId(GoRouterState state) =>
      _intOf(state.pathParameters[HrRouteLocations.idParam]);
}

/// The employee a link scoped a list to: the id filters, the name only
/// labels the filter chip.
final class _EmployeeScope {
  const _EmployeeScope(this.id, this.name);

  factory _EmployeeScope.of(GoRouterState state) {
    final query = state.uri.queryParameters;
    return _EmployeeScope(
      HrRoutes._intOf(query[HrRouteLocations.employeeIdParam]),
      query[HrRouteLocations.employeeNameParam],
    );
  }

  final int? id;
  final String? name;
}
