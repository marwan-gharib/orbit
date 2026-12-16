import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/router/route_paths.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/features/hr_hub/presentation/widgets/hr_section_card.dart';

/// Entry screen of the HR module: a header and one card per section.
class HrHubScreen extends StatelessWidget {
  const HrHubScreen({super.key});

  static const double _maxContentWidth = 720;

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr;
    final colors = context.colors;

    final sections = <_HubSection>[
      _HubSection(
        icon: Icons.groups_rounded,
        title: t.hub.employees.title,
        description: t.hub.employees.description,
        accent: colors.primaryContainer,
        onAccent: colors.onPrimaryContainer,
        route: RoutePaths.hrEmployees,
      ),
      _HubSection(
        icon: Icons.event_available_rounded,
        title: t.hub.attendance.title,
        description: t.hub.attendance.description,
        accent: colors.successContainer,
        onAccent: colors.onSuccessContainer,
        route: RoutePaths.hrAttendance,
      ),
      _HubSection(
        icon: Icons.description_rounded,
        title: t.hub.contracts.title,
        description: t.hub.contracts.description,
        accent: colors.secondaryContainer,
        onAccent: colors.onSecondaryContainer,
        route: RoutePaths.hrContracts,
      ),
      _HubSection(
        icon: Icons.folder_rounded,
        title: t.hub.documents.title,
        description: t.hub.documents.description,
        accent: colors.warningContainer,
        onAccent: colors.onWarningContainer,
        route: RoutePaths.hrDocuments,
      ),
      _HubSection(
        icon: Icons.history_rounded,
        title: t.hub.history.title,
        description: t.hub.history.description,
        accent: colors.primaryContainer,
        onAccent: colors.onPrimaryContainer,
        route: RoutePaths.hrHistory,
      ),
      _HubSection(
        icon: Icons.category_rounded,
        title: t.hub.skillCategories.title,
        description: t.hub.skillCategories.description,
        accent: colors.secondaryContainer,
        onAccent: colors.onSecondaryContainer,
        route: RoutePaths.hrSkillCategories,
      ),
      _HubSection(
        icon: Icons.psychology_rounded,
        title: t.hub.skills.title,
        description: t.hub.skills.description,
        accent: colors.successContainer,
        onAccent: colors.onSuccessContainer,
        route: RoutePaths.hrSkills,
      ),
      _HubSection(
        icon: Icons.stars_rounded,
        title: t.hub.employeeSkills.title,
        description: t.hub.employeeSkills.description,
        accent: colors.warningContainer,
        onAccent: colors.onWarningContainer,
        route: RoutePaths.hrEmployeeSkills,
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(t.hub.title)),
      body: SafeArea(
        child: Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.width(_maxContentWidth),
            ),
            child: ListView.builder(
              primary: false,
              padding: AppSpacing.page,
              itemCount: sections.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return StaggeredListItem(
                    index: index,
                    child: Padding(
                      padding: EdgeInsetsDirectional.only(
                        bottom: AppSpacing.md,
                      ),
                      child: _HubHeader(
                        title: t.hub.title,
                        subtitle: t.hub.subtitle,
                      ),
                    ),
                  );
                }
                final section = sections[index - 1];
                return StaggeredListItem(
                  index: index,
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(bottom: AppSpacing.sm),
                    child: HrSectionCard(
                      icon: section.icon,
                      title: section.title,
                      description: section.description,
                      accent: section.accent,
                      onAccent: section.onAccent,
                      onTap: () => context.push(section.route),
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

class _HubSection {
  const _HubSection({
    required this.icon,
    required this.title,
    required this.description,
    required this.accent,
    required this.onAccent,
    required this.route,
  });

  final IconData icon;
  final String title;
  final String description;
  final Color accent;
  final Color onAccent;
  final String route;
}

class _HubHeader extends StatelessWidget {
  const _HubHeader({required this.title, required this.subtitle});

  static const double _headerIconSize = 40;

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;
    final textStyles = context.textStyles;

    return Container(
      padding: AppSpacing.card,
      decoration: BoxDecoration(
        borderRadius: AppRadius.borderXl,
        gradient: LinearGradient(
          begin: AlignmentDirectional.topStart,
          end: AlignmentDirectional.bottomEnd,
          colors: [colors.primary, colors.secondary],
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  style: textStyles.headlineSmall.copyWith(
                    color: colors.onPrimary,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: AppSpacing.xs),
                Text(
                  subtitle,
                  style: textStyles.bodyMedium.copyWith(
                    color: colors.onPrimary,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          SizedBox(width: AppSpacing.md),
          Icon(
            Icons.badge_rounded,
            color: colors.onPrimary,
            size: Responsive.adapt(_headerIconSize),
          ),
        ],
      ),
    );
  }
}
