import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/responsive/responsive.dart';
import 'package:orbit/core/widgets/error_state.dart';
import 'package:orbit/core/widgets/lists/scrollable_center.dart';
import 'package:orbit/features/hr_employees/presentation/cubits/employee_details/employee_details_cubit.dart';
import 'package:orbit/features/hr_employees/presentation/cubits/employee_details/employee_details_state.dart';
import 'package:orbit/features/hr_employees/presentation/mappers/employee_view_mapper.dart';
import 'package:orbit/features/hr_employees/presentation/widgets/employee_details_skeleton.dart';
import 'package:orbit/features/hr_employees/presentation/widgets/employee_details_view.dart';

/// One employee: loading skeleton, details, or an error with retry.
class EmployeeDetailsScreen extends StatelessWidget {
  const EmployeeDetailsScreen({required this.employeeId, super.key});

  final int employeeId;

  static const double _maxContentWidth = 720;

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return Scaffold(
      appBar: AppBar(title: Text(t.hr.employees.details.title)),
      body: SafeArea(
        child: Align(
          alignment: AlignmentDirectional.topCenter,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxWidth: Responsive.width(_maxContentWidth),
            ),
            child: BlocBuilder<EmployeeDetailsCubit, EmployeeDetailsState>(
              builder: (context, state) => AppAnimatedSwitcher(
                child: switch (state) {
                  EmployeeDetailsLoading() => Semantics(
                    key: const ValueKey<int>(0),
                    liveRegion: true,
                    label: t.hr.employees.details.loadingLabel,
                    child: const ExcludeSemantics(
                      child: EmployeeDetailsSkeleton(),
                    ),
                  ),
                  EmployeeDetailsSuccess(:final employee) =>
                    EmployeeDetailsView(
                      key: const ValueKey<int>(1),
                      employee: EmployeeViewMapper.map(employee, t),
                      onOpenRelated: (section) => context.push(
                        section.location(
                          employee.id,
                          EmployeeViewMapper.map(employee, t).fullName,
                        ),
                      ),
                    ),
                  EmployeeDetailsError(:final failure) => ScrollableCenter(
                    key: const ValueKey<int>(2),
                    child: ErrorState(
                      message: context.failureText(failure),
                      retryAction: (
                        label: t.hr.common.retry,
                        onPressed: () => context
                            .read<EmployeeDetailsCubit>()
                            .load(employeeId),
                      ),
                    ),
                  ),
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
