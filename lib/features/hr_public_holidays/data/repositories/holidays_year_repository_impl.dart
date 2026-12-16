import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/features/hr_public_holidays/data/datasources/remote/holidays_year_remote_data_source.dart';
import 'package:orbit/features/hr_public_holidays/domain/entities/public_holiday_entity.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/holidays_year_filter.dart';
import 'package:orbit/features/hr_public_holidays/domain/repositories/holidays_year_repository.dart';

class HolidaysYearRepositoryImpl implements HolidaysYearRepository {
  const HolidaysYearRepositoryImpl(this._remote);

  final HolidaysYearRemoteDataSource _remote;

  @override
  Future<ApiResult<List<PublicHolidayEntity>>> getHolidaysForYear(
    HolidaysYearFilter filter,
  ) async {
    try {
      final models = await _remote.getHolidaysForYear(filter);
      return Success([for (final model in models) model.toEntity()]);
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
