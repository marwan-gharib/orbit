import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/di/injection_container.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/router/route_names.dart';
import 'package:orbit/core/router/route_paths.dart';
import 'package:orbit/features/hr_employees/presentation/cubits/employee_details/employee_details_cubit.dart';
import 'package:orbit/features/hr_employees/presentation/cubits/employee_list/employee_list_cubit.dart';
import 'package:orbit/features/hr_employees/presentation/screens/employee_details_screen.dart';
import 'package:orbit/features/hr_employees/presentation/screens/employee_list_screen.dart';
import 'package:orbit/features/hr_hub/presentation/screens/hr_hub_screen.dart';
import 'package:orbit/features/hr_hub/presentation/screens/hr_invalid_route_screen.dart';
import 'package:orbit/features/hr_skill_categories/presentation/cubits/skill_category_list/skill_category_list_cubit.dart';
import 'package:orbit/features/hr_skill_categories/presentation/screens/skill_category_list_screen.dart';
import 'package:orbit/features/hr_skills/domain/params/skills_filter.dart';
import 'package:orbit/features/hr_skills/presentation/cubits/skill_list/skill_list_cubit.dart';
import 'package:orbit/features/hr_skills/presentation/screens/skill_list_screen.dart';

/// Route table of the HR module: the hub and every HR section. Features never
/// import each other; screens link to one another through
/// [HrRouteLocations].
abstract final class HrRoutes {
  static final List<RouteBase> routes = [
    AppRoute.create(
      path: RoutePaths.hr,
      name: RouteNames.hr,
      transition: AppPageTransition.sharedAxisHorizontal,
      builder: (_, _) => const HrHubScreen(),
    ),
    AppRoute.create(
      path: RoutePaths.hrEmployees,
      name: RouteNames.hrEmployees,
      transition: AppPageTransition.sharedAxisHorizontal,
      builder: (_, _) => BlocProvider(
        create: (_) => getIt<EmployeeListCubit>()..load(),
        child: const EmployeeListScreen(),
      ),
    ),
    AppRoute.create(
      path: RoutePaths.hrEmployeeDetails,
      name: RouteNames.hrEmployeeDetails,
      transition: AppPageTransition.sharedAxisHorizontal,
      builder: (_, state) {
        final id = int.tryParse(
          state.pathParameters[HrRouteLocations.idParam] ?? '',
        );
        if (id == null) return const HrInvalidRouteScreen();
        return BlocProvider(
          create: (_) => getIt<EmployeeDetailsCubit>()..load(id),
          child: EmployeeDetailsScreen(employeeId: id),
        );
      },
    ),
    AppRoute.create(
      path: RoutePaths.hrSkillCategories,
      name: RouteNames.hrSkillCategories,
      transition: AppPageTransition.sharedAxisHorizontal,
      builder: (_, _) => BlocProvider(
        create: (_) => getIt<SkillCategoryListCubit>()..load(),
        child: const SkillCategoryListScreen(),
      ),
    ),
    AppRoute.create(
      path: RoutePaths.hrSkills,
      name: RouteNames.hrSkills,
      transition: AppPageTransition.sharedAxisHorizontal,
      builder: (_, state) {
        final query = state.uri.queryParameters;
        final categoryId = int.tryParse(
          query[HrRouteLocations.categoryIdParam] ?? '',
        );
        final categoryName = query[HrRouteLocations.categoryNameParam];
        return BlocProvider(
          create: (_) =>
              getIt<SkillListCubit>()
                ..load(SkillsFilter(skillCategoryId: categoryId)),
          child: SkillListScreen(
            categoryId: categoryId,
            categoryName: categoryName,
          ),
        );
      },
    ),
  ];
}
