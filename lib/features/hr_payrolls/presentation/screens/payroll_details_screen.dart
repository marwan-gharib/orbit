import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/router/hr_route_locations.dart';
import 'package:orbit/core/widgets/error_state.dart';
import 'package:orbit/core/widgets/lists/details_screen_layout.dart';
import 'package:orbit/core/widgets/lists/scrollable_center.dart';
import 'package:orbit/features/hr_payrolls/presentation/cubits/payroll_details/payroll_details_cubit.dart';
import 'package:orbit/features/hr_payrolls/presentation/cubits/payroll_details/payroll_details_state.dart';
import 'package:orbit/features/hr_payrolls/presentation/mappers/payroll_view_mapper.dart';
import 'package:orbit/features/hr_payrolls/presentation/widgets/payroll_details_skeleton.dart';
import 'package:orbit/features/hr_payrolls/presentation/widgets/payroll_details_view.dart';

/// One payroll: loading skeleton, details, or an error with retry.
class PayrollDetailsScreen extends StatelessWidget {
  const PayrollDetailsScreen({required this.payrollId, super.key});

  final int payrollId;

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return DetailsScreenLayout(
      title: t.hr.payrolls.details.title,
      child: BlocBuilder<PayrollDetailsCubit, PayrollDetailsState>(
        builder: (context, state) => AppAnimatedSwitcher(
          child: switch (state) {
            PayrollDetailsLoading() => Semantics(
              key: const ValueKey<int>(0),
              liveRegion: true,
              label: t.hr.payrolls.details.loadingLabel,
              child: const ExcludeSemantics(child: PayrollDetailsSkeleton()),
            ),
            PayrollDetailsSuccess(:final payroll) => PayrollDetailsView(
              key: const ValueKey<int>(1),
              payroll: PayrollViewMapper.map(payroll, t),
              onOpenEmployee: () => context.push(
                HrRouteLocations.employeeDetails(payroll.employeeId),
              ),
            ),
            PayrollDetailsError(:final failure) => ScrollableCenter(
              key: const ValueKey<int>(2),
              child: ErrorState(
                message: context.failureText(failure),
                retryAction: (
                  label: t.hr.common.retry,
                  onPressed: () =>
                      context.read<PayrollDetailsCubit>().load(payrollId),
                ),
              ),
            ),
          },
        ),
      ),
    );
  }
}
