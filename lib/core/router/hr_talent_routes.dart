import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:orbit/core/di/injection_container.dart';
import 'package:orbit/core/paging/paged_list_event.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/router/route_names.dart';
import 'package:orbit/core/router/route_paths.dart';
import 'package:orbit/features/hr_applicants/domain/params/applicants_filter.dart';
import 'package:orbit/features/hr_applicants/presentation/blocs/applicant_list/applicant_list_bloc.dart';
import 'package:orbit/features/hr_applicants/presentation/cubits/cv_download/cv_download_cubit.dart';
import 'package:orbit/features/hr_applicants/presentation/screens/applicant_list_screen.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_enums.dart';
import 'package:orbit/features/hr_appraisals/domain/params/appraisals_filter.dart';
import 'package:orbit/features/hr_appraisals/presentation/cubits/appraisal_details/appraisal_details_cubit.dart';
import 'package:orbit/features/hr_appraisals/presentation/cubits/appraisal_list/appraisal_list_cubit.dart';
import 'package:orbit/features/hr_appraisals/presentation/screens/appraisal_details_screen.dart';
import 'package:orbit/features/hr_appraisals/presentation/screens/appraisal_list_screen.dart';
import 'package:orbit/features/hr_departments/domain/params/departments_filter.dart';
import 'package:orbit/features/hr_departments/presentation/cubits/department_list/department_list_cubit.dart';
import 'package:orbit/features/hr_departments/presentation/screens/department_list_screen.dart';
import 'package:orbit/features/hr_hub/presentation/screens/hr_invalid_route_screen.dart';
import 'package:orbit/features/hr_job_positions/domain/params/job_positions_filter.dart';
import 'package:orbit/features/hr_job_positions/presentation/cubits/job_position_list/job_position_list_cubit.dart';
import 'package:orbit/features/hr_job_positions/presentation/screens/job_position_list_screen.dart';
import 'package:orbit/features/hr_payrolls/domain/entities/payroll_enums.dart';
import 'package:orbit/features/hr_payrolls/domain/params/payrolls_filter.dart';
import 'package:orbit/features/hr_payrolls/presentation/cubits/payroll_details/payroll_details_cubit.dart';
import 'package:orbit/features/hr_payrolls/presentation/cubits/payroll_list/payroll_list_cubit.dart';
import 'package:orbit/features/hr_payrolls/presentation/screens/payroll_details_screen.dart';
import 'package:orbit/features/hr_payrolls/presentation/screens/payroll_list_screen.dart';
import 'package:orbit/features/hr_recruitment_jobs/domain/params/recruitment_jobs_filter.dart';
import 'package:orbit/features/hr_recruitment_jobs/presentation/blocs/recruitment_job_list/recruitment_job_list_bloc.dart';
import 'package:orbit/features/hr_recruitment_jobs/presentation/screens/recruitment_job_list_screen.dart';
import 'package:orbit/core/router/hr_route_support.dart';

/// Routes of the organisation, recruitment, appraisal and payroll screens.
abstract final class HrTalentRoutes {
  static final List<RouteBase> routes = [
    HrRouteSupport.route(
      RoutePaths.hrDepartments,
      RouteNames.hrDepartments,
      (_) => BlocProvider(
        create: (_) =>
            getIt<DepartmentListCubit>()..load(const DepartmentsFilter()),
        child: const DepartmentListScreen(),
      ),
    ),
    HrRouteSupport.route(
      RoutePaths.hrJobPositions,
      RouteNames.hrJobPositions,
      (_) => BlocProvider(
        create: (_) =>
            getIt<JobPositionListCubit>()..load(const JobPositionsFilter()),
        child: const JobPositionListScreen(),
      ),
    ),
    HrRouteSupport.route(
      RoutePaths.hrRecruitmentJobs,
      RouteNames.hrRecruitmentJobs,
      (_) => BlocProvider(
        create: (_) => getIt<RecruitmentJobListBloc>()
          ..add(
            const PagedListStarted<RecruitmentJobsFilter>(
              RecruitmentJobsFilter(),
            ),
          ),
        child: const RecruitmentJobListScreen(),
      ),
    ),
    HrRouteSupport.route(RoutePaths.hrApplicants, RouteNames.hrApplicants, (
      state,
    ) {
      final query = state.uri.queryParameters;
      final jobId = HrRouteSupport.intOf(query[HrRouteLocations.jobIdParam]);
      return MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => getIt<ApplicantListBloc>()
              ..add(
                PagedListStarted<ApplicantsFilter>(
                  ApplicantsFilter(jobId: jobId),
                ),
              ),
          ),
          BlocProvider(create: (_) => getIt<CvDownloadCubit>()),
        ],
        child: ApplicantListScreen(
          jobId: jobId,
          jobTitle: query[HrRouteLocations.jobTitleParam],
        ),
      );
    }),
    HrRouteSupport.route(RoutePaths.hrAppraisals, RouteNames.hrAppraisals, (
      state,
    ) {
      final scope = HrEmployeeScope.of(state);
      final status = AppraisalStatus.values
          .asNameMap()[state.uri.queryParameters[HrRouteLocations.statusParam]];
      return BlocProvider(
        create: (_) =>
            getIt<AppraisalListCubit>()
              ..load(AppraisalsFilter(employeeId: scope.id, status: status)),
        child: AppraisalListScreen(employeeName: scope.name),
      );
    }),
    HrRouteSupport.route(
      RoutePaths.hrAppraisalDetails,
      RouteNames.hrAppraisalDetails,
      (state) {
        final id = HrRouteSupport.pathId(state);
        if (id == null) return const HrInvalidRouteScreen();
        return BlocProvider(
          create: (_) => getIt<AppraisalDetailsCubit>()..load(id),
          child: AppraisalDetailsScreen(appraisalId: id),
        );
      },
    ),
    HrRouteSupport.route(RoutePaths.hrPayrolls, RouteNames.hrPayrolls, (state) {
      final scope = HrEmployeeScope.of(state);
      final status = PayrollStatus.values
          .asNameMap()[state.uri.queryParameters[HrRouteLocations.statusParam]];
      return BlocProvider(
        create: (_) =>
            getIt<PayrollListCubit>()
              ..load(PayrollsFilter(employeeId: scope.id, status: status)),
        child: PayrollListScreen(employeeName: scope.name),
      );
    }),
    HrRouteSupport.route(
      RoutePaths.hrPayrollDetails,
      RouteNames.hrPayrollDetails,
      (state) {
        final id = HrRouteSupport.pathId(state);
        if (id == null) return const HrInvalidRouteScreen();
        return BlocProvider(
          create: (_) => getIt<PayrollDetailsCubit>()..load(id),
          child: PayrollDetailsScreen(payrollId: id),
        );
      },
    ),
  ];
}
