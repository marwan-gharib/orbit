import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_public_holidays/domain/entities/public_holiday_entity.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/holidays_year_filter.dart';

abstract interface class HolidaysYearRepository {
  Future<ApiResult<List<PublicHolidayEntity>>> getHolidaysForYear(
    HolidaysYearFilter filter,
  );
}
