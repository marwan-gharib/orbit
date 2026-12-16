import 'package:orbit/core/i18n/strings.g.dart';
import 'package:orbit/core/theme/extensions/colors_extension.dart';
import 'package:orbit/core/utils/formatters.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/history_entry_entity.dart';
import 'package:orbit/features/hr_employee_history/presentation/mappers/history_labels.dart';
import 'package:orbit/features/hr_employee_history/presentation/view_models/history_view_model.dart';

/// Turns a [HistoryEntryEntity] into the [HistoryViewModel] shown.
abstract final class HistoryViewMapper {
  static HistoryViewModel map(
    HistoryEntryEntity entry,
    Translations t,
    AppColorsExtension colors,
  ) {
    final common = t.hr.common;
    final previous = entry.oldValue.trim();
    final next = entry.newValue.trim();
    final (tint, onTint) = HistoryLabels.tint(entry.changeType, colors);
    final notes = entry.notes.trim();
    final recorder = entry.recordedByFullName;

    return HistoryViewModel(
      id: entry.id,
      employeeId: entry.employeeId,
      employeeName: entry.employeeFullName.isEmpty
          ? common.employeeFallback(id: entry.employeeId)
          : entry.employeeFullName,
      employeeCode: entry.employeeCode.trim().isEmpty
          ? common.notProvided
          : entry.employeeCode.trim(),
      typeLabel: HistoryLabels.type(entry.changeType, t),
      typeIcon: HistoryLabels.icon(entry.changeType),
      typeTint: tint,
      typeOnTint: onTint,
      previousValue: previous.isEmpty ? common.dash : previous,
      nextValue: next.isEmpty ? common.dash : next,
      changeLabel: _change(previous, next, t),
      dateLabel: Formatters.crmDate(entry.changeDate),
      recordedByLabel: recorder.isEmpty
          ? common.notProvided
          : t.hr.history.recordedBy(name: recorder),
      recordedByName: recorder.isEmpty ? common.notProvided : recorder,
      recordedAtLabel: Formatters.crmDate(entry.createdAt.toLocal()),
      notes: notes.isEmpty ? null : notes,
    );
  }

  static String _change(String previous, String next, Translations t) {
    if (previous.isEmpty && next.isEmpty) return t.hr.common.dash;
    if (previous.isEmpty) return next;
    if (next.isEmpty) return previous;
    return t.hr.history.change(previous: previous, next: next);
  }
}
