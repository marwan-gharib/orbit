import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_public_holidays/domain/entities/public_holiday_entity.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/holidays_year_filter.dart';
import 'package:orbit/features/hr_public_holidays/domain/repositories/holidays_year_repository.dart';

class GetHolidaysForYearUseCase {
  const GetHolidaysForYearUseCase(this._repository);

  final HolidaysYearRepository _repository;

  Future<ApiResult<List<PublicHolidayEntity>>> call(
    HolidaysYearFilter filter,
  ) => _repository.getHolidaysForYear(filter);
}
