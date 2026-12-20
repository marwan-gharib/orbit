import 'package:flutter/material.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';

/// Frame of a list screen: app bar, then the optional search header, the optional
/// active-filter chips and the list that takes the remaining height. Content
/// is centered with a maximum width on large screens.
class ListScreenLayout extends StatelessWidget {
  const ListScreenLayout({
    required this.title,
    required this.list,
    this.header,
    this.activeFilters,
    this.actions,
    this.floatingActionButton,
    super.key,
  });

  final String title;

  /// Search field and filter button.
  final Widget? header;

  /// Usually an `ActiveFilterChips`.
  final Widget? activeFilters;

  /// Icon buttons at the end of the app bar.
  final List<Widget>? actions;

  /// Primary action of the screen, such as "new request".
  final Widget? floatingActionButton;

  /// Usually a `PagedListView`; it must be able to take the remaining height.
  final Widget list;

  static const double _maxContentWidth = 720;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title), actions: actions),
      floatingActionButton: floatingActionButton,
      body: SafeArea(
        child: Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.width(_maxContentWidth),
            ),
            child: Column(
              children: [
                if (header case final header?)
                  Padding(
                    padding: EdgeInsetsDirectional.fromSTEB(
                      AppSpacing.md,
                      AppSpacing.sm,
                      AppSpacing.md,
                      AppSpacing.xs,
                    ),
                    child: header,
                  ),
                ?activeFilters,
                Expanded(child: list),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
