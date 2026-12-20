import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/widgets/app_button.dart';
import 'package:orbit/core/widgets/lists/skeleton_pill.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_type_entity.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_types/leave_types_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_types/leave_types_state.dart';

/// The leave type picker: chips from the loaded types, a skeleton while they
/// load, and an error with retry.
class LeaveTypeChips extends StatelessWidget {
  const LeaveTypeChips({
    required this.selectedId,
    required this.onSelected,
    required this.onRetry,
    super.key,
  });

  final int? selectedId;
  final ValueChanged<LeaveTypeEntity> onSelected;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l = context.t.hr.leave.form;
    final textStyles = context.textStyles;

    return BlocBuilder<LeaveTypesCubit, LeaveTypesState>(
      builder: (context, state) => AppAnimatedSwitcher(
        child: switch (state) {
          LeaveTypesInitial() ||
          LeaveTypesLoading() => const _TypesSkeleton(key: ValueKey<int>(0)),
          LeaveTypesSuccess(:final types) => Wrap(
            key: const ValueKey<int>(1),
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: [
              for (final type in types.where((type) => type.isActive))
                ChoiceChip(
                  label: Text(
                    type.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  selected: type.id == selectedId,
                  onSelected: (_) => onSelected(type),
                ),
            ],
          ),
          LeaveTypesEmpty() => Text(
            l.noTypes,
            key: const ValueKey<int>(2),
            style: textStyles.bodyMedium,
          ),
          LeaveTypesError() => Row(
            key: const ValueKey<int>(3),
            children: [
              Expanded(child: Text(l.typesError, style: textStyles.bodyMedium)),
              AppButton.text(
                label: context.t.hr.common.retry,
                onPressed: onRetry,
              ),
            ],
          ),
        },
      ),
    );
  }
}

class _TypesSkeleton extends StatelessWidget {
  const _TypesSkeleton({super.key});

  static const List<double> _widths = [96, 120, 84];

  @override
  Widget build(BuildContext context) {
    return ShimmerScope(
      child: Wrap(
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.sm,
        children: [
          for (final width in _widths)
            SkeletonPill(
              width: Responsive.width(width),
              height: Responsive.adapt(36),
            ),
        ],
      ),
    );
  }
}
