import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_employment_contracts/data/datasources/remote/contracts_remote_data_source.dart';
import 'package:orbit/features/hr_employment_contracts/domain/entities/contract_entity.dart';
import 'package:orbit/features/hr_employment_contracts/domain/params/get_contracts_params.dart';
import 'package:orbit/features/hr_employment_contracts/domain/repositories/contracts_repository.dart';

class ContractsRepositoryImpl implements ContractsRepository {
  const ContractsRepositoryImpl(this._remote);

  final ContractsRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<ContractEntity>>> getContracts(
    GetContractsParams params,
  ) async {
    try {
      final page = await _remote.getContracts(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<ContractEntity>> getContract(int contractId) async {
    try {
      final model = await _remote.getContract(contractId);
      return Success(model.toEntity());
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
