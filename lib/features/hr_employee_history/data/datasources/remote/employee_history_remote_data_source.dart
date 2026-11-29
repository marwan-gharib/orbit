import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_employee_history/domain/params/get_employee_history_params.dart';
import 'package:orbit/features/hr_employee_history/data/models/history_entry_model.dart';
import 'package:orbit/features/hr_employee_history/data/models/history_wire.dart';

class EmployeeHistoryRemoteDataSource {
  const EmployeeHistoryRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<HistoryEntryModel>> getEmployeeHistory(
    GetEmployeeHistoryParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrEmployeeHistory,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.searchKey: filter.search,
        ApiKeys.employeeIdKey: filter.employeeId,
        HrApiKeys.changeTypeKey: HistoryWire.changeTypeToWire(
          filter.changeType,
        ),
        HrApiKeys.recordedByIdKey: filter.recordedById,
        HrApiKeys.changeDateFromKey: QueryParams.date(filter.changeDateFrom),
        HrApiKeys.changeDateToKey: QueryParams.date(filter.changeDateTo),
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: HistoryEntryModel.fromJson,
    );
  }

  Future<HistoryEntryModel> getHistoryEntry(int historyId) async {
    final body = await _client.get(
      Endpoints.hrEmployeeHistory,
      queryParameters: QueryParams.compact({HrApiKeys.historyIdKey: historyId}),
    );
    return HistoryEntryModel.fromJson(
      JsonReader.wrapped(body, HrApiKeys.historyRootKey),
    );
  }
}
