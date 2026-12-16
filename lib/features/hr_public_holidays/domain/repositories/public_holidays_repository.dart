import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/features/hr_public_holidays/domain/entities/public_holiday_entity.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/get_public_holidays_params.dart';

abstract interface class PublicHolidaysRepository {
  Future<ApiResult<PagedResult<PublicHolidayEntity>>> getPublicHolidays(
    GetPublicHolidaysParams params,
  );

  Future<ApiResult<PublicHolidayEntity>> getPublicHoliday(int publicHolidayId);
}
