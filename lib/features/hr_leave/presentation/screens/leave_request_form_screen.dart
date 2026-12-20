import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:orbit/core/animations/animations.dart';
import 'package:orbit/core/extensions/context_extensions.dart';
import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/app_spacing.dart';
import 'package:orbit/core/theme/extensions/text_styles_extension.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/core/widgets/app_button.dart';
import 'package:orbit/core/widgets/app_text_field.dart';
import 'package:orbit/core/widgets/lists/details_screen_layout.dart';
import 'package:orbit/core/widgets/lists/filter_date_range_fields.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_request_enums.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_type_entity.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_unit.dart';
import 'package:orbit/features/hr_leave/domain/params/create_leave_request_params.dart';
import 'package:orbit/features/hr_leave/domain/params/leave_preview_params.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_form/leave_form_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_form/leave_form_state.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_preview/leave_preview_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/cubits/leave_types/leave_types_cubit.dart';
import 'package:orbit/features/hr_leave/presentation/widgets/leave_preview_card.dart';
import 'package:orbit/features/hr_leave/presentation/widgets/leave_type_chips.dart';

/// Create a leave request: pick the type and dates, see what it counts, then
/// save it as a draft or submit it. A saved request closes the screen with
/// `true` so the list reloads.
class LeaveRequestFormScreen extends StatefulWidget {
  const LeaveRequestFormScreen({super.key});

  @override
  State<LeaveRequestFormScreen> createState() => _LeaveRequestFormScreenState();
}

class _LeaveRequestFormScreenState extends State<LeaveRequestFormScreen> {
  final TextEditingController _hours = TextEditingController();
  final TextEditingController _comment = TextEditingController();
  LeaveTypeEntity? _type;
  DateTime? _from;
  DateTime? _to;
  bool _submitIntent = false;
  bool _hoursInvalid = false;

  @override
  void dispose() {
    _hours.dispose();
    _comment.dispose();
    super.dispose();
  }

  bool get _isHours => _type?.unit == LeaveUnit.hours;
  num? get _hoursValue => num.tryParse(_hours.text.trim().replaceAll(',', '.'));
  bool get _datesValid =>
      _from != null && _to != null && !_to!.isBefore(_from!);
  bool get _ready =>
      _type != null && _datesValid && (!_isHours || (_hoursValue ?? 0) > 0);

  void _preview() {
    if (!_ready) return;
    context.read<LeavePreviewCubit>().load(
      LeavePreviewParams(
        leaveTypeId: _type!.id,
        dateFrom: _from!,
        dateTo: _to!,
        requestedAmount: _isHours ? _hoursValue : null,
      ),
    );
  }

  void _changed(VoidCallback update) {
    setState(update);
    _preview();
  }

  void _save({required bool submit}) {
    if (_isHours && (_hoursValue ?? 0) <= 0) {
      setState(() => _hoursInvalid = true);
      return;
    }
    if (!_ready) return;
    setState(() => _submitIntent = submit);
    final comment = _comment.text.trim();
    context.read<LeaveFormCubit>().save(
      CreateLeaveRequestParams(
        leaveTypeId: _type!.id,
        dateFrom: _from!,
        dateTo: _to!,
        submit: submit,
        employeeComment: comment.isEmpty ? null : comment,
        requestedAmount: _isHours ? _hoursValue : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final t = context.t;
    final l = t.hr.leave.form;

    return BlocListener<LeaveFormCubit, LeaveFormState>(
      listener: (context, state) {
        switch (state) {
          case LeaveFormSuccess(:final receipt):
            AppSnackbar.show(
              context,
              message: receipt.status == LeaveStatus.submitted
                  ? l.submitted
                  : l.created,
              type: AppSnackbarType.success,
            );
            context.pop(true);
          case LeaveFormError(:final failure):
            AppSnackbar.show(
              context,
              message: context.failureText(failure),
              type: AppSnackbarType.error,
            );
          case LeaveFormInitial():
          case LeaveFormSubmitting():
            break;
        }
      },
      child: DetailsScreenLayout(
        title: l.title,
        child: BlocBuilder<LeaveFormCubit, LeaveFormState>(
          builder: (context, formState) {
            final busy = formState is LeaveFormSubmitting;
            final canSend = _ready && !busy;

            return ListView(
              padding: AppSpacing.page,
              children: [
                Text(l.type, style: context.textStyles.titleSmall),
                SizedBox(height: AppSpacing.sm),
                LeaveTypeChips(
                  selectedId: _type?.id,
                  onSelected: (type) => _changed(() {
                    _type = type;
                    _hoursInvalid = false;
                  }),
                  onRetry: () => context.read<LeaveTypesCubit>().load(),
                ),
                SizedBox(height: AppSpacing.lg),
                FilterDateRangeFields(
                  fromLabel: l.fromLabel,
                  toLabel: l.toLabel,
                  from: _from,
                  to: _to,
                  format: Formatters.crmDate,
                  clearTooltip: t.hr.common.clearDate,
                  onFromChanged: (value) => _changed(() {
                    _from = value;
                    if (value != null && _to != null && _to!.isBefore(value)) {
                      _to = value;
                    }
                  }),
                  onToChanged: (value) => _changed(() => _to = value),
                ),
                AnimatedVisibility(
                  visible: _isHours,
                  child: Padding(
                    padding: EdgeInsetsDirectional.only(top: AppSpacing.lg),
                    child: AppTextField(
                      controller: _hours,
                      label: l.hours,
                      hint: l.hoursHint,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                      errorText: _hoursInvalid ? l.hoursInvalid : null,
                      onChanged: (_) {
                        if (_hoursInvalid) _hoursInvalid = false;
                        _changed(() {});
                      },
                    ),
                  ),
                ),
                SizedBox(height: AppSpacing.lg),
                LeavePreviewCard(ready: _ready, onRetry: _preview),
                SizedBox(height: AppSpacing.lg),
                AppTextField(
                  controller: _comment,
                  label: l.comment,
                  minLines: 2,
                  maxLines: 4,
                  textCapitalization: TextCapitalization.sentences,
                ),
                SizedBox(height: AppSpacing.lg),
                AppButton.filled(
                  label: l.submit,
                  icon: const Icon(Icons.send_rounded),
                  isLoading: busy && _submitIntent,
                  onPressed: canSend ? () => _save(submit: true) : null,
                ),
                SizedBox(height: AppSpacing.sm),
                AppButton.outlined(
                  label: l.saveDraft,
                  isLoading: busy && !_submitIntent,
                  onPressed: canSend ? () => _save(submit: false) : null,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
