import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:go_router/go_router.dart';
import 'package:orbit/core/animations/selection/selection.dart';
import 'package:orbit/core/animations/state/animated_visibility.dart';
import 'package:orbit/core/animations/tokens/app_curves.dart';
import 'package:orbit/core/animations/tokens/app_durations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/router/route_paths.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/features/hr_hub/presentation/widgets/hr_section.dart';
import 'package:orbit/features/hr_hub/presentation/widgets/hr_sections_tab.dart';

/// The HR shell: Dashboard, People, Time and Talent tabs (state kept alive)
/// with a floating navigation bar that hides while the user scrolls down.
class HrShell extends StatefulWidget {
  const HrShell({super.key, required this.dashboardTab});

  /// The dashboard, built by the route so this feature never depends on the
  /// dashboard feature.
  final Widget dashboardTab;

  @override
  State<HrShell> createState() => _HrShellState();
}

class _HrShellState extends State<HrShell> with SingleTickerProviderStateMixin {
  static const int _tabCount = 4;

  late final TabController _tabController;
  bool _navVisible = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: _tabCount, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  bool _onScroll(UserScrollNotification notification) {
    if (notification.metrics.axis != Axis.vertical) return false;
    final show = switch (notification.direction) {
      ScrollDirection.reverse => false,
      ScrollDirection.forward => true,
      ScrollDirection.idle => _navVisible,
    };
    if (show != _navVisible) setState(() => _navVisible = show);
    return false;
  }

  List<HrSection> _peopleSections(BuildContext context) {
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

  List<HrSection> _timeSections(BuildContext context) {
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
    ];
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t.hr;

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(
            Icons.arrow_back_rounded,
            color: context.colors.textPrimary,
          ),
          onPressed: () => context.pop(),
        ),
        title: Text(t.hub.title),
        elevation: 0,
        scrolledUnderElevation: 0,
        backgroundColor: context.colors.surface,
        foregroundColor: context.colors.textPrimary,
      ),
      body: Stack(
        children: [
          NotificationListener<UserScrollNotification>(
            onNotification: _onScroll,
            child: TabBarView(
              controller: _tabController,
              children: [
                _KeepAlive(child: widget.dashboardTab),
                _KeepAlive(
                  child: HrSectionsTab(
                    title: t.shell.people.title,
                    subtitle: t.shell.people.subtitle,
                    icon: Icons.badge_rounded,
                    sections: _peopleSections(context),
                    emptyTitle: t.shell.talent.soonTitle,
                    emptyMessage: t.shell.talent.soonMessage,
                  ),
                ),
                _KeepAlive(
                  child: HrSectionsTab(
                    title: t.shell.time.title,
                    subtitle: t.shell.time.subtitle,
                    icon: Icons.schedule_rounded,
                    sections: _timeSections(context),
                    emptyTitle: t.shell.talent.soonTitle,
                    emptyMessage: t.shell.talent.soonMessage,
                  ),
                ),
                _KeepAlive(
                  child: HrSectionsTab(
                    title: t.shell.talent.title,
                    subtitle: t.shell.talent.subtitle,
                    icon: Icons.workspace_premium_rounded,
                    sections: const [],
                    emptyTitle: t.shell.talent.soonTitle,
                    emptyMessage: t.shell.talent.soonMessage,
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: AnimatedVisibility(
              visible: _navVisible,
              collapseSize: false,
              offset: const Offset(0, 1),
              scaleBegin: 0.9,
              child: ListenableBuilder(
                listenable: _tabController,
                builder: (context, _) => FloatingNavBar(
                  selectedIndex: _tabController.index,
                  position: _tabController.animation,
                  onSelected: (index) {
                    setState(() => _navVisible = true);
                    _tabController.animateTo(
                      index,
                      duration: AppDurations.normal,
                      curve: AppCurves.standard,
                    );
                  },
                  items: [
                    FloatingNavItem(
                      label: t.shell.tabs.dashboard,
                      icon: Icons.dashboard_outlined,
                      selectedIcon: Icons.dashboard_rounded,
                    ),
                    FloatingNavItem(
                      label: t.shell.tabs.people,
                      icon: Icons.groups_outlined,
                      selectedIcon: Icons.groups_rounded,
                    ),
                    FloatingNavItem(
                      label: t.shell.tabs.time,
                      icon: Icons.schedule_outlined,
                      selectedIcon: Icons.schedule_rounded,
                    ),
                    FloatingNavItem(
                      label: t.shell.tabs.talent,
                      icon: Icons.workspace_premium_outlined,
                      selectedIcon: Icons.workspace_premium_rounded,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Keeps a tab's state (scroll position, blocs) alive while it is off-screen.
class _KeepAlive extends StatefulWidget {
  const _KeepAlive({required this.child});

  final Widget child;

  @override
  State<_KeepAlive> createState() => _KeepAliveState();
}

class _KeepAliveState extends State<_KeepAlive>
    with AutomaticKeepAliveClientMixin {
  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return widget.child;
  }
}
