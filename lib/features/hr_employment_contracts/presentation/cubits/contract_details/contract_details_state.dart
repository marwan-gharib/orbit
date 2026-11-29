import 'package:equatable/equatable.dart';
import 'package:orbit/core/errors/failures.dart';
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_entity.dart';

sealed class ContractDetailsState extends Equatable {
  const ContractDetailsState();

  @override
  List<Object?> get props => const [];
}

final class ContractDetailsLoading extends ContractDetailsState {
  const ContractDetailsLoading();
}

final class ContractDetailsSuccess extends ContractDetailsState {
  const ContractDetailsSuccess(this.contract);

  final ContractEntity contract;

  @override
  List<Object?> get props => [contract];
}

final class ContractDetailsError extends ContractDetailsState {
  const ContractDetailsError(this.failure);

  final Failure failure;

  @override
  List<Object?> get props => [failure];
}
