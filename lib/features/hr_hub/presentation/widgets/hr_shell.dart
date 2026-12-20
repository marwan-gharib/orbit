import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show ScrollDirection;
import 'package:go_router/go_router.dart';
import 'package:orbit/core/animations/selection/selection.dart';
import 'package:orbit/core/animations/state/animated_visibility.dart';
import 'package:orbit/core/animations/tokens/app_curves.dart';
import 'package:orbit/core/animations/tokens/app_durations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/features/hr_hub/presentation/widgets/hr_shell_sections.dart';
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
                    sections: HrShellSections.people(context),
                  ),
                ),
                _KeepAlive(
                  child: HrSectionsTab(
                    title: t.shell.time.title,
                    subtitle: t.shell.time.subtitle,
                    icon: Icons.schedule_rounded,
                    sections: HrShellSections.time(context),
                  ),
                ),
                _KeepAlive(
                  child: HrSectionsTab(
                    title: t.shell.talent.title,
                    subtitle: t.shell.talent.subtitle,
                    icon: Icons.workspace_premium_rounded,
                    sections: HrShellSections.talent(context),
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
