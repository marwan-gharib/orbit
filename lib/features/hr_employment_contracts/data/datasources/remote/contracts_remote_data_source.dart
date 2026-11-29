import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employment_contracts/domain/params/get_contracts_params.dart';
import 'package:orbit/features/hr_employment_contracts/data/models/contract_model.dart';
import 'package:orbit/features/hr_employment_contracts/data/models/contract_wire.dart';

class ContractsRemoteDataSource {
  const ContractsRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<ContractModel>> getContracts(
    GetContractsParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrContracts,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.searchKey: filter.search,
        HrApiKeys.contractNumberKey: filter.contractNumber,
        ApiKeys.employeeIdKey: filter.employeeId,
        HrApiKeys.contractTypeKey: ContractWire.typeToWire(filter.contractType),
        ApiKeys.statusKey: ContractWire.statusToWire(filter.status),
        HrApiKeys.positionIdKey: filter.positionId,
        HrApiKeys.scheduleIdKey: filter.scheduleId,
        ApiKeys.currencyKey: ContractWire.currencyToWire(filter.currency),
        HrApiKeys.startDateFromKey: QueryParams.date(filter.startDateFrom),
        HrApiKeys.startDateToKey: QueryParams.date(filter.startDateTo),
        HrApiKeys.endDateFromKey: QueryParams.date(filter.endDateFrom),
        HrApiKeys.endDateToKey: QueryParams.date(filter.endDateTo),
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: ContractModel.fromJson,
    );
  }

  Future<ContractModel> getContract(int contractId) async {
    final body = await _client.get(
      Endpoints.hrContracts,
      queryParameters: QueryParams.compact({
        HrApiKeys.contractIdKey: contractId,
      }),
    );
    return ContractModel.fromJson(
      JsonReader.wrapped(body, HrApiKeys.contractRootKey),
    );
  }
}
