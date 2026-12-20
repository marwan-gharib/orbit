import 'package:flutter/material.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/router/route_paths.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/features/hr_hub/presentation/widgets/hr_section.dart';

/// The sections listed in each tab of the HR shell. A new HR screen adds one
/// entry here and one route.
abstract final class HrShellSections {
  static List<HrSection> people(BuildContext context) {
    final t = context.t.hr.hub;
    final c = context.colors;
    return [
      HrSection(
        icon: Icons.groups_rounded,
        title: t.employees.title,
        description: t.employees.description,
        accent: c.primaryContainer,
        onAccent: c.onPrimaryContainer,
        route: RoutePaths.hrEmployees,
      ),
      HrSection(
        icon: Icons.description_rounded,
        title: t.contracts.title,
        description: t.contracts.description,
        accent: c.secondaryContainer,
        onAccent: c.onSecondaryContainer,
        route: RoutePaths.hrContracts,
      ),
      HrSection(
        icon: Icons.folder_rounded,
        title: t.documents.title,
        description: t.documents.description,
        accent: c.warningContainer,
        onAccent: c.onWarningContainer,
        route: RoutePaths.hrDocuments,
      ),
      HrSection(
        icon: Icons.apartment_rounded,
        title: t.departments.title,
        description: t.departments.description,
        accent: c.primaryContainer,
        onAccent: c.onPrimaryContainer,
        route: RoutePaths.hrDepartments,
      ),
      HrSection(
        icon: Icons.work_rounded,
        title: t.jobPositions.title,
        description: t.jobPositions.description,
        accent: c.secondaryContainer,
        onAccent: c.onSecondaryContainer,
        route: RoutePaths.hrJobPositions,
      ),
      HrSection(
        icon: Icons.history_rounded,
        title: t.history.title,
        description: t.history.description,
        accent: c.primaryContainer,
        onAccent: c.onPrimaryContainer,
        route: RoutePaths.hrHistory,
      ),
      HrSection(
        icon: Icons.category_rounded,
        title: t.skillCategories.title,
        description: t.skillCategories.description,
        accent: c.secondaryContainer,
        onAccent: c.onSecondaryContainer,
        route: RoutePaths.hrSkillCategories,
      ),
      HrSection(
        icon: Icons.psychology_rounded,
        title: t.skills.title,
        description: t.skills.description,
        accent: c.successContainer,
        onAccent: c.onSuccessContainer,
        route: RoutePaths.hrSkills,
      ),
      HrSection(
        icon: Icons.stars_rounded,
        title: t.employeeSkills.title,
        description: t.employeeSkills.description,
        accent: c.warningContainer,
        onAccent: c.onWarningContainer,
        route: RoutePaths.hrEmployeeSkills,
      ),
    ];
  }

  static List<HrSection> time(BuildContext context) {
    final t = context.t.hr.hub;
    final c = context.colors;
    return [
      HrSection(
        icon: Icons.event_available_rounded,
        title: t.attendance.title,
        description: t.attendance.description,
        accent: c.successContainer,
        onAccent: c.onSuccessContainer,
        route: RoutePaths.hrAttendance,
      ),
      HrSection(
        icon: Icons.beach_access_rounded,
        title: t.leave.title,
        description: t.leave.description,
        accent: c.primaryContainer,
        onAccent: c.onPrimaryContainer,
        route: RoutePaths.hrLeave,
      ),
      HrSection(
        icon: Icons.calendar_view_week_rounded,
        title: t.workSchedules.title,
        description: t.workSchedules.description,
        accent: c.secondaryContainer,
        onAccent: c.onSecondaryContainer,
        route: RoutePaths.hrWorkSchedules,
      ),
      HrSection(
        icon: Icons.celebration_rounded,
        title: t.publicHolidays.title,
        description: t.publicHolidays.description,
        accent: c.warningContainer,
        onAccent: c.onWarningContainer,
        route: RoutePaths.hrPublicHolidays,
      ),
    ];
  }

  static List<HrSection> talent(BuildContext context) {
    final t = context.t.hr.hub;
    final c = context.colors;
    return [
      HrSection(
        icon: Icons.campaign_rounded,
        title: t.recruitmentJobs.title,
        description: t.recruitmentJobs.description,
        accent: c.primaryContainer,
        onAccent: c.onPrimaryContainer,
        route: RoutePaths.hrRecruitmentJobs,
      ),
      HrSection(
        icon: Icons.person_search_rounded,
        title: t.applicants.title,
        description: t.applicants.description,
        accent: c.secondaryContainer,
        onAccent: c.onSecondaryContainer,
        route: RoutePaths.hrApplicants,
      ),
      HrSection(
        icon: Icons.rate_review_rounded,
        title: t.appraisals.title,
        description: t.appraisals.description,
        accent: c.successContainer,
        onAccent: c.onSuccessContainer,
        route: RoutePaths.hrAppraisals,
      ),
      HrSection(
        icon: Icons.receipt_long_rounded,
        title: t.payrolls.title,
        description: t.payrolls.description,
        accent: c.warningContainer,
        onAccent: c.onWarningContainer,
        route: RoutePaths.hrPayrolls,
      ),
    ];
  }
}
