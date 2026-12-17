import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_work_schedules/data/models/work_schedule_model.dart';
import 'package:orbit/features/hr_work_schedules/domain/params/get_work_schedules_params.dart';

class WorkSchedulesRemoteDataSource {
  const WorkSchedulesRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<WorkScheduleModel>> getWorkSchedules(
    GetWorkSchedulesParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrWorkSchedules,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.searchKey: filter.search,
        HrOrgApiKeys.activeKey: filter.isActive,
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: WorkScheduleModel.fromJson,
    );
  }

  Future<WorkScheduleModel> getWorkSchedule(int workScheduleId) async {
    final body = await _client.get(
      Endpoints.hrWorkSchedules,
      queryParameters: QueryParams.compact({
        HrApiKeys.scheduleIdKey: workScheduleId,
      }),
    );
    return WorkScheduleModel.fromJson(
      JsonReader.wrapped(body, HrOrgApiKeys.scheduleKey),
    );
  }
}
