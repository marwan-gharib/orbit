import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_leave/domain/entities/leave_preview_entity.dart';

sealed class LeavePreviewState extends Equatable {
  const LeavePreviewState();

  @override
  List<Object?> get props => const [];
}

final class LeavePreviewInitial extends LeavePreviewState {
  const LeavePreviewInitial();
}

final class LeavePreviewLoading extends LeavePreviewState {
  const LeavePreviewLoading();
}

final class LeavePreviewSuccess extends LeavePreviewState {
  const LeavePreviewSuccess(this.preview);

  final LeavePreviewEntity preview;

  @override
  List<Object?> get props => [preview];
}

final class LeavePreviewError extends LeavePreviewState {
  const LeavePreviewError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
