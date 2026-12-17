import 'package:orbit/core/constants/api_keys.dart';
import 'package:orbit/core/constants/endpoints.dart';
import 'package:orbit/core/constants/hr_api_keys.dart';
import 'package:orbit/core/constants/hr_org_api_keys.dart';
import 'package:orbit/core/helpers/json_reader.dart';
import 'package:orbit/core/helpers/query_params.dart';
import 'package:orbit/core/network/base_api_client.dart';
import 'package:orbit/features/hr_public_holidays/data/models/public_holiday_model.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/holidays_year_filter.dart';

/// The year view of the public holidays endpoint: not paginated.
class HolidaysYearRemoteDataSource {
  const HolidaysYearRemoteDataSource(this._client);

  final BaseApiClient _client;

  Future<List<PublicHolidayModel>> getHolidaysForYear(
    HolidaysYearFilter filter,
  ) async {
    final body = await _client.get(
      Endpoints.hrPublicHolidays,
      queryParameters: QueryParams.compact({
        HrOrgApiKeys.yearKey: filter.year,
        HrOrgApiKeys.isRecurringKey: filter.isRecurring,
        HrApiKeys.searchKey: filter.search,
      }),
    );
    return JsonReader.objectList(
      JsonReader.object(body),
      ApiKeys.resultsKey,
      PublicHolidayModel.fromJson,
    );
  }
}
