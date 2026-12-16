import 'package:get_it/get_it.dart';

import 'package:orbit/core/di/auth_injection.dart';
import 'package:orbit/core/di/core_module.dart';
import 'package:orbit/core/di/customer_notes_injection.dart';
import 'package:orbit/core/di/dashboard_injection.dart';
import 'package:orbit/core/di/hr_applicants_injection.dart';
import 'package:orbit/core/di/hr_appraisals_injection.dart';
import 'package:orbit/core/di/hr_attendance_injection.dart';
import 'package:orbit/core/di/hr_dashboard_injection.dart';
import 'package:orbit/core/di/hr_departments_injection.dart';
import 'package:orbit/core/di/hr_employee_documents_injection.dart';
import 'package:orbit/core/di/hr_employee_history_injection.dart';
import 'package:orbit/core/di/hr_employee_skills_injection.dart';
import 'package:orbit/core/di/hr_employees_injection.dart';
import 'package:orbit/core/di/hr_employment_contracts_injection.dart';
import 'package:orbit/core/di/hr_job_positions_injection.dart';
import 'package:orbit/core/di/hr_leave_injection.dart';
import 'package:orbit/core/di/hr_payrolls_injection.dart';
import 'package:orbit/core/di/hr_public_holidays_injection.dart';
import 'package:orbit/core/di/hr_recruitment_jobs_injection.dart';
import 'package:orbit/core/di/hr_skill_categories_injection.dart';
import 'package:orbit/core/di/hr_skills_injection.dart';
import 'package:orbit/core/di/hr_work_schedules_injection.dart';
import 'package:orbit/core/di/interactions_injection.dart';
import 'package:orbit/core/di/onboarding_injection.dart';
import 'package:orbit/core/di/opportunities_injection.dart';
import 'package:orbit/core/di/splash_injection.dart';

final getIt = GetIt.instance;

Future<void> initDependencies() async {
  await initCoreModule(getIt);
  await initSplashModule(getIt);
  await initOnboardingModule(getIt);
  await initAuthModule(getIt);
  await initInteractionsModule(getIt);
  await initCustomerNotesModule(getIt);
  await initOpportunitiesModule(getIt);
  await initDashboardModule(getIt);
  await initHrEmployeesModule(getIt);
  await initHrSkillCategoriesModule(getIt);
  await initHrSkillsModule(getIt);
  await initHrEmployeeSkillsModule(getIt);
  await initHrAttendanceModule(getIt);
  await initHrEmploymentContractsModule(getIt);
  await initHrEmployeeDocumentsModule(getIt);
  await initHrEmployeeHistoryModule(getIt);
  await initHrWorkSchedulesModule(getIt);
  await initHrPublicHolidaysModule(getIt);
  await initHrDepartmentsModule(getIt);
  await initHrJobPositionsModule(getIt);
  await initHrRecruitmentJobsModule(getIt);
  await initHrApplicantsModule(getIt);
  await initHrAppraisalsModule(getIt);
  await initHrPayrollsModule(getIt);
  await initHrLeaveModule(getIt);
  await initHrDashboardModule(getIt);
}
