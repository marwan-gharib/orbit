import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_entity.dart';
import 'package:orbit/features/hr_employment_contracts/domain/params/get_contracts_params.dart';

abstract interface class ContractsRepository {
  Future<ApiResult<PagedResult<ContractEntity>>> getContracts(
    GetContractsParams params,
  );

  Future<ApiResult<ContractEntity>> getContract(int contractId);
}
