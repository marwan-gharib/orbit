import 'package:orbit/core/errors/error_mapper.dart';
import 'package:orbit/core/utils/api_result.dart';
import 'package:orbit/core/utils/paged_result.dart';
import 'package:orbit/core/utils/paged_result_extensions.dart';
import 'package:orbit/features/hr_public_holidays/data/datasources/remote/public_holidays_remote_data_source.dart';
import 'package:orbit/features/hr_public_holidays/domain/entities/public_holiday_entity.dart';
import 'package:orbit/features/hr_public_holidays/domain/params/get_public_holidays_params.dart';
import 'package:orbit/features/hr_public_holidays/domain/repositories/public_holidays_repository.dart';

class PublicHolidaysRepositoryImpl implements PublicHolidaysRepository {
  const PublicHolidaysRepositoryImpl(this._remote);

  final PublicHolidaysRemoteDataSource _remote;

  @override
  Future<ApiResult<PagedResult<PublicHolidayEntity>>> getPublicHolidays(
    GetPublicHolidaysParams params,
  ) async {
    try {
      final page = await _remote.getPublicHolidays(params);
      return Success(page.mapItems((model) => model.toEntity()));
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }

  @override
  Future<ApiResult<PublicHolidayEntity>> getPublicHoliday(
    int publicHolidayId,
  ) async {
    try {
      final model = await _remote.getPublicHoliday(publicHolidayId);
      return Success(model.toEntity());
    } on Object catch (error, stackTrace) {
      return ResultFailure(ErrorMapper.toFailure(error, stackTrace));
    }
  }
}
