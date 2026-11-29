import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_entity.dart';
import 'package:orbit/features/hr_employment_contracts/domain/repositories/contracts_repository.dart';

class GetContractUseCase {
  const GetContractUseCase(this._repository);

  final ContractsRepository _repository;

  Future<ApiResult<ContractEntity>> call(int contractId) =>
      _repository.getContract(contractId);
}
