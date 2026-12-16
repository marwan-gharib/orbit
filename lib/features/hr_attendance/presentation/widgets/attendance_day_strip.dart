import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_radius.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';

/// Day navigation of the attendance list: previous / next day, the date
/// (tap to pick another), quick "Today" and "All dates" chips, and a
/// trailing slot for the filter button. [selected] is a UTC calendar day, or
/// `null` for all dates.
class AttendanceDayStrip extends StatelessWidget {
  const AttendanceDayStrip({
    required this.selected,
    required this.onChanged,
    required this.isLoading,
    super.key,
  });

  final DateTime? selected;
  final ValueChanged<DateTime?> onChanged;

  /// The list behind the strip is loading: the day arrows are disabled.
  final bool isLoading;

  static const int _firstYear = 2000;
  static const int _lastYear = 2100;
  static const double _iconSize = 20;

  /// Today as a UTC calendar day.
  static DateTime today() {
    final now = DateTime.now();
    return DateTime.utc(now.year, now.month, now.day);
  }

  Future<void> _pick(BuildContext context) async {
    final current = selected ?? today();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(current.year, current.month, current.day),
      firstDate: DateTime(_firstYear),
      lastDate: DateTime(_lastYear),
    );
    if (picked == null) return;
    onChanged(DateTime.utc(picked.year, picked.month, picked.day));
  }

  void _shift(int days) {
    final base = selected;
    if (base == null) return;
    onChanged(DateTime.utc(base.year, base.month, base.day + days));
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final colors = context.colors;
    final textStyles = context.textStyles;
    final l = t.hr.attendance;
    final localizations = MaterialLocalizations.of(context);
    final day = selected;
    final isToday = day != null && day == today();
    final canShift = day != null && !isLoading;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          children: [
            IconButton(
              tooltip: l.day.previous,
              onPressed: canShift ? () => _shift(-1) : null,
              icon: const Icon(Icons.chevron_left_rounded),
            ),
            Expanded(
              child: Semantics(
                button: true,
                label: l.day.pick,
                excludeSemantics: true,
                child: InkWell(
                  borderRadius: AppRadius.borderLg,
                  onTap: () => _pick(context),
                  child: Padding(
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: AppSpacing.xs,
                      vertical: AppSpacing.sm,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.calendar_month_rounded,
                          size: Responsive.adapt(_iconSize),
                          color: colors.primary,
                        ),
                        SizedBox(width: AppSpacing.xs),
                        Flexible(
                          child: AppAnimatedSwitcher(
                            child: Text(
                              day == null
                                  ? l.day.allDates
                                  : localizations.formatMediumDate(
                                      DateTime(day.year, day.month, day.day),
                                    ),
                              key: ValueKey<DateTime?>(day),
                              style: textStyles.titleMedium,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            IconButton(
              tooltip: l.day.next,
              onPressed: canShift ? () => _shift(1) : null,
              icon: const Icon(Icons.chevron_right_rounded),
            ),
          ],
        ),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              ChoiceChip(
                label: Text(l.day.today),
                selected: isToday,
                showCheckmark: false,
                onSelected: (_) {
                  AppHaptics.selection();
                  onChanged(today());
                },
              ),
              SizedBox(width: AppSpacing.sm),
              ChoiceChip(
                label: Text(l.day.allDates),
                selected: day == null,
                showCheckmark: false,
                onSelected: (_) {
                  AppHaptics.selection();
                  onChanged(null);
                },
              ),
            ],
          ),
        ),
      ],
    );
  }
}
