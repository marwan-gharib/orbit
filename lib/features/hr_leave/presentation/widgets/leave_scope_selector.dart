import 'package:flutter/material.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_requests_filter.dart';

/// Who the leave list is about.
enum LeaveListScope { all, mine, review }

/// Chips that switch the leave list between everyone's requests, the
/// signed-in employee's own and the ones waiting for their review.
class LeaveScopeSelector extends StatelessWidget {
  const LeaveScopeSelector({
    required this.filter,
    required this.onChanged,
    super.key,
  });

  final LeaveRequestsFilter filter;
  final ValueChanged<LeaveRequestsFilter> onChanged;

  LeaveListScope get _scope => filter.mineOnly == true
      ? LeaveListScope.mine
      : filter.toReviewOnly == true
      ? LeaveListScope.review
      : LeaveListScope.all;

  @override
  Widget build(BuildContext context) {
    final l = context.t.hr.leave.scope;

    return AnimatedChipSelector<LeaveListScope>(
      selectedValue: _scope,
      scrollable: true,
      onChanged: (scope) => onChanged(
        filter.copyWith(
          mineOnly: () => scope == LeaveListScope.mine ? true : null,
          toReviewOnly: () => scope == LeaveListScope.review ? true : null,
        ),
      ),
      items: [
        ChipItem(
          value: LeaveListScope.all,
          label: l.all,
          icon: Icons.groups_rounded,
        ),
        ChipItem(
          value: LeaveListScope.mine,
          label: l.mine,
          icon: Icons.person_rounded,
        ),
        ChipItem(
          value: LeaveListScope.review,
          label: l.review,
          icon: Icons.fact_check_outlined,
        ),
      ],
    );
  }
}
