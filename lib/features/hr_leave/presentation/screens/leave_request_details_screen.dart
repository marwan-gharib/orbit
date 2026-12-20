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
import 'package:orbit/features/hr_leave/presentation/cubits/leave_action/leave_action_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_action/leave_action_state.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_request_details/leave_request_details_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_request_details/leave_request_details_state.dart';
import 'package:orbit/features/hr_leave/presentation/mappers/leave_request_view_mapper.dart';
import 'package:orbit/features/hr_leave/presentation/widgets/leave_actions_bar.dart';
import 'package:orbit/features/hr_leave/presentation/widgets/leave_request_details_skeleton.dart';
import 'package:orbit/features/hr_leave/presentation/widgets/leave_request_details_view.dart';

/// One leave request: loading skeleton, details with the actions its status
/// allows, or an error with retry. A finished action closes the screen with
/// `true` so the list reloads.
class LeaveRequestDetailsScreen extends StatelessWidget {
  const LeaveRequestDetailsScreen({required this.leaveId, super.key});

  final int leaveId;

  String _doneText(LeaveAction action, Translations t) {
    final l = t.hr.leave.actions;
    return switch (action) {
      LeaveAction.submit => l.doneSubmit,
      LeaveAction.approve => l.doneApprove,
      LeaveAction.refuse => l.doneRefuse,
      LeaveAction.cancel => l.doneCancel,
      LeaveAction.delete => l.doneDelete,
    };
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;

    return DetailsScreenLayout(
      title: t.hr.leave.details.title,
      child: BlocListener<LeaveActionCubit, LeaveActionState>(
        listener: (context, state) {
          switch (state) {
            case LeaveActionSuccess(:final action):
              AppSnackbar.show(
                context,
                message: _doneText(action, t),
                type: AppSnackbarType.success,
              );
              context.pop(true);
            case LeaveActionError(:final failure):
              AppSnackbar.show(
                context,
                message: context.failureText(failure),
                type: AppSnackbarType.error,
              );
            case LeaveActionInitial():
            case LeaveActionInProgress():
              break;
          }
        },
        child: BlocBuilder<LeaveRequestDetailsCubit, LeaveRequestDetailsState>(
          builder: (context, state) => AppAnimatedSwitcher(
            child: switch (state) {
              LeaveRequestDetailsLoading() => Semantics(
                key: const ValueKey<int>(0),
                liveRegion: true,
                label: t.hr.leave.details.loadingLabel,
                child: const ExcludeSemantics(
                  child: LeaveRequestDetailsSkeleton(),
                ),
              ),
              LeaveRequestDetailsSuccess(:final leaveRequest) => Column(
                key: const ValueKey<int>(1),
                children: [
                  Expanded(
                    child: LeaveRequestDetailsView(
                      leaveRequest: LeaveRequestViewMapper.map(leaveRequest, t),
                      onOpenEmployee: () => context.push(
                        HrRouteLocations.employeeDetails(
                          leaveRequest.employeeId,
                        ),
                      ),
                    ),
                  ),
                  LeaveActionsBar(request: leaveRequest),
                ],
              ),
              LeaveRequestDetailsError(:final failure) => ScrollableCenter(
                key: const ValueKey<int>(2),
                child: ErrorState(
                  message: context.failureText(failure),
                  retryAction: (
                    label: t.hr.common.retry,
                    onPressed: () =>
                        context.read<LeaveRequestDetailsCubit>().load(leaveId),
                  ),
                ),
              ),
            },
          ),
        ),
      ),
    );
  }
}
