import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_appraisals/domain/entities/appraisal_entity.dart';

sealed class AppraisalDetailsState extends Equatable {
  const AppraisalDetailsState();

  @override
  List<Object?> get props => const [];
}

final class AppraisalDetailsLoading extends AppraisalDetailsState {
  const AppraisalDetailsLoading();
}

final class AppraisalDetailsSuccess extends AppraisalDetailsState {
  const AppraisalDetailsSuccess(this.appraisal);

  final AppraisalEntity appraisal;

  @override
  List<Object?> get props => [appraisal];
}

final class AppraisalDetailsError extends AppraisalDetailsState {
  const AppraisalDetailsError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
