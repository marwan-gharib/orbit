import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_employee_history/domain/entities/history_entry_entity.dart';

sealed class HistoryEntryDetailsState extends Equatable {
  const HistoryEntryDetailsState();

  @override
  List<Object?> get props => const [];
}

final class HistoryEntryDetailsLoading extends HistoryEntryDetailsState {
  const HistoryEntryDetailsLoading();
}

final class HistoryEntryDetailsSuccess extends HistoryEntryDetailsState {
  const HistoryEntryDetailsSuccess(this.entry);

  final HistoryEntryEntity entry;

  @override
  List<Object?> get props => [entry];
}

final class HistoryEntryDetailsError extends HistoryEntryDetailsState {
  const HistoryEntryDetailsError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
