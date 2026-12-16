import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/core/helpers/paged_envelope.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_public_holidays/data/models/public_holiday_model.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/get_public_holidays_params.dart';

class PublicHolidaysRemoteDataSource {
  const PublicHolidaysRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<PagedResult<PublicHolidayModel>> getPublicHolidays(
    GetPublicHolidaysParams params,
  ) async {
    final filter = params.filter;
    final body = await _client.get(
      Endpoints.hrPublicHolidays,
      queryParameters: QueryParams.compact({
        ApiKeys.pageKey: params.page,
        ApiKeys.pageSizeKey: params.pageSize,
        HrApiKeys.searchKey: filter.search,
        HrOrgApiKeys.isRecurringKey: filter.isRecurring,
        HrOrgApiKeys.dateFromKey: QueryParams.date(filter.dateFrom),
        HrOrgApiKeys.dateToKey: QueryParams.date(filter.dateTo),
      }),
    );
    return PagedEnvelope.parse(
      body,
      page: params.page,
      itemFromJson: PublicHolidayModel.fromJson,
    );
  }

  Future<PublicHolidayModel> getPublicHoliday(int publicHolidayId) async {
    final body = await _client.get(
      Endpoints.hrPublicHolidays,
      queryParameters: QueryParams.compact({
        HrOrgApiKeys.holidayIdKey: publicHolidayId,
      }),
    );
    return PublicHolidayModel.fromJson(
      JsonReader.wrapped(body, HrOrgApiKeys.holidayKey),
    );
  }
}
