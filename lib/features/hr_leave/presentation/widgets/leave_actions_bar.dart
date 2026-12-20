import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/widgets/app_button.dart';
import 'package:orbit/core/widgets/confirm_dialog.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_entity.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_action/leave_action_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_action/leave_action_state.dart';
import 'package:orbit/features/hr_leave/presentation/widgets/leave_review_sheet.dart';

/// The actions a leave request allows in its current status. Buttons are
/// disabled while one action runs; the server has the last word on who may
/// approve or refuse, so a refusal shows its message.
class LeaveActionsBar extends StatelessWidget {
  const LeaveActionsBar({required this.request, super.key});

  final LeaveRequestEntity request;

  Future<void> _confirm(
    BuildContext context, {
    required String title,
    required String message,
    required String confirmLabel,
    required VoidCallback onConfirmed,
    bool destructive = false,
  }) async {
    final l = context.t.hr.leave.actions;
    final confirmed = await ConfirmDialog.show(
      context: context,
      title: title,
      message: message,
      confirmLabel: confirmLabel,
      cancelLabel: l.back,
      destructive: destructive,
    );
    if (confirmed) {
      onConfirmed();
    }
  }

  Future<void> _review(
    BuildContext context, {
    required String title,
    required String confirmLabel,
    required void Function(String? comment) onConfirmed,
    bool destructive = false,
  }) async {
    final comment = await LeaveReviewSheet.show(
      context,
      title: title,
      confirmLabel: confirmLabel,
      destructive: destructive,
    );
    if (comment != null) onConfirmed(comment.isEmpty ? null : comment);
  }

  @override
  Widget build(BuildContext context) {
    final l = context.t.hr.leave.actions;
    final cubit = context.read<LeaveActionCubit>();

    return BlocBuilder<LeaveActionCubit, LeaveActionState>(
      builder: (context, state) {
        final busy = state is LeaveActionInProgress;
        final running = state is LeaveActionInProgress ? state.action : null;
        final id = request.id;

        final primary = <Widget>[
          if (request.canSubmit)
            AppButton.filled(
              label: l.submit,
              icon: const Icon(Icons.send_rounded),
              isLoading: running == LeaveAction.submit,
              onPressed: busy
                  ? null
                  : () => _confirm(
                      context,
                      title: l.submitTitle,
                      message: l.submitMessage,
                      confirmLabel: l.submit,
                      onConfirmed: () => cubit.submit(id),
                    ),
            ),
          if (request.canReview)
            AppButton.filled(
              label: l.approve,
              icon: const Icon(Icons.check_rounded),
              isLoading: running == LeaveAction.approve,
              onPressed: busy
                  ? null
                  : () => _review(
                      context,
                      title: l.approveTitle,
                      confirmLabel: l.approve,
                      onConfirmed: (comment) =>
                          cubit.approve(id, comment: comment),
                    ),
            ),
        ];
        final secondary = <Widget>[
          if (request.canReview)
            AppButton.outlined(
              label: l.refuse,
              icon: const Icon(Icons.close_rounded),
              destructive: true,
              isLoading: running == LeaveAction.refuse,
              onPressed: busy
                  ? null
                  : () => _review(
                      context,
                      title: l.refuseTitle,
                      confirmLabel: l.refuse,
                      destructive: true,
                      onConfirmed: (comment) =>
                          cubit.refuse(id, comment: comment),
                    ),
            ),
          if (request.canDelete)
            AppButton.outlined(
              label: l.delete,
              icon: const Icon(Icons.delete_outline_rounded),
              destructive: true,
              isLoading: running == LeaveAction.delete,
              onPressed: busy
                  ? null
                  : () => _confirm(
                      context,
                      title: l.deleteTitle,
                      message: l.deleteMessage,
                      confirmLabel: l.delete,
                      destructive: true,
                      onConfirmed: () => cubit.delete(id),
                    ),
            ),
          if (request.canCancel && !request.canDelete)
            AppButton.text(
              label: l.cancel,
              destructive: true,
              isLoading: running == LeaveAction.cancel,
              onPressed: busy
                  ? null
                  : () => _confirm(
                      context,
                      title: l.cancelTitle,
                      message: l.cancelMessage,
                      confirmLabel: l.cancel,
                      destructive: true,
                      onConfirmed: () => cubit.cancel(id),
                    ),
            ),
        ];
        if (primary.isEmpty && secondary.isEmpty) {
          return const SizedBox.shrink();
        }

        Widget row(List<Widget> items) => Row(
          children: [
            for (final (i, item) in items.indexed) ...[
              if (i > 0) SizedBox(width: AppSpacing.sm),
              Expanded(child: item),
            ],
          ],
        );

        return DecoratedBox(
          decoration: BoxDecoration(
            color: context.colors.surface,
            border: Border(top: BorderSide(color: context.colors.border)),
          ),
          child: SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsetsDirectional.all(AppSpacing.md),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (primary.isNotEmpty) row(primary),
                  if (primary.isNotEmpty && secondary.isNotEmpty)
                    SizedBox(height: AppSpacing.sm),
                  if (secondary.isNotEmpty) row(secondary),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
