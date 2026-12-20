import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/features/hr_hub/presentation/constants/hr_shell_layout.dart';
import 'package:orbit/features/hr_hub/presentation/widgets/hr_section.dart';
import 'package:orbit/features/hr_hub/presentation/widgets/hr_section_card.dart';
import 'package:orbit/features/hr_hub/presentation/widgets/hr_tab_header.dart';

/// A tab of the HR shell: a header and one card per section, entering one
/// after another.
class HrSectionsTab extends StatelessWidget {
  const HrSectionsTab({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.sections,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<HrSection> sections;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: HrShellLayout.maxContentWidth),
        child: ListView.builder(
          primary: false,
          padding: EdgeInsetsDirectional.only(
            start: AppSpacing.md,
            end: AppSpacing.md,
            top: AppSpacing.md,
            bottom: HrShellLayout.listBottomPadding,
          ),
          itemCount: sections.length + 1,
          itemBuilder: (context, index) {
            if (index == 0) {
              return StaggeredListItem(
                index: index,
                child: Padding(
                  padding: EdgeInsetsDirectional.only(bottom: AppSpacing.md),
                  child: HrTabHeader(
                    title: title,
                    subtitle: subtitle,
                    icon: icon,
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
    );
  }
}
