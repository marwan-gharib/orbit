import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_entity.dart';
import 'package:orbit/features/hr_employment_contracts/domain/params/get_contracts_params.dart';
import 'package:orbit/features/hr_employment_contracts/domain/repositories/contracts_repository.dart';

class GetContractsUseCase {
  const GetContractsUseCase(this._repository);

  final ContractsRepository _repository;

  Future<ApiResult<PagedResult<ContractEntity>>> call(
    GetContractsParams params,
  ) => _repository.getContracts(params);
}
