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
import 'package:orbit/features/hr_employment_contracts/presentation/cubits/contract_details/contract_details_cubit.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/cubits/contract_details/contract_details_state.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/mappers/contract_view_mapper.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/widgets/contract_details_skeleton.dart';
import 'package:orbit/features/hr_employment_contracts/presentation/widgets/contract_details_view.dart';

/// One contract: loading skeleton, details, or an error with retry.
class ContractDetailsScreen extends StatelessWidget {
  const ContractDetailsScreen({required this.contractId, super.key});

  final int contractId;

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return DetailsScreenLayout(
      title: t.hr.contracts.details.title,
      child: BlocBuilder<ContractDetailsCubit, ContractDetailsState>(
        builder: (context, state) => AppAnimatedSwitcher(
          child: switch (state) {
            ContractDetailsLoading() => Semantics(
              key: const ValueKey<int>(0),
              liveRegion: true,
              label: t.hr.contracts.details.loadingLabel,
              child: const ExcludeSemantics(child: ContractDetailsSkeleton()),
            ),
            ContractDetailsSuccess(:final contract) => ContractDetailsView(
              key: const ValueKey<int>(1),
              contract: ContractViewMapper.map(contract, t),
              onOpenEmployee: () => context.push(
                HrRouteLocations.employeeDetails(contract.employeeId),
              ),
            ),
            ContractDetailsError(:final failure) => ScrollableCenter(
              key: const ValueKey<int>(2),
              child: ErrorState(
                message: context.failureText(failure),
                retryAction: (
                  label: t.hr.common.retry,
                  onPressed: () =>
                      context.read<ContractDetailsCubit>().load(contractId),
                ),
              ),
            ),
          },
        ),
      ),
    );
  }
}
